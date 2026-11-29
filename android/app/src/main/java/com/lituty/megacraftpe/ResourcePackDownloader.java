package com.lituty.megacraftpe;

import org.json.JSONException;

import java.io.File;
import java.io.FileInputStream;
import java.io.FilenameFilter;
import java.io.IOException;
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Enumeration;
import java.util.Locale;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadFactory;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.json.JSONObject;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class ResourcePackDownloader implements AutoCloseable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final File f38a;
    private final ExecutorService b = Executors.newSingleThreadExecutor(new ThreadFactory() { // from class: com.lituty.megacraftpe.I
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return ResourcePackDownloader.k(runnable);
        }
    });
    private final ArrayBlockingQueue c = new ArrayBlockingQueue(16);
    private volatile long d = -1;
    private volatile long e;
    private volatile boolean f;
    private volatile HttpURLConnection g;
    private Future h;

    ResourcePackDownloader(File file) {
        this.f38a = new File(file, "java-server-packs");
    }

    private boolean e(long j, long j2) {
        return !this.f && this.d == j && this.e == j2 && !Thread.currentThread().isInterrupted();
    }

    private static String f(File file, String str) throws NoSuchAlgorithmException, IOException {
        MessageDigest messageDigest = MessageDigest.getInstance(str);
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            byte[] bArr = new byte[32768];
            while (true) {
                int i = fileInputStream.read(bArr);
                if (i == -1) {
                    fileInputStream.close();
                    return j(messageDigest.digest());
                }
                messageDigest.update(bArr, 0, i);
            }
        } catch (Throwable th) {
            try {
                fileInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x0305 */
    /* JADX WARN: Code duplicated, block: B:231:0x03a5  */
    /* JADX WARN: Code duplicated, block: B:234:0x03ac  */
    /* JADX WARN: Code duplicated, block: B:236:0x03b1  */
    /* JADX WARN: Code restructure failed: missing block: B:129:0x0268, code lost:

        if (r37.equals(r7) != false) goto L135;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void g(long r32, long r34, java.lang.String r36, java.lang.String r37) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 951
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.lituty.megacraftpe.N.g(long, long, java.lang.String, java.lang.String):void");
    }

    private static JSONObject h(String str) {
        try {
            JSONObject jSONObjectPut = new JSONObject().put("kind", "error");
            if (str == null || !str.startsWith("pack_")) {
                str = "pack_download";
            }
            return jSONObjectPut.put("message", str);
        } catch (Exception unused) {
            return new JSONObject();
        }
    }

    private void i(long j, long j2, JSONObject jSONObject, boolean z) {
        if (e(j, j2)) {
            try {
                jSONObject.put("epoch", j).put("id", j2);
                if (z) {
                    this.c.clear();
                }
                this.c.offer(jSONObject.toString());
            } catch (Exception unused) {
            }
        }
    }

    private static String j(byte[] bArr) {
        StringBuilder sb = new StringBuilder(bArr.length * 2);
        for (byte b : bArr) {
            sb.append("0123456789abcdef".charAt((b & 255) >> 4));
            sb.append("0123456789abcdef".charAt(b & 15));
        }
        return sb.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Thread k(Runnable runnable) {
        Thread thread = new Thread(runnable, "MegaCraft-Java-pack");
        thread.setDaemon(true);
        return thread;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void l(long j, long j2, String str, String str2) throws Throwable {
        g(j, j2, str, str2.toLowerCase(Locale.ROOT));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean m(File file, String str) {
        return str.endsWith(".zip");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ int n(File file, File file2) {
        if (file.lastModified() < file2.lastModified()) {
            return -1;
        }
        return file.lastModified() > file2.lastModified() ? 1 : 0;
    }

    private void p(long j, long j2, File file, String str) throws IOException, JSONException {
        i(j, j2, new JSONObject().put("kind", "ready").put("path", file.getCanonicalPath()).put("sha1", str).put("size", file.length()), true);
    }

    private void r(File file) {
        File[] fileArrListFiles = this.f38a.listFiles(new FilenameFilter() { // from class: com.lituty.megacraftpe.K
            @Override // java.io.FilenameFilter
            public final boolean accept(File file2, String str) {
                return ResourcePackDownloader.m(file2, str);
            }
        });
        if (fileArrListFiles == null) {
            return;
        }
        Arrays.sort(fileArrListFiles, new Comparator() { // from class: com.lituty.megacraftpe.L
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return ResourcePackDownloader.n((File) obj, (File) obj2);
            }
        });
        long length = 0;
        for (File file2 : fileArrListFiles) {
            length += file2.length();
        }
        int length2 = fileArrListFiles.length;
        for (File file3 : fileArrListFiles) {
            if (!file3.equals(file) && (length > 67108864 || length2 > 16)) {
                long length3 = file3.length();
                if (file3.delete()) {
                    length -= length3;
                    length2--;
                }
            }
        }
    }

    static URL s(String str) throws IOException {
        if (str.length() > 2048 || str.indexOf(92) >= 0 || str.indexOf(13) >= 0 || str.indexOf(10) >= 0) {
            throw new IOException("pack_url");
        }
        URL url;
        try {
            url = new URI(str).toURL();
        } catch (URISyntaxException e) {
            throw new IOException(e);
        }
        if (!"https".equalsIgnoreCase(url.getProtocol()) || url.getHost().isEmpty() || url.getUserInfo() != null || url.getRef() != null || url.getPort() == 0 || url.getPort() > 65535) {
            throw new IOException("pack_url");
        }
        return url;
    }

    static void t(File file) throws IOException {
        ZipFile zipFile = new ZipFile(file);
        try {
            if (zipFile.size() < 1 || zipFile.size() > 16384 || zipFile.getEntry("pack.mcmeta") == null) {
                throw new IOException("pack_archive");
            }
            Enumeration<? extends ZipEntry> enumerationEntries = zipFile.entries();
            long j = 0;
            while (enumerationEntries.hasMoreElements()) {
                long size = enumerationEntries.nextElement().getSize();
                if (size < 0 || size > 8388608 || j > 134217728 - size) {
                    throw new IOException("pack_expanded_limit");
                }
                j += size;
            }
            zipFile.close();
        } catch (Throwable th) {
            try {
                zipFile.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    @Override // java.lang.AutoCloseable
    public synchronized void close() {
        try {
            this.f = true;
            this.e = 0L;
            Future future = this.h;
            if (future != null) {
                future.cancel(true);
            }
            HttpURLConnection httpURLConnection = this.g;
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
            this.b.shutdownNow();
            this.c.clear();
        } catch (Throwable th) {
            throw th;
        }
    }

    byte[] o() {
        String str = (String) this.c.poll();
        if (str == null) {
            str = "";
        }
        return str.getBytes(StandardCharsets.UTF_8);
    }

    synchronized boolean q(final long j, final long j2, final String str, final String str2) {
        if (!this.f && j >= this.d && str != null && str2 != null) {
            if (j == this.d && j2 == this.e && j2 != 0) {
                return true;
            }
            this.d = j;
            this.e = j2;
            this.c.clear();
            Future future = this.h;
            if (future != null) {
                future.cancel(true);
            }
            HttpURLConnection httpURLConnection = this.g;
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
            if (j2 == 0) {
                return true;
            }
            if (str.length() > 2048 || !str2.matches("(?i)[a-f0-9]{40}|")) {
                return false;
            }
            try {
                this.h = this.b.submit(new Runnable() { // from class: com.lituty.megacraftpe.J
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            ResourcePackDownloader.this.l(j, j2, str, str2);
                        } catch (Throwable t) {
                            throw new RuntimeException(t);
                        }
                    }
                });
                return true;
            } catch (RejectedExecutionException unused) {
                return false;
            }
        }
        return false;
    }
}
