package com.jmgo.setting.update;

import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.Toast;
import java.io.*;
import java.net.*;
import java.security.MessageDigest;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.*;

public final class Updates {
    private static final Handler UI = new Handler(Looper.getMainLooper());
    private static final AtomicBoolean BUSY = new AtomicBoolean();
    private static final String TITLE = "JMGO Setting Pro ";
    private static final long DAY = 86400000L;

    // Only the main thread owns the panel and transfer state. A hidden panel
    // can be reopened without starting another HTTP request.
    private static UpdatePanel panel;
    private static Release active;
    private static long received;
    private static boolean verifying;

    private Updates() {}

    public static void opened(Dialog dialog) {
        // onStart precedes attachment of the service's overlay window.
        UI.postDelayed(() -> {
            if (dialog.isShowing() && dialog.getWindow()!=null) {
                com.jmgo.setting.mqtt.Management.ready(dialog.getContext());
                check(dialog.getWindow().getDecorView(), false);
            }
        }, 1200);
    }

    public static void manual(View view) { check(view, true); }

    private static void toast(Context c, String text) {
        Toast.makeText(c, text, Toast.LENGTH_LONG).show();
    }

    private static void check(View view, boolean manual) {
        Context c = view.getContext().getApplicationContext();
        if (active!=null) {
            if (manual) offer(view,active);
            return;
        }
        SharedPreferences prefs = c.getSharedPreferences("setting_pro_updates", 0);
        long age = System.currentTimeMillis() - prefs.getLong("last", 0);
        if (!manual && (age>=0 && age<DAY || !view.isAttachedToWindow())) return;
        if (!BUSY.compareAndSet(false,true)) {
            if (manual) toast(c, "An update check or download is already running.");
            return;
        }
        if (manual) toast(c, "Checking GitHub for app updates…");
        new Thread(() -> {
            try {
                Release release = latest(c);
                UI.post(() -> {
                    BUSY.set(false);
                    if (release == null) {
                        if (manual) toast(c, "JMGO Setting Pro is up to date.");
                    } else if (!offer(view,release)) {
                        if (manual) toast(c,"Update available. Reopen System to try again.");
                        return;
                    }
                    prefs.edit().putLong("last",System.currentTimeMillis()).apply();
                });
            } catch (Exception e) {
                BUSY.set(false);
                // Retry a failed automatic check after one hour.
                prefs.edit().putLong("last",System.currentTimeMillis()-DAY+3600000L).apply();
                if (manual) UI.post(() -> toast(c,"Could not check GitHub. Try again later."));
            }
        }, "JMGO-release").start();
    }

    private static boolean offer(View anchor, Release r) {
        if (anchor.getWindowToken()==null) return false;
        if (panel!=null) return true;
        Context c = anchor.getContext().getApplicationContext();
        try {
            panel=new UpdatePanel(anchor,r,() -> download(c,r),() -> panel=null);
            if (active==r) panel.progress(received,verifying);
            return true;
        } catch (RuntimeException e) { return false; }
    }

    private static void progress(Release r,long bytes,boolean checking) {
        if (active!=r) return;
        received=bytes;
        verifying=checking;
        if (panel!=null) panel.progress(bytes,checking);
    }

    private static void finish() {
        active=null;
        if (panel!=null) panel.dismiss();
        BUSY.set(false);
    }

    private static void download(Context c, Release r) {
        if (!BUSY.compareAndSet(false,true)) return;
        active=r;
        progress(r,0,false);
        new Thread(() -> {
            File tmp = new File(c.getCacheDir(),"incoming.apk");
            try {
                MessageDigest md = MessageDigest.getInstance("SHA-256");
                try (FileOutputStream out = new FileOutputStream(tmp)) {
                    if (read(r.url, out, md, r.size, r) != r.size) throw new IOException();
                }
                UI.post(() -> progress(r,r.size,true));
                StringBuilder hex = new StringBuilder();
                for (byte b : md.digest()) hex.append(Integer.toHexString((b & 255)+256).substring(1));
                if (!r.sha.equals(hex.toString())) throw new IOException("Checksum");
                PackageManager pm = c.getPackageManager();
                PackageInfo installed = pm.getPackageInfo(c.getPackageName(), PackageManager.GET_SIGNATURES);
                PackageInfo apk = pm.getPackageArchiveInfo(tmp.getAbsolutePath(), PackageManager.GET_SIGNATURES);
                if (apk==null || !installed.packageName.equals(apk.packageName)
                        || apk.versionCode<=installed.versionCode || !(TITLE+r.version).equals(apk.versionName)
                        || apk.signatures==null || installed.signatures==null
                        || apk.signatures.length!=1 || installed.signatures.length!=1
                        || !installed.signatures[0].equals(apk.signatures[0]))
                    throw new IOException("Package or signer mismatch");
                if (!tmp.renameTo(new File(c.getCacheDir(),"update.apk"))) throw new IOException();
                UI.post(() -> {
                    finish();
                    try {
                        c.startActivity(new Intent(Intent.ACTION_VIEW)
                            .setDataAndType(ApkProvider.URI, ApkProvider.MIME)
                            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_GRANT_READ_URI_PERMISSION));
                    } catch (RuntimeException e) {
                        toast(c,"Could not open Android installer. Install the APK from GitHub Releases.");
                        return;
                    }
                    // The menu is an overlay: left open, it stays above the installer and keeps the remote.
                    // Close it only now, since a visible window is what lets the app start an activity.
                    com.jmgo.setting.mqtt.PhoneMenu.close();
                });
            } catch (Exception e) {
                tmp.delete();
                UI.post(() -> {
                    finish();
                    toast(c,"Update download or verification failed. Nothing installed.");
                });
            }
        }, "JMGO-download").start();
    }

    private static Release latest(Context c) throws Exception {
        ByteArrayOutputStream data = new ByteArrayOutputStream();
        read("https://api.github.com/repos/"+Release.REPO+"/releases/latest",data,null,1048576,null);
        JSONObject json = new JSONObject(data.toString("UTF-8"));
        String tag = json.getString("tag_name");
        if (json.getBoolean("draft") || json.getBoolean("prerelease") || !tag.startsWith("v"))
            throw new IOException();
        String version = tag.substring(1);
        String current = c.getPackageManager().getPackageInfo(c.getPackageName(),0).versionName;
        if (!current.startsWith(TITLE)) throw new IOException();
        if (!Release.newer(version,current.substring(TITLE.length()))) return null;
        JSONArray assets = json.getJSONArray("assets");
        for (int i=0;i<assets.length();i++) {
            JSONObject a = assets.getJSONObject(i);
            if (Release.filename(version).equals(a.getString("name")))
                return new Release(version,a.getString("browser_download_url"),a.getString("digest"),a.getLong("size"));
        }
        throw new IOException("No signed APK");
    }

    private static long read(String url, OutputStream out, MessageDigest hash, long max, Release transfer) throws IOException {
        URL next = new URL(url);
        for (int hop=0;hop<5 && Release.allowed(next);hop++) {
            HttpURLConnection conn = (HttpURLConnection)next.openConnection();
            try {
                conn.setInstanceFollowRedirects(false);
                conn.setConnectTimeout(10000);
                conn.setReadTimeout(30000);
                conn.setRequestProperty("User-Agent","JMGO-Setting-Pro");
                conn.setRequestProperty("Accept-Encoding","identity");
                conn.setUseCaches(false);
                int status = conn.getResponseCode();
                if (status==301 || status==302 || status==303 || status==307 || status==308) {
                    next = new URL(next,conn.getHeaderField("Location"));
                    continue;
                }
                if (status!=200) throw new IOException();
                try (InputStream in = conn.getInputStream()) {
                    byte[] buf = new byte[32768];
                    long total = 0;
                    int n, lastPercent=0;
                    while ((n=in.read(buf))!=-1) {
                        total+=n;
                        if (total>max) throw new IOException();
                        if (hash!=null) hash.update(buf,0,n);
                        out.write(buf,0,n);
                        // At most one UI task per whole percent. Metadata has no progress bar.
                        if (transfer!=null && transfer.percent(total)>lastPercent) {
                            lastPercent=transfer.percent(total);
                            final long written=total;
                            UI.post(() -> progress(transfer,written,false));
                        }
                    }
                    return total;
                }
            } finally { conn.disconnect(); }
        }
        throw new IOException("Invalid redirect");
    }
}
