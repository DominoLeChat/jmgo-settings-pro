"""Experimental HCFR (Windows) PGenerator bridge. Python 3.9+, standard library."""
import argparse
import getpass
import http.client
import ipaddress
import json
import re
import socket
import threading

END = b"\x02\r"
RECT = re.compile(rb"RGB=RECTANGLE;([0-9]{1,4}),([0-9]{1,4});[0-9]{1,3};"
                  rb"([0-9]{1,3}),([0-9]{1,3}),([0-9]{1,3});"
                  rb"([0-9]{1,3}),([0-9]{1,3}),([0-9]{1,3})(?:;-?\d+(?:,-?\d+){1,3})?;?")


def dispatch(cmd, show):
    if cmd == b"CMD:GET_RESOLUTION":
        return b"OK:3840x2160\0"
    if cmd == b"CMD:GET_GPU_MEMORY":
        return b"OK:192\0"
    if cmd == b"TESTTEMPLATE:PatternDynamic:0,0,0":
        show("3840.2160.0.0.0.0.0.0")
    elif cmd.startswith(b"RGB=RECTANGLE"):
        match = RECT.fullmatch(cmd)
        if not match:
            raise ValueError("Unsupported rectangle encoding")
        w, h, *rgb = map(int, match.groups())
        if not 0 < w <= 3840 or not 0 < h <= 2160 or max(rgb) > 255:
            raise ValueError("Only 8-bit SDR within 3840 x 2160 is supported")
        show(".".join(map(str, (w, h, *rgb))))
    elif cmd.startswith(b"RGB=") and not cmd.startswith((b"RGB=TEXT", b"RGB=IMAGE")):
        raise ValueError("Unsupported pattern")
    return b""


def session(client, show):
    buf = b""
    while True:
        chunk = client.recv(1024)
        if not chunk:
            return
        buf += chunk
        while END in buf:
            cmd, buf = buf.split(END, 1)
            reply = dispatch(cmd, show)
            if reply:
                client.sendall(reply)
        if len(buf) > 4096:
            raise ValueError("Command too long")


def discover(udp, allowed):
    while True:
        data, peer = udp.recvfrom(128)
        if peer[0] in allowed and data.rstrip(b"\x00\r\n") == b"Who is a PGenerator":
            udp.sendto(b"This is a PGenerator", peer)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("projector", type=ipaddress.IPv4Address)
    args = parser.parse_args()
    ip = str(args.projector)
    if not any(args.projector in ipaddress.ip_network(n)
               for n in ("192.168.0.0/16", "172.16.0.0/12", "10.0.0.0/8")):
        parser.error("Use a private LAN address")
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as route:
        route.connect((ip, 8787))
        pc = route.getsockname()[0]
    headers = {"Origin": "http://" + ip + ":8787"}

    def post(path, value):
        conn = http.client.HTTPConnection(ip, 8787, timeout=6)
        try:
            conn.request("POST", "/" + path, value, headers)
            reply = conn.getresponse()
            if reply.status != 200:
                raise RuntimeError("HTTP %s. Check pairing and access mode." % reply.status)
            return json.loads(reply.read(2048))
        finally:
            conn.close()

    def show(patch):
        if post("command", "hcfr=" + patch).get("result") != "ok":
            raise RuntimeError("Enable control, then open Management > HCFR generator.")
        print("Displayed", patch, flush=True)

    with socket.socket() as tcp, socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as udp:
        tcp.bind((pc, 85))
        udp.bind(("", 1977))
        pin = getpass.getpass("Projector pairing code (trusted HTTP LAN only) > ")
        if not re.fullmatch("[0-9]{6}", pin):
            parser.error("Expected six digits")
        headers["Authorization"] = "Bearer " + post("pair", pin)["token"]
        try:
            show("3840.2160.0.0.0.0.0.0")
            tcp.listen(1)
            tcp.settimeout(1)
            threading.Thread(target=discover, args=(udp, {pc}), daemon=True).start()
            print("HCFR on this PC only. Select PGenerator at", pc, "· Ctrl+C to exit.")
            while True:
                try:
                    client, addr = tcp.accept()
                except socket.timeout:
                    continue
                with client:
                    if addr[0] == pc:
                        client.settimeout(300)
                        try:
                            session(client, show)
                        except (ConnectionResetError, socket.timeout):
                            pass
        except KeyboardInterrupt:
            pass
        finally:
            try:
                post("forget", "1")
            except Exception:
                print("Could not revoke pairing. Use Forget paired devices on the projector.")
            print("Press Back on the projector to leave the generator.")


if __name__ == "__main__":
    main()
