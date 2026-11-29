package com.lituty.megacraftpe;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.Future;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class SkinDownloader implements AutoCloseable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final File f42a;
    private final SkinDecoderCallback b;
    private final HttpsConnectionFactory c;
    private final ThreadPoolExecutor d;
    private final ArrayBlockingQueue e;
    private final Map<Long, SkinDownloadState> f;
    private long g;
    private boolean h;

    SkinDownloader(File file, SkinDecoderCallback v) {
        this(file, v, new HttpsConnectionFactory() { // from class: com.lituty.megacraftpe.O
            @Override // com.lituty.megacraftpe.HttpsConnectionFactory
            public final HttpsURLConnection a(URL url) {
                return SkinDownloader.m(url);
            }
        });
    }

    private static byte[] f(String str) throws IOException {
        if (str.length() > 65536) {
            throw new IOException("skin_profile");
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        int i = 0;
        int i2 = 0;
        boolean z = false;
        for (int i3 = 0; i3 < str.length(); i3++) {
            char cCharAt = str.charAt(i3);
            if (cCharAt == '=') {
                z = true;
            } else {
                int iIndexOf = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".indexOf(cCharAt);
                if (iIndexOf < 0 || z) {
                    throw new IOException("skin_profile");
                }
                i2 = (i2 << 6) | iIndexOf;
                int i4 = i + 6;
                if (i4 >= 8) {
                    i -= 2;
                    byteArrayOutputStream.write((i2 >> i) & 255);
                } else {
                    i = i4;
                }
            }
        }
        if (i == 6 || (((1 << i) - 1) & i2) != 0) {
            throw new IOException("skin_profile");
        }
        return byteArrayOutputStream.toByteArray();
    }

    private void g() {
        for (SkinDownloadState x : this.f.values()) {
            x.e = true;
            Future future = x.g;
            if (future != null) {
                future.cancel(true);
            }
            if (x.f != null) {
                x.f.disconnect();
            }
        }
        this.f.clear();
        this.d.getQueue().clear();
    }

    private synchronized boolean h(SkinDownloadState x) {
        return (this.h || x.e || this.g != x.f41a || this.f.get(Long.valueOf(x.b)) != x || Thread.currentThread().isInterrupted()) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: i, reason: merged with bridge method [inline-methods] */
    public void n(SkinDownloadState x) throws Throwable {
        File file = null;
        try {
            try {
                URL urlR = r(x);
                if (!h(x)) {
                    synchronized (this) {
                        try {
                            if ((SkinDownloadState) this.f.get(Long.valueOf(x.b)) == x) {
                                this.f.remove(Long.valueOf(x.b));
                            }
                        } catch (Throwable th) {
                            throw th;
                        }
                    }
                    return;
                }
                if (!this.f42a.isDirectory() && !this.f42a.mkdirs()) {
                    throw new IOException("skin_storage");
                }
                String strSubstring = urlR.getPath().substring(9);
                File file2 = new File(this.f42a, strSubstring + ".rgba");
                if (!file2.isFile() || (file2.length() != 8192 && file2.length() != 16384)) {
                    byte[] bArrK = k(x, urlR, 262144);
                    byte[] bArr = {-119, 80, 78, 71, 13, 10, 26, 10};
                    if (bArrK.length < 33) {
                        throw new IOException("skin_png");
                    }
                    for (int i = 0; i < 8; i++) {
                        if (bArrK[i] != bArr[i]) {
                            throw new IOException("skin_png");
                        }
                    }
                    byte[] bArrA = this.b.a(bArrK);
                    if (bArrA.length != 8192 && bArrA.length != 16384) {
                        throw new IOException("skin_dimensions");
                    }
                    if (!h(x)) {
                        synchronized (this) {
                            try {
                                if ((SkinDownloadState) this.f.get(Long.valueOf(x.b)) == x) {
                                    this.f.remove(Long.valueOf(x.b));
                                }
                            } catch (Throwable th2) {
                                throw th2;
                            }
                        }
                        return;
                    }
                    File fileCreateTempFile = File.createTempFile("skin-", ".part", this.f42a);
                    try {
                        FileOutputStream fileOutputStream = new FileOutputStream(fileCreateTempFile);
                        try {
                            fileOutputStream.write(bArrA);
                            fileOutputStream.close();
                            if (!fileCreateTempFile.renameTo(file2)) {
                                throw new IOException("skin_storage");
                            }
                        } catch (Throwable th3) {
                            try {
                                fileOutputStream.close();
                            } catch (Throwable th4) {
                                th3.addSuppressed(th4);
                            }
                            throw th3;
                        }
                    } catch (Exception e) {
                        e = e;
                        file = fileCreateTempFile;
                        try {
                            String message = e.getMessage();
                            JSONObject jSONObjectPut = new JSONObject().put("kind", "skin_error");
                            if (message == null || !message.startsWith("skin_")) {
                                message = "skin_download";
                            }
                            j(x, jSONObjectPut.put("reason", message));
                        } catch (Exception unused) {
                        }
                        if (file != null) {
                            file.delete();
                        }
                        synchronized (this) {
                            try {
                                if ((SkinDownloadState) this.f.get(Long.valueOf(x.b)) == x) {
                                    this.f.remove(Long.valueOf(x.b));
                                }
                            } catch (Throwable th5) {
                                throw th5;
                            }
                        }
                        return;
                    } catch (Throwable th6) {
                        Throwable th = th6;
                        file = fileCreateTempFile;
                        if (file != null) {
                            file.delete();
                        }
                        synchronized (this) {
                            try {
                                if ((SkinDownloadState) this.f.get(Long.valueOf(x.b)) == x) {
                                    this.f.remove(Long.valueOf(x.b));
                                }
                            } catch (Throwable th7) {
                                throw th7;
                            }
                        }
                        throw th;
                    }
                }
                if (!h(x)) {
                    synchronized (this) {
                        try {
                            if ((SkinDownloadState) this.f.get(Long.valueOf(x.b)) == x) {
                                this.f.remove(Long.valueOf(x.b));
                            }
                        } catch (Throwable th8) {
                            throw th8;
                        }
                    }
                    return;
                }
                file2.setLastModified(System.currentTimeMillis());
                u(file2);
                j(x, new JSONObject().put("kind", "skin").put("path", file2.getCanonicalPath()).put("size", file2.length()).put("slim", x.d));
                synchronized (this) {
                    try {
                        if ((SkinDownloadState) this.f.get(Long.valueOf(x.b)) == x) {
                            this.f.remove(Long.valueOf(x.b));
                        }
                    } catch (Throwable th9) {
                        throw th9;
                    }
                }
            } catch (Exception localE2) {
            }
        } catch (Throwable th10) {
            Throwable th = th10;
        }
    }

    private synchronized void j(SkinDownloadState x, JSONObject jSONObject) throws JSONException {
        if (h(x)) {
            jSONObject.put("epoch", x.f41a).put("skin", -x.b);
            this.e.offer(jSONObject.toString());
        }
    }

    private byte[] k(SkinDownloadState x, URL url, int i) throws IOException {
        if (!h(x)) {
            throw new IOException("skin_cancelled");
        }
        long jNanoTime = System.nanoTime();
        URL urlT = url;
        for (int i2 = 0; i2 < 3; i2++) {
            HttpsURLConnection httpsURLConnectionA = this.c.a(urlT);
            x.f = httpsURLConnectionA;
            try {
                httpsURLConnectionA.setConnectTimeout(6000);
                httpsURLConnectionA.setReadTimeout(6000);
                httpsURLConnectionA.setInstanceFollowRedirects(false);
                httpsURLConnectionA.setRequestProperty("User-Agent", "MegaCraft JavaSkins/1");
                httpsURLConnectionA.setRequestProperty("Accept-Encoding", "identity");
                int responseCode = httpsURLConnectionA.getResponseCode();
                if (responseCode != 301 && responseCode != 302 && responseCode != 303 && responseCode != 307 && responseCode != 308) {
                    if (responseCode != 200) {
                        throw new IOException("skin_http");
                    }
                    if (httpsURLConnectionA.getContentLength() > i) {
                        throw new IOException("skin_size");
                    }
                    InputStream inputStream = httpsURLConnectionA.getInputStream();
                    try {
                        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                        try {
                            byte[] bArr = new byte[4096];
                            while (true) {
                                int i3 = inputStream.read(bArr);
                                if (i3 == -1) {
                                    byte[] byteArray = byteArrayOutputStream.toByteArray();
                                    byteArrayOutputStream.close();
                                    inputStream.close();
                                    httpsURLConnectionA.disconnect();
                                    if (x.f == httpsURLConnectionA) {
                                        x.f = null;
                                    }
                                    return byteArray;
                                }
                                if (!h(x) || System.nanoTime() - jNanoTime > 12000000000L) {
                                    break;
                                }
                                if (byteArrayOutputStream.size() > i - i3) {
                                    throw new IOException("skin_size");
                                }
                                byteArrayOutputStream.write(bArr, 0, i3);
                            }
                            throw new IOException("skin_cancelled");
                        } catch (Throwable th) {
                            try {
                                byteArrayOutputStream.close();
                                throw th;
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                                throw th;
                            }
                        }
                    } catch (Throwable th3) {
                        if (inputStream == null) {
                            throw th3;
                        }
                        try {
                            inputStream.close();
                            throw th3;
                        } catch (Throwable th4) {
                            th3.addSuppressed(th4);
                            throw th3;
                        }
                    }
                }
                urlT = t(new URL(urlT, httpsURLConnectionA.getHeaderField("Location")).toString());
                httpsURLConnectionA.disconnect();
                if (x.f == httpsURLConnectionA) {
                    x.f = null;
                }
            } catch (Throwable th5) {
                httpsURLConnectionA.disconnect();
                if (x.f == httpsURLConnectionA) {
                    x.f = null;
                }
                throw th5;
            }
        }
        throw new IOException("skin_redirect");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Thread l(Runnable runnable) {
        Thread thread = new Thread(runnable, "MegaCraft-Java-skin");
        thread.setDaemon(true);
        return thread;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ HttpsURLConnection m(URL url) {
        HttpsURLConnection httpsURLConnection;
        try {
            httpsURLConnection = (HttpsURLConnection) url.openConnection();
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
        httpsURLConnection.setSSLSocketFactory(new TlsSocketFactory(httpsURLConnection.getSSLSocketFactory()));
        return httpsURLConnection;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean o(File file, String str) {
        return str.endsWith(".rgba");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ int p(File file, File file2) {
        if (file.lastModified() < file2.lastModified()) {
            return -1;
        }
        return file.lastModified() > file2.lastModified() ? 1 : 0;
    }

    private URL r(SkinDownloadState x) throws JSONException, IOException {
        String str = x.c;
        if (str.startsWith("name:")) {
            str = "uuid:" + new JSONObject(new String(k(x, new URL("https://api.mojang.com/users/profiles/minecraft/" + str.substring(5)), 16384), StandardCharsets.UTF_8)).getString("id");
        }
        if (!str.startsWith("uuid:")) {
            return t(str);
        }
        String strSubstring = str.substring(5);
        if (!strSubstring.matches("[a-fA-F0-9]{32}")) {
            throw new IOException("skin_uuid");
        }
        JSONArray jSONArray = new JSONObject(new String(k(x, new URL("https://sessionserver.mojang.com/session/minecraft/profile/" + strSubstring), 65536), StandardCharsets.UTF_8)).getJSONArray("properties");
        boolean z = false;
        for (int i = 0; i < jSONArray.length() && i < 64; i++) {
            JSONObject jSONObject = jSONArray.getJSONObject(i);
            if ("textures".equals(jSONObject.optString("name"))) {
                JSONObject jSONObject2 = new JSONObject(new String(f(jSONObject.getString("value")), StandardCharsets.UTF_8)).getJSONObject("textures").getJSONObject("SKIN");
                JSONObject jSONObjectOptJSONObject = jSONObject2.optJSONObject("metadata");
                if (jSONObjectOptJSONObject != null && "slim".equals(jSONObjectOptJSONObject.optString("model"))) {
                    z = true;
                }
                x.d = z;
                return t(jSONObject2.getString("url"));
            }
        }
        throw new IOException("skin_missing");
    }

    static URL t(String str) throws IOException {
        URI uri;
        try {
            uri = new URI(str);
        } catch (URISyntaxException e) {
            throw new IOException(e);
        }
        String scheme = uri.getScheme();
        String host = uri.getHost();
        String rawPath = uri.getRawPath();
        if ((!"http".equals(scheme) && !"https".equals(scheme)) || !"textures.minecraft.net".equals(host) || uri.getPort() != -1 || uri.getUserInfo() != null || uri.getRawQuery() != null || uri.getRawFragment() != null || rawPath == null || !rawPath.matches("/texture/[a-fA-F0-9]{32,64}")) {
            throw new IOException("skin_url");
        }
        return new URL("https://textures.minecraft.net" + rawPath.toLowerCase(Locale.ROOT));
    }

    private void u(File file) {
        File[] fileArrListFiles = this.f42a.listFiles(new FilenameFilter() { // from class: com.lituty.megacraftpe.Q
            @Override // java.io.FilenameFilter
            public final boolean accept(File file2, String str) {
                return SkinDownloader.o(file2, str);
            }
        });
        if (fileArrListFiles == null || fileArrListFiles.length <= 64) {
            return;
        }
        Arrays.sort(fileArrListFiles, new Comparator() { // from class: com.lituty.megacraftpe.S
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return SkinDownloader.p((File) obj, (File) obj2);
            }
        });
        int length = fileArrListFiles.length;
        for (File file2 : fileArrListFiles) {
            if (length > 64 && !file2.equals(file) && file2.delete()) {
                length--;
            }
        }
    }

    private static void v(String str) throws IOException {
        if (str.startsWith("uuid:")) {
            if (!str.substring(5).matches("[a-fA-F0-9]{32}")) {
                throw new IOException("skin_uuid");
            }
        } else if (!str.startsWith("name:")) {
            t(str);
        } else if (!str.substring(5).matches("[A-Za-z0-9_]{1,16}")) {
            throw new IOException("skin_name");
        }
    }

    @Override // java.lang.AutoCloseable
    public synchronized void close() {
        this.h = true;
        g();
        this.e.clear();
        this.d.shutdownNow();
    }

    synchronized byte[] q() {
        String str;
        try {
            str = (String) this.e.poll();
            if (str == null) {
                str = "";
            }
        } catch (Throwable th) {
            throw th;
        }
        return str.getBytes(StandardCharsets.UTF_8);
    }

    synchronized boolean s(long j, long j2, String str, String str2) {
        if (!this.h) {
            long j3 = this.g;
            if (j >= j3) {
                if (j != j3 || j2 == 0) {
                    g();
                    this.e.clear();
                    this.g = j;
                }
                if (j2 == 0) {
                    return true;
                }
                if (j2 < 0 && j2 != Long.MIN_VALUE && str != null && str.length() <= 512 && this.f.size() < 32) {
                    if (this.f.containsKey(Long.valueOf(j2))) {
                        return true;
                    }
                    try {
                        v(str);
                        final SkinDownloadState x = new SkinDownloadState();
                        x.f41a = this.g;
                        x.b = j2;
                        x.c = str;
                        x.d = "skin:slim".equals(str2);
                        this.f.put(Long.valueOf(j2), x);
                        x.g = this.d.submit(new Runnable() { // from class: com.lituty.megacraftpe.P
                            @Override // java.lang.Runnable
                            public final void run() {
                                try {
                                    SkinDownloader.this.n(x);
                                } catch (Throwable t) {
                                    throw new RuntimeException(t);
                                }
                            }
                        });
                        return true;
                    } catch (Exception unused) {
                        this.f.remove(Long.valueOf(j2));
                        return false;
                    }
                }
                return false;
            }
        }
        return false;
    }

    SkinDownloader(File file, SkinDecoderCallback v, HttpsConnectionFactory w) {
        this.d = new ThreadPoolExecutor(2, 2, 0L, TimeUnit.MILLISECONDS, new ArrayBlockingQueue(32), new ThreadFactory() { // from class: com.lituty.megacraftpe.T
            @Override // java.util.concurrent.ThreadFactory
            public final Thread newThread(Runnable runnable) {
                return SkinDownloader.l(runnable);
            }
        });
        this.e = new ArrayBlockingQueue(64);
        this.f = new HashMap<Long, SkinDownloadState>();
        this.g = -1L;
        this.f42a = new File(file, "java-player-skins");
        this.b = v;
        this.c = w;
    }
}
