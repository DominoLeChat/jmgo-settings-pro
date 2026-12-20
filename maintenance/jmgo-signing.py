#!/usr/bin/env python3
"""Configure JMGO Setting Pro signing on the owner's Linux machine."""
import argparse, base64, getpass, hashlib, os, re, subprocess, sys
from pathlib import Path

REPO = "DominoLeChat/jmgo-settings-pro"
OLD = Path.home() / "projector-apk/workspace/keys/test.jks"
NEW = Path.home() / "jmgo-private/setting-pro.p12"
L13 = "b05da421ac41ef786545c18fc7bacf2337115906a72cd42ad82122a8f96f543e"

def run(args, data=None, env=None):
    return subprocess.run(args, input=data, stdout=subprocess.PIPE,
                          env=env, check=True).stdout

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["check","new","publish"])
    parser.add_argument("--new-key", action="store_true", help="Use the new Setting Pro key")
    args = parser.parse_args()
    fresh = args.new_key or args.action == "new"
    path = NEW if fresh else OLD
    os.umask(0o077)
    if not sys.stdin.isatty():
        sys.exit("Utiliser un terminal interactif.")
    if args.action == "new":
        path.parent.mkdir(mode=0o700, exist_ok=True)
        if os.path.lexists(path):
            sys.exit("Coffre déjà présent, aucun remplacement. Utiliser check --new-key.")
    elif not path.is_file():
        sys.exit(f"Coffre introuvable {path}")
    print(path)
    password = getpass.getpass("Mot de passe du coffre : ")
    if not password:
        sys.exit("Saisie vide.")
    keypass = password
    if args.action == "new":
        if len(password)<12 or not password.isascii() or password != getpass.getpass("Confirmer : "):
            sys.exit("Utiliser au moins 12 caractères ASCII identiques aux deux saisies.")
    elif not fresh:
        keypass = getpass.getpass("Mot de passe de la clé (Entrée si identique) : ") or password
    env = dict(os.environ, JMGO_STORE=password, JMGO_PRIVATE=keypass)
    def kt(*args):
        return run(["keytool","-J-Duser.language=en","-J-Duser.country=US",
                    "-keystore",str(path),"-storepass:env","JMGO_STORE",*args],env=env)
    if args.action == "new":
        kt("-genkeypair","-alias","settingpro","-storetype","PKCS12",
           "-keyalg","RSA","-keysize","3072","-validity","10000",
           "-dname","CN=JMGO Setting Pro")
    listing = kt("-list","-v").decode()
    aliases = re.findall(r"^Alias name: (.+)$",listing,re.M)
    if len(aliases)!=1 or "Entry type: PrivateKeyEntry" not in listing:
        sys.exit("Un seul alias avec clé privée est requis.")
    alias = aliases[0]
    fingerprint = hashlib.sha256(kt("-exportcert","-alias",alias)).hexdigest()
    print("SHA-256",fingerprint)
    if not fresh and fingerprint != L13:
        sys.exit("Certificat différent de L13.")
    kt("-certreq","-alias",alias,"-keypass:env","JMGO_PRIVATE")
    print("Signature de test réussie.", "Clé distincte de L13." if fresh else "Compatible L13.")
    if args.action != "publish":
        print("Aucun envoi. Sauvegarder le coffre hors VM et son mot de passe séparément.")
        return
    def gh(*args,data=None):
        return run(["gh",*args,"-R","github.com/"+REPO],data)
    if run(["gh","repo","view","github.com/"+REPO,"--json","visibility","--jq",".visibility"]).strip()!=b"PRIVATE":
        sys.exit("Dépôt privé non confirmé.")
    print("Configurer les trois secrets de signature et le certificat sur",REPO,
          "puis lancer la publication privée v1.0.0.")
    if input("Taper PUBLIER pour continuer : ") != "PUBLIER":
        sys.exit("Annulé.")
    gh("variable","set","JMGO_SIGNER_SHA256","--body",fingerprint)
    for name,value in [("JMGO_KS_PASS",password.encode()),("JMGO_KEY_PASS",keypass.encode()),
                       ("JMGO_KEYSTORE_B64",base64.b64encode(path.read_bytes()))]:
        gh("secret","set",name,data=value)
    gh("workflow","run","release.yml","--ref","main")
    print("Compilation demandée sur https://github.com/"+REPO+"/actions")

if __name__=="__main__":
    try:
        main()
    except subprocess.CalledProcessError as e:
        if e.cmd[0]=="keytool":
            print(e.stdout.decode(errors="replace").splitlines()[:1],file=sys.stderr)
        sys.exit("Échec de "+e.cmd[0]+". Vérifier le message ci-dessus.")
    except (OSError,KeyboardInterrupt,EOFError) as e:
        sys.exit(str(e) or "Interrompu.")
