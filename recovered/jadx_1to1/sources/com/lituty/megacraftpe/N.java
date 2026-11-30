package com.lituty.megacraftpe;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URI;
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
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONObject;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class N implements AutoCloseable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final File f38a;
    private final ExecutorService b = Executors.newSingleThreadExecutor(new ThreadFactory() { // from class: com.lituty.megacraftpe.I
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return N.k(runnable);
        }
    });
    private final ArrayBlockingQueue c = new ArrayBlockingQueue(16);
    private volatile long d = -1;
    private volatile long e;
    private volatile boolean f;
    private volatile HttpURLConnection g;
    private Future h;

    N(File file) {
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
    */
    private void g(long j, long j2, String str, String str2) throws Throwable {
        HttpsURLConnection httpsURLConnection;
        File fileCreateTempFile;
        InputStream inputStream;
        FileOutputStream fileOutputStream;
        Throwable th;
        HttpsURLConnection httpsURLConnection2;
        MessageDigest messageDigest;
        HttpsURLConnection httpsURLConnection3 = null;
        try {
            URL urlS = s(str);
            String str3 = "pack_storage";
            if (!this.f38a.isDirectory()) {
                try {
                    if (!this.f38a.mkdirs()) {
                        throw new IOException("pack_storage");
                    }
                } catch (Exception e) {
                    e = e;
                    fileCreateTempFile = null;
                } catch (Throwable th2) {
                    th = th2;
                    httpsURLConnection = null;
                    fileCreateTempFile = null;
                }
            }
            String strJ = str2.isEmpty() ? j(MessageDigest.getInstance("SHA-256").digest(str.getBytes(StandardCharsets.UTF_8))) : str2;
            File file = new File(this.f38a, strJ + ".zip");
            long j3 = 33554432;
            if (!str2.isEmpty() && file.isFile() && file.length() <= 33554432 && str2.equals(f(file, "SHA-1"))) {
                t(file);
                file.setLastModified(System.currentTimeMillis());
                p(j, j2, file, str2);
                if (this.g == null) {
                    this.g = null;
                    return;
                }
                return;
            }
            fileCreateTempFile = File.createTempFile("pack-", ".part", this.f38a);
            try {
                long jNanoTime = System.nanoTime();
                boolean z = false;
                httpsURLConnection = null;
                int i = 0;
                while (e(j, j2)) {
                    try {
                        HttpsURLConnection httpsURLConnection4 = (HttpsURLConnection) urlS.openConnection();
                        try {
                            try {
                                this.g = httpsURLConnection4;
                                httpsURLConnection4.setSSLSocketFactory(new M(httpsURLConnection4.getSSLSocketFactory()));
                                httpsURLConnection4.setConnectTimeout(12000);
                                httpsURLConnection4.setReadTimeout(20000);
                                httpsURLConnection4.setInstanceFollowRedirects(z);
                                httpsURLConnection4.setRequestProperty("User-Agent", "MegaCraft/0.2.3-beta ResourcePack/1");
                                httpsURLConnection4.setRequestProperty("Accept-Encoding", "identity");
                                int responseCode = httpsURLConnection4.getResponseCode();
                                if (responseCode == 301 || responseCode == 302 || responseCode == 303 || responseCode == 307 || responseCode == 308) {
                                    httpsURLConnection3 = httpsURLConnection4;
                                    String str4 = str3;
                                    long j4 = j3;
                                    long j5 = jNanoTime;
                                    if (i >= 4) {
                                        throw new IOException("pack_redirects");
                                    }
                                    try {
                                        try {
                                            String headerField = httpsURLConnection3.getHeaderField("Location");
                                            if (headerField == null) {
                                                throw new IOException("pack_redirects");
                                            }
                                            urlS = s(new URL(urlS, headerField).toString());
                                            httpsURLConnection3.disconnect();
                                            i++;
                                            str3 = str4;
                                            httpsURLConnection = httpsURLConnection3;
                                            j3 = j4;
                                            jNanoTime = j5;
                                            z = false;
                                            httpsURLConnection3 = null;
                                        } catch (Exception e2) {
                                            e = e2;
                                        }
                                    } catch (Throwable th3) {
                                        th = th3;
                                        httpsURLConnection = httpsURLConnection3;
                                        if (httpsURLConnection != null) {
                                            httpsURLConnection.disconnect();
                                        }
                                        if (this.g == httpsURLConnection) {
                                            this.g = null;
                                        }
                                        if (fileCreateTempFile != null) {
                                            fileCreateTempFile.delete();
                                        }
                                        throw th;
                                    }
                                } else {
                                    if (responseCode != 200) {
                                        throw new IOException("pack_http_" + responseCode);
                                    }
                                    long contentLength = httpsURLConnection4.getContentLength();
                                    String str5 = "pack_size";
                                    if (contentLength > j3) {
                                        throw new IOException("pack_size");
                                    }
                                    MessageDigest messageDigest2 = MessageDigest.getInstance("SHA-1");
                                    InputStream inputStream2 = httpsURLConnection4.getInputStream();
                                    try {
                                        FileOutputStream fileOutputStream2 = new FileOutputStream(fileCreateTempFile);
                                        try {
                                            byte[] bArr = new byte[32768];
                                            String str6 = str3;
                                            long j6 = 0;
                                            long j7 = 0;
                                            while (true) {
                                                int i2 = inputStream2.read(bArr);
                                                if (i2 != -1) {
                                                    try {
                                                        if (e(j, j2)) {
                                                            long j8 = j6 + ((long) i2);
                                                            if (j8 > 33554432) {
                                                                throw new IOException(str5);
                                                            }
                                                            if (System.nanoTime() - jNanoTime > 110000000000L) {
                                                                throw new IOException("pack_timeout");
                                                            }
                                                            long j9 = jNanoTime;
                                                            fileOutputStream2.write(bArr, 0, i2);
                                                            messageDigest2.update(bArr, 0, i2);
                                                            long jNanoTime2 = System.nanoTime();
                                                            if (jNanoTime2 - j7 > 250000000) {
                                                                inputStream = inputStream2;
                                                                try {
                                                                    HttpsURLConnection httpsURLConnection5 = httpsURLConnection4;
                                                                    fileOutputStream = fileOutputStream2;
                                                                    try {
                                                                        messageDigest = messageDigest2;
                                                                        httpsURLConnection2 = httpsURLConnection5;
                                                                        try {
                                                                            i(j, j2, new JSONObject().put("kind", "progress").put("received", j8).put("total", Math.max(0L, contentLength)), false);
                                                                            j7 = jNanoTime2;
                                                                        } catch (Throwable th4) {
                                                                            th = th4;
                                                                        }
                                                                    } catch (Throwable th5) {
                                                                        th = th5;
                                                                        httpsURLConnection2 = httpsURLConnection5;
                                                                    }
                                                                } catch (Throwable th6) {
                                                                    th = th6;
                                                                    httpsURLConnection2 = httpsURLConnection4;
                                                                    fileOutputStream = fileOutputStream2;
                                                                }
                                                            } else {
                                                                inputStream = inputStream2;
                                                                messageDigest = messageDigest2;
                                                                httpsURLConnection2 = httpsURLConnection4;
                                                                fileOutputStream = fileOutputStream2;
                                                            }
                                                            j6 = j8;
                                                            messageDigest2 = messageDigest;
                                                            str5 = str5;
                                                            inputStream2 = inputStream;
                                                            jNanoTime = j9;
                                                            httpsURLConnection4 = httpsURLConnection2;
                                                            fileOutputStream2 = fileOutputStream;
                                                            contentLength = contentLength;
                                                            httpsURLConnection2 = httpsURLConnection4;
                                                            fileOutputStream = fileOutputStream2;
                                                            th = th;
                                                            try {
                                                                fileOutputStream.close();
                                                                throw th;
                                                            } catch (Throwable th7) {
                                                                th.addSuppressed(th7);
                                                                throw th;
                                                            }
                                                        }
                                                        fileOutputStream2.close();
                                                        try {
                                                            inputStream2.close();
                                                            httpsURLConnection4.disconnect();
                                                            if (this.g == httpsURLConnection4) {
                                                                this.g = null;
                                                            }
                                                            if (fileCreateTempFile != null) {
                                                                fileCreateTempFile.delete();
                                                                return;
                                                            }
                                                            return;
                                                        } catch (Throwable th8) {
                                                            th = th8;
                                                            httpsURLConnection = httpsURLConnection4;
                                                        }
                                                    } catch (Throwable th9) {
                                                        th = th9;
                                                        inputStream = inputStream2;
                                                    }
                                                } else {
                                                    inputStream = inputStream2;
                                                    MessageDigest messageDigest3 = messageDigest2;
                                                    long j10 = contentLength;
                                                    HttpsURLConnection httpsURLConnection6 = httpsURLConnection4;
                                                    fileOutputStream = fileOutputStream2;
                                                    try {
                                                        fileOutputStream.getFD().sync();
                                                        try {
                                                            fileOutputStream.close();
                                                            try {
                                                                try {
                                                                    inputStream.close();
                                                                    String strJ2 = j(messageDigest3.digest());
                                                                    if (j6 >= 22 && (j10 < 0 || j10 == j6)) {
                                                                        if (!str2.isEmpty()) {
                                                                            try {
                                                                            } catch (Throwable th10) {
                                                                                th = th10;
                                                                                httpsURLConnection = httpsURLConnection6;
                                                                            }
                                                                        }
                                                                        t(fileCreateTempFile);
                                                                        if (!e(j, j2)) {
                                                                            httpsURLConnection6.disconnect();
                                                                            if (this.g == httpsURLConnection6) {
                                                                                this.g = null;
                                                                            }
                                                                            if (fileCreateTempFile != null) {
                                                                                fileCreateTempFile.delete();
                                                                                return;
                                                                            }
                                                                            return;
                                                                        }
                                                                        httpsURLConnection3 = httpsURLConnection6;
                                                                        if (file.exists() && !file.delete()) {
                                                                            throw new IOException(str6);
                                                                        }
                                                                        if (!fileCreateTempFile.renameTo(file)) {
                                                                            throw new IOException(str6);
                                                                        }
                                                                        try {
                                                                            r(file);
                                                                            p(j, j2, file, strJ2);
                                                                            httpsURLConnection3.disconnect();
                                                                            if (this.g == httpsURLConnection3) {
                                                                                this.g = null;
                                                                                return;
                                                                            }
                                                                            return;
                                                                        } catch (Exception e3) {
                                                                            e = e3;
                                                                        } catch (Throwable th11) {
                                                                            th = th11;
                                                                            httpsURLConnection = httpsURLConnection3;
                                                                            fileCreateTempFile = null;
                                                                            if (httpsURLConnection != null) {
                                                                                httpsURLConnection.disconnect();
                                                                            }
                                                                            if (this.g == httpsURLConnection) {
                                                                                this.g = null;
                                                                            }
                                                                            if (fileCreateTempFile != null) {
                                                                                fileCreateTempFile.delete();
                                                                            }
                                                                            throw th;
                                                                        }
                                                                    }
                                                                    throw new IOException("pack_checksum");
                                                                } catch (Exception e4) {
                                                                    e = e4;
                                                                    httpsURLConnection3 = httpsURLConnection6;
                                                                }
                                                            } catch (Throwable th12) {
                                                                th = th12;
                                                                httpsURLConnection3 = httpsURLConnection6;
                                                                httpsURLConnection = httpsURLConnection3;
                                                            }
                                                        } catch (Throwable th13) {
                                                            th = th13;
                                                            Throwable th14 = th;
                                                            if (inputStream == null) {
                                                                throw th14;
                                                            }
                                                            try {
                                                                inputStream.close();
                                                                throw th14;
                                                            } catch (Throwable th15) {
                                                                th14.addSuppressed(th15);
                                                                throw th14;
                                                            }
                                                        }
                                                    } catch (Throwable th16) {
                                                        th = th16;
                                                        th = th;
                                                        fileOutputStream.close();
                                                        throw th;
                                                    }
                                                }
                                            }
                                        } catch (Throwable th17) {
                                            th = th17;
                                            inputStream = inputStream2;
                                            fileOutputStream = fileOutputStream2;
                                        }
                                    } catch (Throwable th18) {
                                        th = th18;
                                        inputStream = inputStream2;
                                    }
                                }
                            } catch (Exception e5) {
                                e = e5;
                                httpsURLConnection3 = httpsURLConnection4;
                            }
                        } catch (Throwable th19) {
                            th = th19;
                            httpsURLConnection3 = httpsURLConnection4;
                        }
                    } catch (Exception e6) {
                        e = e6;
                        httpsURLConnection3 = httpsURLConnection;
                    } catch (Throwable th20) {
                        th = th20;
                    }
                    if (httpsURLConnection != null) {
                        httpsURLConnection.disconnect();
                    }
                    if (this.g == httpsURLConnection) {
                        this.g = null;
                    }
                    if (fileCreateTempFile != null) {
                        fileCreateTempFile.delete();
                    }
                    throw th;
                }
                if (httpsURLConnection != null) {
                    httpsURLConnection.disconnect();
                }
                if (this.g == httpsURLConnection) {
                    this.g = httpsURLConnection3;
                }
                if (fileCreateTempFile != null) {
                    fileCreateTempFile.delete();
                    return;
                }
                return;
            } catch (Exception e7) {
                e = e7;
                httpsURLConnection3 = null;
            } catch (Throwable th21) {
                th = th21;
                httpsURLConnection = null;
            }
        } catch (Exception e8) {
            e = e8;
            httpsURLConnection3 = null;
        } catch (Throwable th22) {
            th = th22;
            httpsURLConnection = null;
        }
        fileCreateTempFile = null;
        i(j, j2, h(e.getMessage()), true);
        if (httpsURLConnection3 != null) {
            httpsURLConnection3.disconnect();
        }
        if (this.g == httpsURLConnection3) {
            this.g = null;
        }
        if (fileCreateTempFile != null) {
            fileCreateTempFile.delete();
        }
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

    private void p(long j, long j2, File file, String str) {
        i(j, j2, new JSONObject().put("kind", "ready").put("path", file.getCanonicalPath()).put("sha1", str).put("size", file.length()), true);
    }

    private void r(File file) {
        File[] fileArrListFiles = this.f38a.listFiles(new FilenameFilter() { // from class: com.lituty.megacraftpe.K
            @Override // java.io.FilenameFilter
            public final boolean accept(File file2, String str) {
                return N.m(file2, str);
            }
        });
        if (fileArrListFiles == null) {
            return;
        }
        Arrays.sort(fileArrListFiles, new Comparator() { // from class: com.lituty.megacraftpe.L
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return N.n((File) obj, (File) obj2);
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
        URL url = new URI(str).toURL();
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
                    public final void run() throws Throwable {
                        this.f31a.l(j, j2, str, str2);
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
