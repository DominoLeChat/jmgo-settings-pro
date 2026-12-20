package com.jmgo.setting.update;

import java.io.IOException;
import java.net.URL;
import java.util.regex.Pattern;

final class Release {
    static final String REPO = "DominoLeChat/jmgo-settings-pro";
    static final long LIMIT = 150L * 1024 * 1024;
    private static final Pattern SEMVER = Pattern.compile("(0|[1-9][0-9]{0,5})(\\.(0|[1-9][0-9]{0,5})){2}");
    final String version, url, sha;
    final long size;

    static boolean newer(String version, String current) throws IOException {
        if (!SEMVER.matcher(version).matches() || !SEMVER.matcher(current).matches())
            throw new IOException("Unexpected version");
        String[] a = version.split("\\."), b = current.split("\\.");
        for (int i=0; i<3; i++) {
            int diff = Integer.parseInt(a[i]) - Integer.parseInt(b[i]);
            if (diff != 0) return diff > 0;
        }
        return false;
    }

    static String filename(String v) { return "JMGO-Setting-Pro-" + v + ".apk"; }

    Release(String v, String asset, String digest, long bytes) throws IOException {
        version = v;
        url = "https://github.com/" + REPO + "/releases/download/v" + v + "/" + filename(v);
        if (!SEMVER.matcher(v).matches() || !url.equals(asset) || bytes <= 0 || bytes > LIMIT
                || !digest.matches("sha256:[0-9a-f]{64}")) throw new IOException("Invalid asset");
        sha = digest.substring(7);
        size = bytes;
    }

    int percent(long bytes) {
        if (bytes < 0 || bytes > size) throw new IllegalArgumentException();
        return (int)(bytes * 100L / size);
    }

    static String mb(long bytes) {
        return String.format(java.util.Locale.US,"%.1f",bytes/1000000.0);
    }

    static boolean allowed(URL u) {
        String h = u.getHost();
        return "https".equals(u.getProtocol()) && (u.getPort()==-1 || u.getPort()==443)
            && u.getUserInfo()==null && ("api.github.com".equals(h) || "github.com".equals(h)
            || "release-assets.githubusercontent.com".equals(h) || "objects.githubusercontent.com".equals(h)
            || "github-releases.githubusercontent.com".equals(h));
    }
}
