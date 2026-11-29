package com.lituty.megacraftpe;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Locale;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class K0 implements AutoCloseable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final File f33a;
    private final File b;
    private final C0032d0 c;
    private final ThreadPoolExecutor d;
    private volatile boolean g;
    private long i;
    private long j;
    private long k;
    private long l;
    private FileOutputStream o;
    private MessageDigest p;
    private boolean q;
    private boolean r;
    private boolean s;
    private final ArrayBlockingQueue e = new ArrayBlockingQueue(64);
    private volatile long f = -1;
    private long h = -1;
    private String m = "";
    private String n = "";

    K0(File file) {
        File file2 = new File(file, "server-mods");
        this.f33a = file2;
        file2.mkdirs();
        File file3 = new File(file2, "download.part");
        this.b = file3;
        file3.delete();
        this.c = new C0032d0(file2);
        this.d = new ThreadPoolExecutor(1, 1, 0L, TimeUnit.SECONDS, new ArrayBlockingQueue(64), new ThreadFactory() { // from class: com.lituty.megacraftpe.I0
            @Override // java.util.concurrent.ThreadFactory
            public final Thread newThread(Runnable runnable) {
                return K0.h(runnable);
            }
        }, new ThreadPoolExecutor.AbortPolicy());
    }

    static byte[] c(String str) throws IOException {
        int i;
        if (str.isEmpty() || str.length() > 16388 || str.length() % 4 != 0) {
            throw new IOException("base64_size");
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        int i2 = 0;
        int i3 = 0;
        int i4 = 0;
        for (int i5 = 0; i5 < str.length(); i5++) {
            char cCharAt = str.charAt(i5);
            if (cCharAt == '=') {
                i3++;
                if (i5 < str.length() - 2 || i3 > 2) {
                    throw new IOException("base64_padding");
                }
            } else {
                if (i3 > 0) {
                    throw new IOException("base64_padding");
                }
                if (cCharAt >= 'A' && cCharAt <= 'Z') {
                    i = cCharAt - 'A';
                } else if (cCharAt >= 'a' && cCharAt <= 'z') {
                    i = cCharAt - 'G';
                } else if (cCharAt >= '0' && cCharAt <= '9') {
                    i = cCharAt + 4;
                } else if (cCharAt == '+') {
                    i = 62;
                } else {
                    i = cCharAt == '/' ? 63 : -1;
                }
                if (i < 0) {
                    throw new IOException("base64_character");
                }
                i4 = (i4 << 6) | i;
                int i6 = i2 + 6;
                if (i6 >= 8) {
                    i2 -= 2;
                    byteArrayOutputStream.write((i4 >> i2) & 255);
                } else {
                    i2 = i6;
                }
            }
        }
        if (i2 != i3 * 2 || (i2 > 0 && (i4 & ((1 << i2) - 1)) != 0)) {
            throw new IOException("base64_padding");
        }
        return byteArrayOutputStream.toByteArray();
    }

    private void d(JSONObject jSONObject) throws JSONException, IOException {
        if (this.g || this.h != this.f) {
            return;
        }
        jSONObject.put("epoch", this.h);
        if (!this.e.offer(jSONObject.toString())) {
            throw new IOException("response_queue_full");
        }
    }

    private void e(String str) {
        if (this.s || this.g || this.h != this.f) {
            return;
        }
        this.s = true;
        try {
            FileOutputStream fileOutputStream = this.o;
            if (fileOutputStream != null) {
                fileOutputStream.close();
            }
        } catch (IOException unused) {
        }
        this.o = null;
        this.b.delete();
        try {
            d(new JSONObject().put("kind", "error").put("message", str));
            d(new JSONObject().put("kind", "send").put("message", new JSONObject().put("v", 1).put("kind", "error").put("nonce", this.m).put("code", "client_mod_failed")));
        } catch (Exception unused2) {
        }
    }

    private static String f(File file) throws NoSuchAlgorithmException, IOException {
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            byte[] bArr = new byte[32768];
            while (true) {
                int i = fileInputStream.read(bArr);
                if (i == -1) {
                    fileInputStream.close();
                    return p(messageDigest.digest());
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

    private void g(JSONObject jSONObject) throws JSONException, IOException {
        if (jSONObject.optInt("v", 1) != 1) {
            return;
        }
        String strOptString = jSONObject.optString("kind");
        if (strOptString.equals("cancel")) {
            e("download_cancelled");
            return;
        }
        if (strOptString.equals("probe")) {
            String strOptString2 = jSONObject.optString("nonce");
            if (this.q || !strOptString2.matches("[a-f0-9]{32}")) {
                return;
            }
            this.m = strOptString2;
            o("hello");
            return;
        }
        if (strOptString.equals("tick")) {
            if (!this.q || this.r || this.s || this.o == null) {
                return;
            }
            long jNanoTime = System.nanoTime();
            if (jNanoTime - this.k > 300000000000L) {
                throw new IOException("download_timeout");
            }
            if (jNanoTime - this.l > 3000000000L) {
                o("get");
                return;
            }
            return;
        }
        if (strOptString.equals("offer")) {
            String strOptString3 = jSONObject.optString("nonce");
            String strOptString4 = jSONObject.optString("sha256");
            long jOptLong = jSONObject.optLong("size", -1L);
            if (!strOptString3.matches("[a-f0-9]{32}") || !strOptString4.matches("[a-f0-9]{64}") || jOptLong < 1 || jOptLong > 67108864) {
                throw new IOException("invalid_offer");
            }
            if (this.q) {
                if (!strOptString3.equals(this.m) || !strOptString4.equals(this.n) || jOptLong != this.i || this.s) {
                    throw new IOException("one_mod_per_session");
                }
                if (this.r) {
                    return;
                }
                o("get");
                return;
            }
            this.q = true;
            this.m = strOptString3;
            this.n = strOptString4;
            this.i = jOptLong;
            this.j = 0L;
            this.k = System.nanoTime();
            q("checking");
            File file = new File(new File(this.f33a, "community-mods"), this.n + ".zip");
            if (file.isFile() && file.length() == this.i && f(file).equals(this.n)) {
                l(this.c.j(this.n));
                return;
            }
            if (file.exists()) {
                this.c.v(this.n);
            }
            this.o = new FileOutputStream(this.b);
            this.p = MessageDigest.getInstance("SHA-256");
            k();
            o("get");
            return;
        }
        if (this.q && !this.s && jSONObject.optString("nonce").equals(this.m)) {
            if (strOptString.equals("installed")) {
                if (this.r) {
                    if (jSONObject.optBoolean("ok")) {
                        o("ready");
                        return;
                    } else {
                        e("client_mod_failed");
                        return;
                    }
                }
                return;
            }
            if (!strOptString.equals("chunk") || this.r || this.o == null) {
                return;
            }
            long jOptLong2 = jSONObject.optLong("offset", -1L);
            if (jOptLong2 < 0 || jOptLong2 >= this.i || jOptLong2 % 12288 != 0) {
                throw new IOException("chunk_offset");
            }
            byte[] bArrC = c(jSONObject.optString("data"));
            if (bArrC.length != Math.min(12288L, this.i - jOptLong2)) {
                throw new IOException("chunk_size");
            }
            long j = this.j;
            if (jOptLong2 < j) {
                return;
            }
            if (jOptLong2 > j) {
                o("get");
                return;
            }
            this.o.write(bArrC);
            this.p.update(bArrC);
            this.j += (long) bArrC.length;
            this.k = System.nanoTime();
            if (this.j != this.i) {
                if (jSONObject.optBoolean("batch_end")) {
                    k();
                    o("get");
                    return;
                }
                return;
            }
            q("preparing");
            this.o.getFD().sync();
            this.o.close();
            this.o = null;
            if (!p(this.p.digest()).equals(this.n)) {
                throw new IOException("sha256_mismatch");
            }
            try {
                FileInputStream fileInputStream = new FileInputStream(this.b);
                try {
                    JSONObject jSONObjectM = this.c.m(fileInputStream, "server-mod.zip");
                    fileInputStream.close();
                    this.b.delete();
                    if (!this.n.equals(jSONObjectM.optString("id"))) {
                        throw new IOException("sha256_mismatch");
                    }
                    l(jSONObjectM);
                } catch (Throwable th) {
                    try {
                        fileInputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                this.b.delete();
                throw th3;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Thread h(Runnable runnable) {
        Thread thread = new Thread(runnable, "MegaCraft-server-mod");
        thread.setDaemon(true);
        return thread;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void i(long j, String str) {
        if (this.g || j != this.f) {
            return;
        }
        try {
            if (this.h != j) {
                n();
                this.h = j;
            }
            if (str.isEmpty()) {
                return;
            }
            g(new JSONObject(str));
        } catch (Exception e) {
            e(e.getMessage() == null ? "invalid_zip" : e.getMessage());
        }
    }

    private void k() throws JSONException, IOException {
        d(new JSONObject().put("kind", "progress").put("received", this.j).put("total", this.i));
    }

    private void l(JSONObject jSONObject) throws JSONException, IOException {
        if (!jSONObject.optBoolean("runtime_available")) {
            throw new IOException("unsupported_mod");
        }
        this.r = true;
        d(new JSONObject().put("kind", "prepared").put("nonce", this.m).put("sha256", this.n));
    }

    private void n() {
        try {
            FileOutputStream fileOutputStream = this.o;
            if (fileOutputStream != null) {
                fileOutputStream.close();
            }
        } catch (IOException unused) {
        }
        this.o = null;
        this.b.delete();
        this.m = "";
        this.n = "";
        this.j = 0L;
        this.i = 0L;
        this.p = null;
        this.s = false;
        this.r = false;
        this.q = false;
    }

    private void o(String str) throws JSONException, IOException {
        JSONObject jSONObjectPut = new JSONObject().put("v", 1).put("kind", str).put("nonce", this.m);
        if (str.equals("get")) {
            this.l = System.nanoTime();
            jSONObjectPut.put("offset", this.j).put("window", 4);
        }
        if (str.equals("ready")) {
            jSONObjectPut.put("sha256", this.n);
        }
        d(new JSONObject().put("kind", "send").put("message", jSONObjectPut));
    }

    private static String p(byte[] bArr) {
        StringBuilder sb = new StringBuilder();
        for (byte b : bArr) {
            sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & 255)));
        }
        return sb.toString();
    }

    private void q(String str) throws JSONException, IOException {
        d(new JSONObject().put("kind", "stage").put("stage", str));
    }

    @Override // java.lang.AutoCloseable
    public synchronized void close() {
        this.g = true;
        this.f++;
        this.e.clear();
        this.d.shutdownNow();
        try {
            this.d.awaitTermination(3L, TimeUnit.SECONDS);
        } catch (InterruptedException unused) {
            Thread.currentThread().interrupt();
        }
        n();
    }

    byte[] j() {
        String str = (String) this.e.poll();
        if (str == null) {
            str = "";
        }
        return str.getBytes(StandardCharsets.UTF_8);
    }

    synchronized boolean m(final long j, final String str) {
        if (!this.g && str != null && str.length() <= 20000 && j >= this.f) {
            if (j > this.f) {
                this.f = j;
                this.e.clear();
            }
            try {
                this.d.execute(new Runnable() { // from class: com.lituty.megacraftpe.J0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f32a.i(j, str);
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
