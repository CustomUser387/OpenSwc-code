package com.lituty.megacraftpe;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;
import java.util.Comparator;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.Future;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONObject;
import org.json.JSONException;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class AssetInstaller implements AutoCloseable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final File f22a;
    private final MusicConnectionFactory b;
    private final ThreadPoolExecutor c;
    private final ThreadPoolExecutor d;
    private final ArrayBlockingQueue e;
    private volatile long f;
    private volatile long g;
    private volatile boolean h;
    private volatile HttpsURLConnection i;
    private Future j;

    AssetInstaller(File file) {
        this(file, new MusicConnectionFactory() { // from class: com.lituty.megacraftpe.w0
            @Override // com.lituty.megacraftpe.MusicConnectionFactory
            public final HttpsURLConnection a(URL url) {
                return AssetInstaller.q(url);
            }
        });
    }

    static URL g(String str) throws IOException {
        if (str == null || !str.matches("[0-9a-f]{40}")) {
            throw new IOException("music_hash");
        }
        return new URL("https://resources.download.minecraft.net/" + str.substring(0, 2) + "/" + str);
    }

    private void h() {
        Future future = this.j;
        if (future != null) {
            future.cancel(true);
        }
        this.c.getQueue().clear();
        final HttpsURLConnection httpsURLConnection = this.i;
        if (httpsURLConnection != null) {
            try {
                this.d.execute(new Runnable() { // from class: a.v0
                    @Override // java.lang.Runnable
                    public final void run() {
                        httpsURLConnection.disconnect();
                    }
                });
            } catch (RejectedExecutionException unused) {
            }
        }
    }

    private void i(long j, long j2) throws IOException {
        if (!j(j, j2)) {
            throw new IOException("music_cancelled");
        }
    }

    private boolean j(long j, long j2) {
        return !this.h && this.f == j && this.g == j2 && !Thread.currentThread().isInterrupted();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: k, reason: merged with bridge method [inline-methods] */
    public void r(long j, long j2, String str, int i, String str2) throws Throwable {
        HttpsURLConnection httpsURLConnectionA;
        File file;
        File fileCreateTempFile;
        try {
            try {
                i(j, j2);
                if (!this.f22a.isDirectory() && !this.f22a.mkdirs()) {
                    throw new IOException("music_storage");
                }
                File[] fileArrListFiles = this.f22a.listFiles(new FilenameFilter() { // from class: com.lituty.megacraftpe.x0
                    @Override // java.io.FilenameFilter
                    public final boolean accept(File file2, String str3) {
                        return AssetInstaller.o(file2, str3);
                    }
                });
                if (fileArrListFiles != null) {
                    for (File file2 : fileArrListFiles) {
                        file2.delete();
                    }
                }
                File file3 = new File(this.f22a, str + ".ogg");
                if (x(file3, j, j2, str, i)) {
                    httpsURLConnectionA = null;
                } else {
                    i(j, j2);
                    httpsURLConnectionA = this.b.a(g(str));
                    try {
                        this.i = httpsURLConnectionA;
                        i(j, j2);
                        httpsURLConnectionA.setConnectTimeout(6000);
                        httpsURLConnectionA.setReadTimeout(10000);
                        httpsURLConnectionA.setInstanceFollowRedirects(false);
                        httpsURLConnectionA.setRequestProperty("Accept-Encoding", "identity");
                        httpsURLConnectionA.setRequestProperty("User-Agent", "MegaCraft VanillaMusic/1");
                        if (httpsURLConnectionA.getResponseCode() != 200) {
                            throw new IOException("music_http");
                        }
                        int contentLength = httpsURLConnectionA.getContentLength();
                        if (contentLength >= 0 && contentLength != i) {
                            throw new IOException("music_size");
                        }
                        fileCreateTempFile = File.createTempFile("music-", ".part", this.f22a);
                        try {
                            long jNanoTime = System.nanoTime();
                            InputStream inputStream = httpsURLConnectionA.getInputStream();
                            try {
                                FileOutputStream fileOutputStream = new FileOutputStream(fileCreateTempFile);
                                try {
                                    byte[] bArr = new byte[32768];
                                    int i2 = 0;
                                    while (true) {
                                        int i3 = inputStream.read(bArr);
                                        if (i3 != -1) {
                                            i(j, j2);
                                            if (System.nanoTime() - jNanoTime > 180000000000L) {
                                                throw new IOException("music_timeout");
                                            }
                                            if (i3 > i - i2) {
                                                throw new IOException("music_size");
                                            }
                                            fileOutputStream.write(bArr, 0, i3);
                                            i2 += i3;
                                        } else {
                                            if (i2 != i) {
                                                throw new IOException("music_size");
                                            }
                                            fileOutputStream.close();
                                            inputStream.close();
                                            if (!x(fileCreateTempFile, j, j2, str, i)) {
                                                throw new IOException("music_integrity");
                                            }
                                            synchronized (this) {
                                                try {
                                                    i(j, j2);
                                                    if (!fileCreateTempFile.renameTo(file3)) {
                                                        throw new IOException("music_storage");
                                                    }
                                                    try {
                                                        break;
                                                    } catch (Throwable th) {
                                                        th = th;
                                                        throw th;
                                                    }
                                                } catch (Throwable th2) {
                                                    Throwable th = th2;
                                                }
                                            }
                                        }
                                    }
                                } catch (Throwable th3) {
                                    try {
                                        fileOutputStream.close();
                                        throw th3;
                                    } catch (Throwable th4) {
                                        th3.addSuppressed(th4);
                                        throw th3;
                                    }
                                }
                            } catch (Throwable th5) {
                                if (inputStream == null) {
                                    throw th5;
                                }
                                try {
                                    inputStream.close();
                                    throw th5;
                                } catch (Throwable th6) {
                                    th5.addSuppressed(th6);
                                    throw th5;
                                }
                            }
                        } catch (Exception e) {
                            e = e;
                            try {
                                String message = e.getMessage();
                                JSONObject jSONObjectPut = new JSONObject().put("kind", "error");
                                if (message == null || !message.startsWith("music_")) {
                                    message = "music_download";
                                }
                                l(j, j2, jSONObjectPut.put("reason", message));
                            } catch (Exception unused) {
                            }
                            if (httpsURLConnectionA != null) {
                                httpsURLConnectionA.disconnect();
                                if (this.i == httpsURLConnectionA) {
                                    this.i = null;
                                }
                            }
                            if (fileCreateTempFile != null) {
                                fileCreateTempFile.delete();
                                return;
                            }
                            return;
                        }
                    } catch (Exception localE2) {
                        fileCreateTempFile = null;
                    } catch (Throwable th7) {
                        Throwable th = th7;
                        file = null;
                        if (httpsURLConnectionA != null) {
                            httpsURLConnectionA.disconnect();
                            if (this.i == httpsURLConnectionA) {
                                this.i = null;
                            }
                        }
                        if (file != null) {
                            file.delete();
                        }
                        throw th;
                    }
                }
                i(j, j2);
                file3.setLastModified(System.currentTimeMillis());
                w(file3, str2);
                i(j, j2);
                l(j, j2, new JSONObject().put("kind", "ready").put("hash", str).put("path", file3.getCanonicalPath()));
                if (httpsURLConnectionA != null) {
                    httpsURLConnectionA.disconnect();
                    if (this.i == httpsURLConnectionA) {
                        this.i = null;
                    }
                }
            } catch (Throwable th8) {
                Throwable th = th8;
            }
        } catch (Exception localE3) {
            httpsURLConnectionA = null;
            fileCreateTempFile = null;
        } catch (Throwable th9) {
            Throwable th = th9;
            httpsURLConnectionA = null;
            file = null;
        }
    }

    private synchronized void l(long j, long j2, JSONObject jSONObject) throws JSONException {
        if (j(j, j2)) {
            jSONObject.put("epoch", j).put("id", j2);
            this.e.clear();
            this.e.offer(jSONObject.toString());
        }
    }

    private static ThreadPoolExecutor m(final String str, int i) {
        return new ThreadPoolExecutor(1, 1, 0L, TimeUnit.MILLISECONDS, new ArrayBlockingQueue(i), new ThreadFactory() { // from class: com.lituty.megacraftpe.y0
            @Override // java.util.concurrent.ThreadFactory
            public final Thread newThread(Runnable runnable) {
                return AssetInstaller.p(str, runnable);
            }
        });
    }

    private static String n(byte[] bArr) {
        StringBuilder sb = new StringBuilder(40);
        for (byte b : bArr) {
            sb.append("0123456789abcdef".charAt((b & 255) >> 4));
            sb.append("0123456789abcdef".charAt(b & 15));
        }
        return sb.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean o(File file, String str) {
        return str.startsWith("music-") && str.endsWith(".part");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Thread p(String str, Runnable runnable) {
        Thread thread = new Thread(runnable, str);
        thread.setDaemon(true);
        return thread;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ HttpsURLConnection q(URL url) {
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
    public static /* synthetic */ boolean s(File file, String str) {
        return str.matches("[0-9a-f]{40}\\.ogg");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ int t(File file, File file2) {
        if (file.lastModified() < file2.lastModified()) {
            return -1;
        }
        return file.lastModified() > file2.lastModified() ? 1 : 0;
    }

    private void w(File file, String str) {
        File[] fileArrListFiles = this.f22a.listFiles(new FilenameFilter() { // from class: com.lituty.megacraftpe.z0
            @Override // java.io.FilenameFilter
            public final boolean accept(File file2, String str2) {
                return AssetInstaller.s(file2, str2);
            }
        });
        if (fileArrListFiles == null) {
            return;
        }
        Arrays.sort(fileArrListFiles, new Comparator() { // from class: com.lituty.megacraftpe.A0
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return AssetInstaller.t((File) obj, (File) obj2);
            }
        });
        long length = 0;
        for (File file2 : fileArrListFiles) {
            length += file2.length();
        }
        for (File file3 : fileArrListFiles) {
            if (length > 134217728 && !file3.equals(file)) {
                if (!file3.getName().equals(str + ".ogg")) {
                    long length2 = file3.length();
                    if (file3.delete()) {
                        length -= length2;
                    }
                }
            }
        }
    }

    private boolean x(File file, long j, long j2, String str, int i) throws NoSuchAlgorithmException, IOException {
        boolean z = false;
        if (!file.isFile() || file.length() != i) {
            return false;
        }
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-1");
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            byte[] bArr = new byte[32768];
            int i2 = 0;
            do {
                int i3 = fileInputStream.read(bArr);
                if (i3 == -1) {
                    if (i2 == i && str.equals(n(messageDigest.digest()))) {
                        z = true;
                    }
                    fileInputStream.close();
                    return z;
                }
                i(j, j2);
                if (i2 == 0 && (i3 < 4 || bArr[0] != 79 || bArr[1] != 103 || bArr[2] != 103 || bArr[3] != 83)) {
                    fileInputStream.close();
                    return false;
                }
                messageDigest.update(bArr, 0, i3);
                i2 += i3;
            } while (i2 <= i);
            fileInputStream.close();
            return false;
        } catch (Throwable th) {
            try {
                fileInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    @Override // java.lang.AutoCloseable
    public synchronized void close() {
        this.h = true;
        h();
        this.e.clear();
        this.c.shutdownNow();
        this.d.shutdown();
    }

    byte[] u() {
        String str = (String) this.e.poll();
        if (str == null) {
            str = "";
        }
        return str.getBytes(StandardCharsets.UTF_8);
    }

    synchronized boolean v(final long j, final long j2, final String str, final int i, final String str2) {
        if (this.h || j < this.f || j2 < 0) {
            return false;
        }
        if (j2 != 0) {
            try {
                g(str);
                if (i < 32 || i > 16777216 || str2 == null || (!str2.isEmpty() && !str2.matches("[0-9a-f]{40}"))) {
                    return false;
                }
            } catch (Exception unused) {
                return false;
            }
        }
        if (j == this.f && j2 == this.g && j2 != 0) {
            return true;
        }
        this.f = j;
        this.g = j2;
        this.e.clear();
        h();
        if (j2 == 0) {
            return true;
        }
        try {
            this.j = this.c.submit(new Runnable() { // from class: com.lituty.megacraftpe.v0
                @Override // java.lang.Runnable
                public final void run() {
                    try {
                        AssetInstaller.this.r(j, j2, str, i, str2);
                    } catch (Throwable t) {
                        throw new RuntimeException(t);
                    }
                }
            });
            return true;
        } catch (RejectedExecutionException unused2) {
            return false;
        }
    }

    AssetInstaller(File file, MusicConnectionFactory b0) {
        this.c = m("MegaCraft-music", 1);
        this.d = m("MegaCraft-music-cancel", 1);
        this.e = new ArrayBlockingQueue(4);
        this.f = -1L;
        this.f22a = new File(file, "music-assets");
        this.b = b0;
    }
}
