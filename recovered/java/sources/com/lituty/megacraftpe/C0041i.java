package com.lituty.megacraftpe;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Iterator;
import java.util.Locale;
import java.util.Set;
import java.util.TreeSet;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.Callable;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.zip.ZipFile;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.lituty.megacraftpe.i, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class C0041i implements AutoCloseable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f53a;
    private final SharedPreferences b;
    private final SharedPreferences c;
    private final ThreadPoolExecutor d;
    private final ThreadPoolExecutor e;
    private volatile boolean g;
    private volatile HttpURLConnection i;
    private final ArrayBlockingQueue f = new ArrayBlockingQueue(32);
    private long h = 0;

    C0041i(Context context) {
        Context applicationContext = context.getApplicationContext();
        this.f53a = applicationContext;
        this.b = applicationContext.getSharedPreferences("community_auth", 0);
        this.c = applicationContext.getSharedPreferences("community_local", 0);
        TimeUnit timeUnit = TimeUnit.SECONDS;
        ThreadPoolExecutor threadPoolExecutor = new ThreadPoolExecutor(1, 1, 30L, timeUnit, new ArrayBlockingQueue(8), new ThreadFactory() { // from class: com.lituty.megacraftpe.c
            @Override // java.util.concurrent.ThreadFactory
            public final Thread newThread(Runnable runnable) {
                return C0041i.y(runnable);
            }
        });
        this.d = threadPoolExecutor;
        threadPoolExecutor.allowCoreThreadTimeOut(true);
        ThreadPoolExecutor threadPoolExecutor2 = new ThreadPoolExecutor(1, 1, 30L, timeUnit, new ArrayBlockingQueue(8), new ThreadFactory() { // from class: com.lituty.megacraftpe.d
            @Override // java.util.concurrent.ThreadFactory
            public final Thread newThread(Runnable runnable) {
                return C0041i.z(runnable);
            }
        });
        this.e = threadPoolExecutor2;
        threadPoolExecutor2.allowCoreThreadTimeOut(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ File A(String str) {
        return new C0032d0(this.f53a.getFilesDir()).d(str);
    }

    private static String C(byte[] bArr) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < bArr.length; i += 3) {
            byte b = bArr[i];
            int i2 = b & 255;
            int i3 = i + 1;
            int i4 = i3 < bArr.length ? bArr[i3] & 255 : 0;
            int i5 = i + 2;
            int i6 = i5 < bArr.length ? bArr[i5] & 255 : 0;
            sb.append("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".charAt(i2 >> 2));
            sb.append("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".charAt(((b & 3) << 4) | (i4 >> 4)));
            char cCharAt = '=';
            sb.append(i3 < bArr.length ? "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".charAt(((i4 & 15) << 2) | (i6 >> 6)) : '=');
            if (i5 < bArr.length) {
                cCharAt = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".charAt(i6 & 63);
            }
            sb.append(cCharAt);
        }
        return sb.toString();
    }

    private static boolean E(String str) {
        return str.startsWith("/forum/") || str.startsWith("/mods") || str.contains("/comments?");
    }

    /* JADX WARN: Code duplicated, block: B:99:0x01d6  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v20 */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v4, types: [java.net.HttpURLConnection] */
    private void F(int i, String str, JSONObject jSONObject, boolean z) throws Throwable {
        ?? r2;
        String str2;
        Throwable th;
        Throwable th2;
        final String str3 = str;
        String string = this.b.getString("token", "");
        if (string.isEmpty()) {
            k(i, 401, l("session_expired"), false);
            return;
        }
        File file = (File) this.e.submit(new Callable() { // from class: com.lituty.megacraftpe.e
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return this.f48a.A(str3);
            }
        }).get();
        if (file.length() < 22 || file.length() > 67108864) {
            throw new IOException("limit");
        }
        byte[] bytes = jSONObject.toString().getBytes(StandardCharsets.UTF_8);
        if (bytes.length > 4096) {
            throw new IOException("metadata");
        }
        String strC = C(bytes);
        HttpsURLConnection httpsURLConnectionI = i(new URL("https://latecraft.ru/megacraft/api/v1/mods/upload"));
        this.i = httpsURLConnectionI;
        try {
            try {
                httpsURLConnectionI.setRequestMethod("POST");
                httpsURLConnectionI.setReadTimeout(120000);
                httpsURLConnectionI.setDoOutput(true);
                httpsURLConnectionI.setFixedLengthStreamingMode(file.length());
                httpsURLConnectionI.setRequestProperty("Content-Type", "application/zip");
                httpsURLConnectionI.setRequestProperty("Authorization", "Bearer " + string);
                httpsURLConnectionI.setRequestProperty("X-MegaCraft-Archive-Sha256", str3);
                httpsURLConnectionI.setRequestProperty("X-MegaCraft-Mod", strC);
                AbstractC0043j.d(httpsURLConnectionI, "POST", "/mods/upload", AbstractC0043j.a(str3 + "\n" + strC), string, this.h);
                FileInputStream fileInputStream = new FileInputStream(file);
                try {
                    OutputStream outputStream = httpsURLConnectionI.getOutputStream();
                    try {
                        byte[] bArr = new byte[32768];
                        while (true) {
                            int i2 = fileInputStream.read(bArr);
                            if (i2 == -1) {
                                if (outputStream != null) {
                                    try {
                                        outputStream.close();
                                    } catch (Throwable th3) {
                                        th = th3;
                                        str3 = null;
                                        fileInputStream.close();
                                        throw th;
                                    }
                                }
                                fileInputStream.close();
                                int responseCode = httpsURLConnectionI.getResponseCode();
                                InputStream errorStream = responseCode >= 400 ? httpsURLConnectionI.getErrorStream() : httpsURLConnectionI.getInputStream();
                                try {
                                    JSONObject jSONObjectU = u(G(errorStream, 524288));
                                    if (errorStream != null) {
                                        errorStream.close();
                                    }
                                    if (z || responseCode != 403 || jSONObjectU.optJSONObject("error") == null || !jSONObjectU.getJSONObject("error").optString("code").equals("client_clock") || jSONObjectU.optLong("server_time") <= 0) {
                                        if (responseCode == 401) {
                                            this.b.edit().clear().commit();
                                        }
                                        k(i, responseCode, jSONObjectU, false);
                                        httpsURLConnectionI.disconnect();
                                        if (this.i == httpsURLConnectionI) {
                                            this.i = null;
                                            return;
                                        }
                                        return;
                                    }
                                    this.h = (jSONObjectU.getLong("server_time") * 1000) - System.currentTimeMillis();
                                    httpsURLConnectionI.disconnect();
                                    F(i, str3, jSONObject, true);
                                    httpsURLConnectionI.disconnect();
                                    if (this.i == httpsURLConnectionI) {
                                        this.i = null;
                                        return;
                                    }
                                    return;
                                } catch (Throwable th4) {
                                    str3 = null;
                                    str3 = null;
                                    if (errorStream == null) {
                                        throw th4;
                                    }
                                    try {
                                        errorStream.close();
                                        throw th4;
                                    } catch (Throwable th5) {
                                        th4.addSuppressed(th5);
                                        throw th4;
                                    }
                                }
                            }
                            try {
                                if (this.g || Thread.currentThread().isInterrupted()) {
                                    throw new InterruptedIOException();
                                }
                                outputStream.write(bArr, 0, i2);
                            } catch (Throwable th6) {
                                th2 = th6;
                                str2 = null;
                                if (outputStream == null) {
                                    throw th2;
                                }
                                try {
                                    try {
                                        outputStream.close();
                                        throw th2;
                                    } catch (Throwable th7) {
                                        th2.addSuppressed(th7);
                                        throw th2;
                                    }
                                } catch (Throwable th8) {
                                    th = th8;
                                    th = th;
                                    str3 = str2;
                                    fileInputStream.close();
                                    throw th;
                                }
                                th = th8;
                                th = th;
                                str3 = str2;
                                try {
                                    fileInputStream.close();
                                    throw th;
                                } catch (Throwable th9) {
                                    th.addSuppressed(th9);
                                    throw th;
                                }
                            }
                        }
                    } catch (Throwable th10) {
                        str2 = null;
                        th2 = th10;
                    }
                } catch (Throwable th11) {
                    th = th11;
                    str2 = null;
                }
            } catch (Throwable th12) {
                th = th12;
                r2 = str3;
                httpsURLConnectionI.disconnect();
                if (this.i == httpsURLConnectionI) {
                    this.i = r2;
                }
                throw th;
            }
        } catch (Throwable th13) {
            th = th13;
            r2 = 0;
            httpsURLConnectionI.disconnect();
            if (this.i == httpsURLConnectionI) {
                this.i = r2;
            }
            throw th;
        }
    }

    private static byte[] G(InputStream inputStream, int i) throws IOException {
        if (inputStream == null) {
            throw new IOException("empty");
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[8192];
        while (true) {
            int i2 = inputStream.read(bArr);
            if (i2 == -1) {
                return byteArrayOutputStream.toByteArray();
            }
            if (byteArrayOutputStream.size() + i2 > i) {
                throw new IOException("limit");
            }
            byteArrayOutputStream.write(bArr, 0, i2);
        }
    }

    private static byte[] H(File file, int i) throws IOException {
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            byte[] bArrG = G(fileInputStream, i);
            fileInputStream.close();
            return bArrG;
        } catch (Throwable th) {
            try {
                fileInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private JSONObject I(String str, boolean z) throws IOException {
        String str2 = "/mods/" + str;
        String string = this.b.getString("token", "");
        HttpsURLConnection httpsURLConnectionI = i(new URL("https://latecraft.ru/megacraft/api/v1" + str2));
        this.i = httpsURLConnectionI;
        try {
            httpsURLConnectionI.setRequestMethod("GET");
            if (!string.isEmpty()) {
                httpsURLConnectionI.setRequestProperty("Authorization", "Bearer " + string);
            }
            AbstractC0043j.c(httpsURLConnectionI, "GET", str2, "", string, this.h);
            int responseCode = httpsURLConnectionI.getResponseCode();
            InputStream errorStream = responseCode >= 400 ? httpsURLConnectionI.getErrorStream() : httpsURLConnectionI.getInputStream();
            try {
                JSONObject jSONObjectU = u(G(errorStream, 524288));
                if (errorStream != null) {
                    errorStream.close();
                }
                if (!z && responseCode == 403 && jSONObjectU.optJSONObject("error") != null && jSONObjectU.getJSONObject("error").optString("code").equals("client_clock") && jSONObjectU.optLong("server_time") > 0) {
                    this.h = (jSONObjectU.getLong("server_time") * 1000) - System.currentTimeMillis();
                    httpsURLConnectionI.disconnect();
                    JSONObject jSONObjectI = I(str, true);
                    httpsURLConnectionI.disconnect();
                    if (this.i == httpsURLConnectionI) {
                        this.i = null;
                    }
                    return jSONObjectI;
                }
                if (responseCode != 200 || !jSONObjectU.optBoolean("ok")) {
                    throw new IOException("mod");
                }
                JSONObject jSONObject = jSONObjectU.getJSONObject("mod");
                if (!str.equals(jSONObject.optString("id"))) {
                    throw new IOException("mod");
                }
                httpsURLConnectionI.disconnect();
                if (this.i == httpsURLConnectionI) {
                    this.i = null;
                }
                return jSONObject;
            } catch (Throwable th) {
                if (errorStream != null) {
                    try {
                        errorStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            httpsURLConnectionI.disconnect();
            if (this.i == httpsURLConnectionI) {
                this.i = null;
            }
            throw th3;
        }
    }

    private static String K(byte[] bArr) {
        StringBuilder sb = new StringBuilder();
        for (byte b : MessageDigest.getInstance("SHA-256").digest(bArr)) {
            sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & 255)));
        }
        return sb.toString();
    }

    private static void L(File file, byte[] bArr) {
        File file2 = new File(file.getPath() + ".tmp");
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            try {
                fileOutputStream.write(bArr);
                fileOutputStream.getFD().sync();
                fileOutputStream.close();
                if (!file2.renameTo(file)) {
                    throw new IOException("storage");
                }
                file2.delete();
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Throwable th3) {
            file2.delete();
            throw th3;
        }
    }

    private HttpsURLConnection i(URL url) throws IOException {
        if (!url.getProtocol().equals("https") || !url.getHost().equalsIgnoreCase("latecraft.ru") || url.getUserInfo() != null || (url.getPort() != -1 && url.getPort() != 443)) {
            throw new IOException("origin");
        }
        HttpsURLConnection httpsURLConnection = (HttpsURLConnection) url.openConnection();
        httpsURLConnection.setConnectTimeout(12000);
        httpsURLConnection.setReadTimeout(20000);
        httpsURLConnection.setInstanceFollowRedirects(false);
        httpsURLConnection.setRequestProperty("User-Agent", "MegaCraft/0.2.1 Community/1");
        return httpsURLConnection;
    }

    private void j(JSONObject jSONObject) throws JSONException {
        TreeSet treeSetO = o();
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("threads");
        if (jSONArrayOptJSONArray != null) {
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                JSONObject jSONObject2 = jSONArrayOptJSONArray.getJSONObject(i);
                jSONObject2.put("favorite", treeSetO.contains(Long.valueOf(jSONObject2.optLong("id"))));
            }
        }
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("thread");
        if (jSONObjectOptJSONObject != null) {
            jSONObjectOptJSONObject.put("favorite", treeSetO.contains(Long.valueOf(jSONObjectOptJSONObject.optLong("id"))));
        }
    }

    private void k(int i, int i2, JSONObject jSONObject, boolean z) {
        if (this.g) {
            return;
        }
        try {
            this.f.offer(new JSONObject().put("id", i).put("status", i2).put("body", jSONObject).put("cached", z).toString());
        } catch (Exception unused) {
        }
    }

    private static JSONObject l(String str) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("schema", 1).put("ok", false).put("error", new JSONObject().put("code", str));
        } catch (Exception unused) {
        }
        return jSONObject;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: m, reason: merged with bridge method [inline-methods] */
    public void B(int i, String str, String str2, String str3) throws Throwable {
        n(i, str, str2, str3, false);
    }

    /* JADX WARN: Code duplicated, block: B:101:0x02eb A[Catch: all -> 0x00b0, Exception -> 0x00fe, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:103:0x02f9 A[Catch: all -> 0x00b0, Exception -> 0x00fe, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:107:0x0314 A[Catch: all -> 0x0688, Exception -> 0x068d, TRY_ENTER, TRY_LEAVE, TryCatch #15 {Exception -> 0x068d, blocks: (B:33:0x0103, B:37:0x0135, B:46:0x0179, B:70:0x0217, B:80:0x028a, B:84:0x029b, B:88:0x02ac, B:107:0x0314, B:116:0x0350), top: B:389:0x0103 }] */
    /* JADX WARN: Code duplicated, block: B:121:0x037c A[Catch: all -> 0x0393, Exception -> 0x0399, TRY_LEAVE, TryCatch #9 {Exception -> 0x0399, blocks: (B:119:0x0376, B:121:0x037c), top: B:381:0x0376 }] */
    /* JADX WARN: Code duplicated, block: B:130:0x03a1 A[Catch: all -> 0x054b, Exception -> 0x0683, TRY_ENTER, TRY_LEAVE, TryCatch #19 {all -> 0x054b, blocks: (B:117:0x036a, B:130:0x03a1, B:149:0x0408, B:169:0x0442, B:192:0x048b, B:194:0x0491, B:204:0x04b5, B:210:0x04c7, B:212:0x04cd, B:214:0x04df, B:200:0x04a8), top: B:395:0x036a }] */
    /* JADX WARN: Code duplicated, block: B:139:0x03d5  */
    /* JADX WARN: Code duplicated, block: B:142:0x03e7 A[Catch: all -> 0x0393, Exception -> 0x03ca, TryCatch #16 {Exception -> 0x03ca, blocks: (B:134:0x03c6, B:142:0x03e7, B:144:0x03ed, B:146:0x03f3, B:153:0x0417, B:155:0x042c, B:165:0x043d, B:164:0x043a), top: B:391:0x03c6 }] */
    /* JADX WARN: Code duplicated, block: B:148:0x0406  */
    /* JADX WARN: Code duplicated, block: B:168:0x0441  */
    /* JADX WARN: Code duplicated, block: B:172:0x044a A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:175:0x0452  */
    /* JADX WARN: Code duplicated, block: B:181:0x0470  */
    /* JADX WARN: Code duplicated, block: B:194:0x0491 A[Catch: all -> 0x054b, Exception -> 0x0655, TRY_LEAVE, TryCatch #18 {Exception -> 0x0655, blocks: (B:192:0x048b, B:194:0x0491, B:204:0x04b5, B:200:0x04a8), top: B:393:0x048b }] */
    /* JADX WARN: Code duplicated, block: B:24:0x00c4 A[Catch: all -> 0x00b0, Exception -> 0x00b6, TRY_ENTER, TRY_LEAVE, TryCatch #4 {Exception -> 0x00b6, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:26:0x00cd A[Catch: all -> 0x0688, Exception -> 0x0694, TRY_ENTER, TRY_LEAVE, TryCatch #17 {all -> 0x0688, blocks: (B:10:0x008d, B:22:0x00bc, B:26:0x00cd, B:33:0x0103, B:37:0x0135, B:46:0x0179, B:70:0x0217, B:80:0x028a, B:84:0x029b, B:88:0x02ac, B:107:0x0314, B:116:0x0350), top: B:392:0x008d }] */
    /* JADX WARN: Code duplicated, block: B:29:0x00db A[Catch: all -> 0x00b0, Exception -> 0x00fe, TRY_ENTER, TRY_LEAVE, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:327:0x0674 A[Catch: all -> 0x057c, Exception -> 0x057e, TryCatch #31 {Exception -> 0x057e, all -> 0x057c, blocks: (B:253:0x0560, B:255:0x0566, B:257:0x056e, B:281:0x05cd, B:283:0x05d1, B:285:0x05dc, B:287:0x05e4, B:289:0x05f0, B:296:0x0609, B:298:0x0613, B:300:0x061b, B:302:0x0623, B:306:0x063b, B:308:0x0643, B:309:0x0646, B:304:0x062b, B:265:0x0580, B:267:0x0594, B:269:0x059e, B:271:0x05a6, B:277:0x05b4, B:279:0x05c8, B:290:0x05f4, B:291:0x05fb, B:292:0x05fc, B:293:0x0603, B:324:0x0669, B:323:0x0666, B:325:0x066a, B:326:0x0673, B:327:0x0674, B:328:0x067d, B:319:0x0660, B:201:0x04ac), top: B:415:0x0489, inners: #1, #30 }] */
    /* JADX WARN: Code duplicated, block: B:343:0x069e A[Catch: all -> 0x06cf, TRY_LEAVE, TryCatch #22 {all -> 0x06cf, blocks: (B:341:0x0698, B:343:0x069e, B:347:0x06b5, B:355:0x06d2, B:359:0x06db), top: B:399:0x0698 }] */
    /* JADX WARN: Code duplicated, block: B:349:0x06c5  */
    /* JADX WARN: Code duplicated, block: B:351:0x06cc  */
    /* JADX WARN: Code duplicated, block: B:357:0x06d6  */
    /* JADX WARN: Code duplicated, block: B:358:0x06d9  */
    /* JADX WARN: Code duplicated, block: B:35:0x010b A[Catch: all -> 0x00b0, Exception -> 0x00fe, TRY_ENTER, TRY_LEAVE, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:361:0x06e5  */
    /* JADX WARN: Code duplicated, block: B:366:0x06f1  */
    /* JADX WARN: Code duplicated, block: B:368:0x06f8  */
    /* JADX WARN: Code duplicated, block: B:37:0x0135 A[Catch: all -> 0x0688, Exception -> 0x068d, TRY_ENTER, TRY_LEAVE, TryCatch #15 {Exception -> 0x068d, blocks: (B:33:0x0103, B:37:0x0135, B:46:0x0179, B:70:0x0217, B:80:0x028a, B:84:0x029b, B:88:0x02ac, B:107:0x0314, B:116:0x0350), top: B:389:0x0103 }] */
    /* JADX WARN: Code duplicated, block: B:381:0x0376 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:387:0x03a7 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:389:0x0103 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:393:0x048b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:399:0x0698 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:39:0x013d A[Catch: all -> 0x00b0, Exception -> 0x00fe, TRY_ENTER, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:401:0x0410 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:41:0x0164 A[Catch: all -> 0x00b0, Exception -> 0x00fe, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:420:0x02fc A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:423:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:428:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:429:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:431:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:432:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:433:? A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:434:? A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:43:0x016b A[Catch: all -> 0x00b0, Exception -> 0x00fe, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:46:0x0179 A[Catch: all -> 0x0688, Exception -> 0x068d, TRY_ENTER, TRY_LEAVE, TryCatch #15 {Exception -> 0x068d, blocks: (B:33:0x0103, B:37:0x0135, B:46:0x0179, B:70:0x0217, B:80:0x028a, B:84:0x029b, B:88:0x02ac, B:107:0x0314, B:116:0x0350), top: B:389:0x0103 }] */
    /* JADX WARN: Code duplicated, block: B:49:0x0185 A[Catch: all -> 0x00b0, Exception -> 0x00fe, TRY_ENTER, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:51:0x019c A[Catch: all -> 0x00b0, Exception -> 0x00fe, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:60:0x01c7 A[Catch: all -> 0x00b0, Exception -> 0x00fe, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:61:0x01cf A[Catch: all -> 0x00b0, Exception -> 0x00fe, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:64:0x01ec A[Catch: all -> 0x00b0, Exception -> 0x00fe, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:66:0x020b A[Catch: all -> 0x00b0, Exception -> 0x00fe, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:68:0x0211 A[Catch: all -> 0x00b0, Exception -> 0x00fe, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:70:0x0217 A[Catch: all -> 0x0688, Exception -> 0x068d, TRY_ENTER, TRY_LEAVE, TryCatch #15 {Exception -> 0x068d, blocks: (B:33:0x0103, B:37:0x0135, B:46:0x0179, B:70:0x0217, B:80:0x028a, B:84:0x029b, B:88:0x02ac, B:107:0x0314, B:116:0x0350), top: B:389:0x0103 }] */
    /* JADX WARN: Code duplicated, block: B:76:0x0233 A[Catch: all -> 0x00b0, Exception -> 0x00fe, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:78:0x026f A[Catch: all -> 0x00b0, Exception -> 0x00fe, TRY_LEAVE, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:82:0x0292 A[Catch: all -> 0x00b0, Exception -> 0x00fe, TRY_ENTER, TRY_LEAVE, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:84:0x029b A[Catch: all -> 0x0688, Exception -> 0x068d, TRY_ENTER, TRY_LEAVE, TryCatch #15 {Exception -> 0x068d, blocks: (B:33:0x0103, B:37:0x0135, B:46:0x0179, B:70:0x0217, B:80:0x028a, B:84:0x029b, B:88:0x02ac, B:107:0x0314, B:116:0x0350), top: B:389:0x0103 }] */
    /* JADX WARN: Code duplicated, block: B:86:0x02a3 A[Catch: all -> 0x00b0, Exception -> 0x00fe, TRY_ENTER, TRY_LEAVE, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:88:0x02ac A[Catch: all -> 0x0688, Exception -> 0x068d, TRY_ENTER, TRY_LEAVE, TryCatch #15 {Exception -> 0x068d, blocks: (B:33:0x0103, B:37:0x0135, B:46:0x0179, B:70:0x0217, B:80:0x028a, B:84:0x029b, B:88:0x02ac, B:107:0x0314, B:116:0x0350), top: B:389:0x0103 }] */
    /* JADX WARN: Code duplicated, block: B:90:0x02b4 A[Catch: all -> 0x00b0, Exception -> 0x00fe, TRY_ENTER, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:99:0x02e7 A[Catch: all -> 0x00b0, Exception -> 0x00fe, TryCatch #7 {all -> 0x00b0, blocks: (B:13:0x0099, B:15:0x00a1, B:24:0x00c4, B:29:0x00db, B:35:0x010b, B:39:0x013d, B:41:0x0164, B:44:0x0175, B:43:0x016b, B:49:0x0185, B:51:0x019c, B:53:0x01a6, B:55:0x01ae, B:57:0x01b8, B:60:0x01c7, B:62:0x01d6, B:64:0x01ec, B:66:0x020b, B:67:0x0210, B:61:0x01cf, B:68:0x0211, B:69:0x0216, B:72:0x021f, B:74:0x0225, B:76:0x0233, B:78:0x026f, B:82:0x0292, B:86:0x02a3, B:90:0x02b4, B:92:0x02c7, B:95:0x02ce, B:96:0x02d3, B:97:0x02d4, B:99:0x02e7, B:101:0x02eb, B:103:0x02f9, B:104:0x02fc, B:105:0x02ff, B:110:0x0322, B:112:0x0328, B:114:0x0338), top: B:377:0x0099 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:121:0x037c, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:78:0x026f, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:99:0x02e7, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r13v12 */
    /* JADX WARN: Type inference failed for: r13v14 */
    /* JADX WARN: Type inference failed for: r13v15 */
    /* JADX WARN: Type inference failed for: r13v18 */
    /* JADX WARN: Type inference failed for: r13v2, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r13v23 */
    /* JADX WARN: Type inference failed for: r13v24 */
    /* JADX WARN: Type inference failed for: r13v26 */
    /* JADX WARN: Type inference failed for: r13v27 */
    /* JADX WARN: Type inference failed for: r13v29, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r13v31 */
    /* JADX WARN: Type inference failed for: r13v32 */
    /* JADX WARN: Type inference failed for: r13v33 */
    /* JADX WARN: Type inference failed for: r13v34 */
    /* JADX WARN: Type inference failed for: r13v35 */
    /* JADX WARN: Type inference failed for: r13v36 */
    /* JADX WARN: Type inference failed for: r13v37 */
    /* JADX WARN: Type inference failed for: r4v10 */
    /* JADX WARN: Type inference failed for: r4v11, types: [java.net.HttpURLConnection] */
    /* JADX WARN: Type inference failed for: r4v12, types: [java.net.HttpURLConnection] */
    /* JADX WARN: Type inference failed for: r4v13 */
    /* JADX WARN: Type inference failed for: r4v14 */
    /* JADX WARN: Type inference failed for: r4v20 */
    /* JADX WARN: Type inference failed for: r4v21 */
    /* JADX WARN: Type inference failed for: r4v22 */
    /* JADX WARN: Type inference failed for: r4v32 */
    /* JADX WARN: Type inference failed for: r4v40 */
    /* JADX WARN: Type inference failed for: r4v41 */
    /* JADX WARN: Type inference failed for: r4v43 */
    /* JADX WARN: Type inference failed for: r4v7 */
    /* JADX WARN: Type inference failed for: r4v71 */
    /* JADX WARN: Type inference failed for: r4v72 */
    /* JADX WARN: Type inference failed for: r4v73 */
    /* JADX WARN: Type inference failed for: r4v74 */
    /* JADX WARN: Type inference failed for: r4v75 */
    /* JADX WARN: Type inference failed for: r4v76 */
    /* JADX WARN: Type inference failed for: r4v77 */
    /* JADX WARN: Type inference failed for: r4v8 */
    /* JADX WARN: Type inference failed for: r4v9, types: [java.net.HttpURLConnection] */
    private void n(int i, String str, String str2, String str3, boolean z) throws Throwable {
        ?? r4;
        Throwable th;
        HttpsURLConnection httpsURLConnectionI;
        ?? r5;
        Exception exc;
        Throwable th2;
        ?? r6;
        ?? r13;
        String str4;
        File file;
        String str5;
        File file2;
        char c;
        char c2;
        File file3;
        ?? r7;
        File file4;
        ?? r8;
        ?? r14;
        ?? r15;
        Object obj;
        File file5;
        long j;
        char c3;
        String str6;
        File file6;
        OutputStream outputStream;
        int responseCode;
        ?? r16;
        String contentType;
        String str7;
        HttpURLConnection httpURLConnection;
        File file7;
        File[] fileArrListFiles;
        int i2;
        String strT;
        long j2;
        JSONObject jSONObject;
        TreeSet treeSetO;
        boolean z2;
        C0032d0 c0032d0;
        String str8;
        JSONObject jSONObjectPut;
        String str9 = str2;
        boolean zStartsWith = str9.startsWith("/feed?");
        File cacheDir = this.f53a.getCacheDir();
        StringBuilder sb = new StringBuilder();
        sb.append("community-feed-");
        sb.append(zStartsWith ? str9.substring(str2.length() - 2) : "none");
        sb.append(".json");
        File file8 = new File(cacheDir, sb.toString());
        File file9 = new File(file8.getPath() + ".etag");
        String string = this.b.getString("token", "");
        if (str9.equals("/auth/logout")) {
            this.b.edit().clear().commit();
        }
        try {
            try {
                if (!str9.endsWith("/publish")) {
                    if (str9.equals("/local/mods/install")) {
                        s(i, new JSONObject(str3));
                        return;
                    }
                    if (str9.equals("/local/mods/prune")) {
                        new C0032d0(this.f53a.getFilesDir()).s();
                        k(i, 200, new JSONObject().put("schema", 1).put("ok", true), false);
                        return;
                    }
                    if (str9.equals("/local/mods")) {
                        k(i, 200, new JSONObject().put("schema", 1).put("ok", true).put("mods", new C0032d0(this.f53a.getFilesDir()).p()), false);
                        return;
                    }
                    if (str9.matches("/local/mods/[a-f0-9]{64}(/remove)?")) {
                        c0032d0 = new C0032d0(this.f53a.getFilesDir());
                        str8 = str9.split("/")[3];
                        jSONObjectPut = new JSONObject().put("schema", 1).put("ok", true);
                        if (str9.endsWith("/remove")) {
                            c0032d0.v(str8);
                        } else {
                            jSONObjectPut.put("mod", c0032d0.j(str8));
                        }
                        k(i, 200, jSONObjectPut, false);
                        return;
                    }
                    if (str9.matches("/forum/threads/[1-9][0-9]{0,9}/favorite")) {
                        j2 = Long.parseLong(str9.split("/")[3]);
                        jSONObject = new JSONObject(str3);
                        if (jSONObject.opt("favorite") instanceof Boolean) {
                            throw new IOException("favorite");
                        }
                        treeSetO = o();
                        z2 = jSONObject.getBoolean("favorite");
                        if (!z2) {
                        }
                        if (z2) {
                            treeSetO.add(Long.valueOf(j2));
                        } else {
                            treeSetO.remove(Long.valueOf(j2));
                        }
                        if (this.c.edit().putString("favorites", t(treeSetO)).commit()) {
                            throw new IOException("storage");
                        }
                        k(i, 200, new JSONObject().put("schema", 1).put("ok", true).put("thread_id", j2).put("favorite", z2), false);
                        return;
                    }
                    if (str9.startsWith("/forum/threads?")) {
                        strT = t(o());
                        if (strT.isEmpty()) {
                            k(i, 200, new JSONObject().put("schema", 1).put("ok", true).put("threads", new JSONArray()).put("page", Integer.parseInt(str9.substring(str9.lastIndexOf(61) + 1))).put("has_more", false), false);
                            return;
                        }
                        str9 = str9.replace("favorites=1", "favorites=0") + "&ids=" + strT;
                    }
                    str5 = str9;
                    if (str5.equals("/local/image")) {
                        p(i, new JSONObject(str3));
                        return;
                    }
                    if (str5.equals("/local/install")) {
                        r(i, new JSONObject(str3));
                        return;
                    }
                    if (str5.equals("/local/remove")) {
                        file7 = new File(this.f53a.getFilesDir(), "community-pack.json");
                        if (file7.exists()) {
                            throw new IOException("storage");
                        }
                        fileArrListFiles = new File(this.f53a.getFilesDir(), "community-packs").listFiles();
                        if (fileArrListFiles != null) {
                            for (File file10 : fileArrListFiles) {
                                if (file10.getName().matches("[a-f0-9]{64}\\.zip")) {
                                    file10.delete();
                                }
                            }
                        }
                        k(i, 200, new JSONObject().put("schema", 1).put("ok", true), false);
                        return;
                    }
                    if (!str5.equals("/me")) {
                    }
                    httpsURLConnectionI = i(new URL("https://latecraft.ru/megacraft/api/v1" + str5));
                    this.i = httpsURLConnectionI;
                    httpsURLConnectionI.setRequestMethod(str);
                    httpsURLConnectionI.setRequestProperty("Accept", "application/json");
                    if (!zStartsWith) {
                        if (E(str5)) {
                            j = 0;
                            c3 = 0;
                            str6 = "expires_at";
                            file5 = file8;
                            AbstractC0043j.c(httpsURLConnectionI, str, str5, str3, string, this.h);
                            file5 = file5;
                        } else {
                            str6 = "expires_at";
                            file5 = file8;
                            c3 = 0;
                            j = 0;
                        }
                        if (!zStartsWith) {
                            file6 = file9;
                        } else {
                            file6 = file9;
                        }
                        if (str.equals("POST")) {
                            byte[] bytes = str3.getBytes(StandardCharsets.UTF_8);
                            httpsURLConnectionI.setDoOutput(true);
                            httpsURLConnectionI.setRequestProperty("Content-Type", "application/json; charset=utf-8");
                            httpsURLConnectionI.setFixedLengthStreamingMode(bytes.length);
                            outputStream = httpsURLConnectionI.getOutputStream();
                            outputStream.write(bytes);
                            outputStream.close();
                        }
                        responseCode = httpsURLConnectionI.getResponseCode();
                        r16 = 304;
                        if (responseCode == 304) {
                            if (file5.isFile()) {
                                r16 = file5;
                                JSONObject jSONObjectU = u(H(r16, c3 == true ? 1 : 0));
                                r16.setLastModified(System.currentTimeMillis());
                                k(i, 200, jSONObjectU, false);
                                httpsURLConnectionI.disconnect();
                                if (this.i == httpsURLConnectionI) {
                                    this.i = null;
                                    return;
                                }
                                return;
                            }
                        }
                        File file11 = file5;
                        httpsURLConnectionI = null;
                        if (responseCode < 500) {
                            throw new IOException("server");
                        }
                        contentType = httpsURLConnectionI.getContentType();
                        if (contentType != null) {
                        }
                        throw new IOException("response");
                    }
                    if (!string.isEmpty()) {
                        httpsURLConnectionI.setRequestProperty("Authorization", "Bearer " + string);
                    }
                    if (E(str5)) {
                        j = 0;
                        c3 = 0;
                        str6 = "expires_at";
                        file5 = file8;
                        AbstractC0043j.c(httpsURLConnectionI, str, str5, str3, string, this.h);
                        file5 = file5;
                    } else {
                        str6 = "expires_at";
                        file5 = file8;
                        c3 = 0;
                        j = 0;
                    }
                    if (!zStartsWith) {
                        file6 = file9;
                    } else {
                        file6 = file9;
                    }
                    if (str.equals("POST")) {
                        byte[] bytes2 = str3.getBytes(StandardCharsets.UTF_8);
                        httpsURLConnectionI.setDoOutput(true);
                        httpsURLConnectionI.setRequestProperty("Content-Type", "application/json; charset=utf-8");
                        httpsURLConnectionI.setFixedLengthStreamingMode(bytes2.length);
                        outputStream = httpsURLConnectionI.getOutputStream();
                        outputStream.write(bytes2);
                        outputStream.close();
                    }
                    responseCode = httpsURLConnectionI.getResponseCode();
                    r16 = 304;
                    if (responseCode == 304) {
                        if (file5.isFile()) {
                            r16 = file5;
                            JSONObject jSONObjectU2 = u(H(r16, c3 == true ? 1 : 0));
                            r16.setLastModified(System.currentTimeMillis());
                            k(i, 200, jSONObjectU2, false);
                            httpsURLConnectionI.disconnect();
                            if (this.i == httpsURLConnectionI) {
                                this.i = null;
                                return;
                            }
                            return;
                        }
                    }
                    File file12 = file5;
                    httpsURLConnectionI = null;
                    if (responseCode < 500) {
                        throw new IOException("server");
                    }
                    contentType = httpsURLConnectionI.getContentType();
                    if (contentType != null) {
                    }
                    throw new IOException("response");
                    if (zStartsWith) {
                        if (r13.isFile()) {
                            k(i, 200, u(H(r13, 524288)), true);
                            if (httpsURLConnectionI != null) {
                                httpsURLConnectionI.disconnect();
                                if (this.i == httpsURLConnectionI) {
                                    this.i = r5;
                                    return;
                                }
                                return;
                            }
                            return;
                        }
                    }
                    if (exc instanceof SocketTimeoutException) {
                        str4 = "timeout";
                    } else {
                        str4 = "unavailable";
                    }
                    k(i, 0, l(str4), false);
                    if (httpsURLConnectionI != null) {
                        httpsURLConnectionI.disconnect();
                        r6 = r5;
                        if (this.i != httpsURLConnectionI) {
                            return;
                        }
                        this.i = r6;
                        return;
                    }
                    return;
                }
                try {
                    try {
                        if (str9.startsWith("/local/mods/")) {
                            F(i, str9.split("/")[3], new JSONObject(str3), z);
                            return;
                        }
                        if (str9.equals("/local/mods/install")) {
                            s(i, new JSONObject(str3));
                            return;
                        }
                        try {
                            if (str9.equals("/local/mods/prune")) {
                                new C0032d0(this.f53a.getFilesDir()).s();
                                k(i, 200, new JSONObject().put("schema", 1).put("ok", true), false);
                                return;
                            }
                            try {
                                if (str9.equals("/local/mods")) {
                                    k(i, 200, new JSONObject().put("schema", 1).put("ok", true).put("mods", new C0032d0(this.f53a.getFilesDir()).p()), false);
                                    return;
                                }
                                if (str9.matches("/local/mods/[a-f0-9]{64}(/remove)?")) {
                                    c0032d0 = new C0032d0(this.f53a.getFilesDir());
                                    str8 = str9.split("/")[3];
                                    jSONObjectPut = new JSONObject().put("schema", 1).put("ok", true);
                                    if (str9.endsWith("/remove")) {
                                        c0032d0.v(str8);
                                    } else {
                                        jSONObjectPut.put("mod", c0032d0.j(str8));
                                    }
                                    k(i, 200, jSONObjectPut, false);
                                    return;
                                }
                                if (str9.matches("/forum/threads/[1-9][0-9]{0,9}/favorite")) {
                                    j2 = Long.parseLong(str9.split("/")[3]);
                                    jSONObject = new JSONObject(str3);
                                    if (jSONObject.opt("favorite") instanceof Boolean) {
                                        throw new IOException("favorite");
                                    }
                                    treeSetO = o();
                                    z2 = jSONObject.getBoolean("favorite");
                                    if (!z2 && treeSetO.size() >= 512 && !treeSetO.contains(Long.valueOf(j2))) {
                                        k(i, 422, l("favorites_limit"), false);
                                        return;
                                    }
                                    if (z2) {
                                        treeSetO.add(Long.valueOf(j2));
                                    } else {
                                        treeSetO.remove(Long.valueOf(j2));
                                    }
                                    if (this.c.edit().putString("favorites", t(treeSetO)).commit()) {
                                        throw new IOException("storage");
                                    }
                                    k(i, 200, new JSONObject().put("schema", 1).put("ok", true).put("thread_id", j2).put("favorite", z2), false);
                                    return;
                                }
                                if (str9.startsWith("/forum/threads?") && str9.contains("favorites=1")) {
                                    strT = t(o());
                                    if (strT.isEmpty()) {
                                        k(i, 200, new JSONObject().put("schema", 1).put("ok", true).put("threads", new JSONArray()).put("page", Integer.parseInt(str9.substring(str9.lastIndexOf(61) + 1))).put("has_more", false), false);
                                        return;
                                    }
                                    str9 = str9.replace("favorites=1", "favorites=0") + "&ids=" + strT;
                                }
                                str5 = str9;
                                if (str5.equals("/local/image")) {
                                    p(i, new JSONObject(str3));
                                    return;
                                }
                                if (str5.equals("/local/install")) {
                                    r(i, new JSONObject(str3));
                                    return;
                                }
                                if (str5.equals("/local/remove")) {
                                    file7 = new File(this.f53a.getFilesDir(), "community-pack.json");
                                    if (file7.exists() && !file7.delete()) {
                                        throw new IOException("storage");
                                    }
                                    fileArrListFiles = new File(this.f53a.getFilesDir(), "community-packs").listFiles();
                                    if (fileArrListFiles != null) {
                                        while (i2 < r3) {
                                            if (file10.getName().matches("[a-f0-9]{64}\\.zip")) {
                                                file10.delete();
                                            }
                                        }
                                    }
                                    k(i, 200, new JSONObject().put("schema", 1).put("ok", true), false);
                                    return;
                                }
                                if (!str5.equals("/me") && (string.isEmpty() || this.b.getLong("expires_at", 0L) <= System.currentTimeMillis() / 1000)) {
                                    this.b.edit().clear().commit();
                                    k(i, 401, l("session_expired"), false);
                                    return;
                                }
                                httpsURLConnectionI = i(new URL("https://latecraft.ru/megacraft/api/v1" + str5));
                                try {
                                    try {
                                        this.i = httpsURLConnectionI;
                                        httpsURLConnectionI.setRequestMethod(str);
                                        httpsURLConnectionI.setRequestProperty("Accept", "application/json");
                                        if (!zStartsWith) {
                                            if (E(str5)) {
                                                j = 0;
                                                c3 = 0;
                                                str6 = "expires_at";
                                                file5 = file8;
                                                AbstractC0043j.c(httpsURLConnectionI, str, str5, str3, string, this.h);
                                                file5 = file5;
                                            } else {
                                                str6 = "expires_at";
                                                file5 = file8;
                                                c3 = 0;
                                                j = 0;
                                            }
                                            if (!zStartsWith) {
                                                file6 = file9;
                                            } else {
                                                file6 = file9;
                                            }
                                            if (str.equals("POST")) {
                                                byte[] bytes3 = str3.getBytes(StandardCharsets.UTF_8);
                                                httpsURLConnectionI.setDoOutput(true);
                                                httpsURLConnectionI.setRequestProperty("Content-Type", "application/json; charset=utf-8");
                                                httpsURLConnectionI.setFixedLengthStreamingMode(bytes3.length);
                                                outputStream = httpsURLConnectionI.getOutputStream();
                                                outputStream.write(bytes3);
                                                outputStream.close();
                                            }
                                            responseCode = httpsURLConnectionI.getResponseCode();
                                            r16 = 304;
                                            if (responseCode == 304) {
                                                if (file5.isFile()) {
                                                    r16 = file5;
                                                    JSONObject jSONObjectU3 = u(H(r16, c3 == true ? 1 : 0));
                                                    r16.setLastModified(System.currentTimeMillis());
                                                    k(i, 200, jSONObjectU3, false);
                                                    httpsURLConnectionI.disconnect();
                                                    if (this.i == httpsURLConnectionI) {
                                                        this.i = null;
                                                        return;
                                                    }
                                                    return;
                                                }
                                            }
                                            File file13 = file5;
                                            httpsURLConnectionI = null;
                                            if (responseCode < 500) {
                                                throw new IOException("server");
                                            }
                                            contentType = httpsURLConnectionI.getContentType();
                                            if (contentType != null) {
                                            }
                                            throw new IOException("response");
                                        }
                                        try {
                                            try {
                                                if (!string.isEmpty()) {
                                                    httpsURLConnectionI.setRequestProperty("Authorization", "Bearer " + string);
                                                }
                                                if (E(str5)) {
                                                    try {
                                                        j = 0;
                                                        c3 = 0;
                                                        str6 = "expires_at";
                                                        file5 = file8;
                                                        try {
                                                            AbstractC0043j.c(httpsURLConnectionI, str, str5, str3, string, this.h);
                                                            file5 = file5;
                                                        } catch (Exception e) {
                                                            e = e;
                                                            r14 = file5;
                                                            obj = null;
                                                            r15 = r14;
                                                            exc = e;
                                                            r5 = obj;
                                                            r13 = r15;
                                                            if (zStartsWith) {
                                                                try {
                                                                    if (r13.isFile()) {
                                                                        try {
                                                                            k(i, 200, u(H(r13, 524288)), true);
                                                                            if (httpsURLConnectionI != null) {
                                                                                httpsURLConnectionI.disconnect();
                                                                                if (this.i == httpsURLConnectionI) {
                                                                                    this.i = r5;
                                                                                    return;
                                                                                }
                                                                                return;
                                                                            }
                                                                            return;
                                                                        } catch (Exception unused) {
                                                                        }
                                                                    }
                                                                } catch (Throwable th3) {
                                                                    th2 = th3;
                                                                    th = th2;
                                                                    r4 = r5;
                                                                    if (httpsURLConnectionI != null) {
                                                                        throw th;
                                                                    }
                                                                    httpsURLConnectionI.disconnect();
                                                                    if (this.i == httpsURLConnectionI) {
                                                                        throw th;
                                                                    }
                                                                    this.i = r4;
                                                                    throw th;
                                                                }
                                                            }
                                                            if (exc instanceof SocketTimeoutException) {
                                                                str4 = "timeout";
                                                            } else {
                                                                str4 = "unavailable";
                                                            }
                                                            k(i, 0, l(str4), false);
                                                            if (httpsURLConnectionI != null) {
                                                                httpsURLConnectionI.disconnect();
                                                                r6 = r5;
                                                                if (this.i != httpsURLConnectionI) {
                                                                    return;
                                                                }
                                                                this.i = r6;
                                                                return;
                                                            }
                                                            return;
                                                        }
                                                    } catch (Exception e2) {
                                                        e = e2;
                                                        file5 = file8;
                                                    }
                                                } else {
                                                    str6 = "expires_at";
                                                    file5 = file8;
                                                    c3 = 0;
                                                    j = 0;
                                                }
                                                if (!zStartsWith && file9.isFile() && file5.isFile()) {
                                                    file6 = file9;
                                                    httpsURLConnectionI.setRequestProperty("If-None-Match", new String(H(file6, 128), StandardCharsets.UTF_8));
                                                } else {
                                                    file6 = file9;
                                                }
                                                try {
                                                    if (str.equals("POST")) {
                                                        try {
                                                            byte[] bytes4 = str3.getBytes(StandardCharsets.UTF_8);
                                                            httpsURLConnectionI.setDoOutput(true);
                                                            httpsURLConnectionI.setRequestProperty("Content-Type", "application/json; charset=utf-8");
                                                            httpsURLConnectionI.setFixedLengthStreamingMode(bytes4.length);
                                                            outputStream = httpsURLConnectionI.getOutputStream();
                                                            try {
                                                                outputStream.write(bytes4);
                                                                outputStream.close();
                                                            } catch (Throwable th4) {
                                                                if (outputStream == null) {
                                                                    throw th4;
                                                                }
                                                                try {
                                                                    outputStream.close();
                                                                    throw th4;
                                                                } catch (Throwable th5) {
                                                                    th4.addSuppressed(th5);
                                                                    throw th4;
                                                                }
                                                            }
                                                        } catch (Exception e3) {
                                                            e = e3;
                                                            r14 = file5;
                                                            obj = null;
                                                            r15 = r14;
                                                            exc = e;
                                                            r5 = obj;
                                                            r13 = r15;
                                                            if (zStartsWith) {
                                                                if (r13.isFile()) {
                                                                    k(i, 200, u(H(r13, 524288)), true);
                                                                    if (httpsURLConnectionI != null) {
                                                                        httpsURLConnectionI.disconnect();
                                                                        if (this.i == httpsURLConnectionI) {
                                                                            this.i = r5;
                                                                            return;
                                                                        }
                                                                        return;
                                                                    }
                                                                    return;
                                                                }
                                                            }
                                                            if (exc instanceof SocketTimeoutException) {
                                                                str4 = "timeout";
                                                            } else {
                                                                str4 = "unavailable";
                                                            }
                                                            k(i, 0, l(str4), false);
                                                            if (httpsURLConnectionI != null) {
                                                                httpsURLConnectionI.disconnect();
                                                                r6 = r5;
                                                                if (this.i != httpsURLConnectionI) {
                                                                    return;
                                                                }
                                                                this.i = r6;
                                                                return;
                                                            }
                                                            return;
                                                        }
                                                    }
                                                    responseCode = httpsURLConnectionI.getResponseCode();
                                                    r16 = 304;
                                                    try {
                                                        if (responseCode == 304 && zStartsWith) {
                                                            try {
                                                                if (file5.isFile()) {
                                                                    r16 = file5;
                                                                    try {
                                                                        JSONObject jSONObjectU4 = u(H(r16, c3 == true ? 1 : 0));
                                                                        r16.setLastModified(System.currentTimeMillis());
                                                                        k(i, 200, jSONObjectU4, false);
                                                                        httpsURLConnectionI.disconnect();
                                                                        if (this.i == httpsURLConnectionI) {
                                                                            this.i = null;
                                                                            return;
                                                                        }
                                                                        return;
                                                                    } catch (Exception e4) {
                                                                        e = e4;
                                                                        r14 = r16;
                                                                        obj = null;
                                                                        r15 = r14;
                                                                        exc = e;
                                                                        r5 = obj;
                                                                        r13 = r15;
                                                                        if (zStartsWith) {
                                                                            if (r13.isFile()) {
                                                                                k(i, 200, u(H(r13, 524288)), true);
                                                                                if (httpsURLConnectionI != null) {
                                                                                    httpsURLConnectionI.disconnect();
                                                                                    if (this.i == httpsURLConnectionI) {
                                                                                        this.i = r5;
                                                                                        return;
                                                                                    }
                                                                                    return;
                                                                                }
                                                                                return;
                                                                            }
                                                                        }
                                                                        if (exc instanceof SocketTimeoutException) {
                                                                            str4 = "timeout";
                                                                        } else {
                                                                            str4 = "unavailable";
                                                                        }
                                                                        k(i, 0, l(str4), false);
                                                                        if (httpsURLConnectionI != null) {
                                                                            httpsURLConnectionI.disconnect();
                                                                            r6 = r5;
                                                                            if (this.i != httpsURLConnectionI) {
                                                                                return;
                                                                            }
                                                                            this.i = r6;
                                                                            return;
                                                                        }
                                                                        return;
                                                                    }
                                                                }
                                                            } catch (Exception e5) {
                                                                e = e5;
                                                                r16 = file5;
                                                            }
                                                        }
                                                        File file14 = file5;
                                                        httpsURLConnectionI = null;
                                                        try {
                                                            if (responseCode < 500) {
                                                                throw new IOException("server");
                                                            }
                                                            try {
                                                                contentType = httpsURLConnectionI.getContentType();
                                                                if (contentType != null || !contentType.toLowerCase(Locale.ROOT).startsWith("application/json")) {
                                                                    throw new IOException("response");
                                                                }
                                                                InputStream errorStream = responseCode >= 400 ? httpsURLConnectionI.getErrorStream() : httpsURLConnectionI.getInputStream();
                                                                try {
                                                                    byte[] bArrG = G(errorStream, c3 == true ? 1 : 0);
                                                                    if (errorStream != null) {
                                                                        errorStream.close();
                                                                    }
                                                                    JSONObject jSONObjectU5 = u(bArrG);
                                                                    if (E(str5) && !z && responseCode == 403) {
                                                                        try {
                                                                            if (jSONObjectU5.optJSONObject("error") != null && jSONObjectU5.getJSONObject("error").optString("code").equals("client_clock") && jSONObjectU5.optLong("server_time") > j) {
                                                                                try {
                                                                                    this.h = (jSONObjectU5.getLong("server_time") * 1000) - System.currentTimeMillis();
                                                                                    httpsURLConnectionI.disconnect();
                                                                                    if (this.i == httpsURLConnectionI) {
                                                                                        httpURLConnection = null;
                                                                                        try {
                                                                                            this.i = null;
                                                                                        } catch (Exception e6) {
                                                                                            e = e6;
                                                                                            httpsURLConnectionI = httpsURLConnectionI;
                                                                                            obj = null;
                                                                                            r15 = file14;
                                                                                            exc = e;
                                                                                            r5 = obj;
                                                                                            r13 = r15;
                                                                                            if (zStartsWith) {
                                                                                                if (r13.isFile()) {
                                                                                                    k(i, 200, u(H(r13, 524288)), true);
                                                                                                    if (httpsURLConnectionI != null) {
                                                                                                        httpsURLConnectionI.disconnect();
                                                                                                        if (this.i == httpsURLConnectionI) {
                                                                                                            this.i = r5;
                                                                                                            return;
                                                                                                        }
                                                                                                        return;
                                                                                                    }
                                                                                                    return;
                                                                                                }
                                                                                            }
                                                                                            if (exc instanceof SocketTimeoutException) {
                                                                                                str4 = "timeout";
                                                                                            } else {
                                                                                                str4 = "unavailable";
                                                                                            }
                                                                                            k(i, 0, l(str4), false);
                                                                                            if (httpsURLConnectionI != null) {
                                                                                                httpsURLConnectionI.disconnect();
                                                                                                r6 = r5;
                                                                                                if (this.i != httpsURLConnectionI) {
                                                                                                    return;
                                                                                                }
                                                                                                this.i = r6;
                                                                                                return;
                                                                                            }
                                                                                            return;
                                                                                        } catch (Throwable th6) {
                                                                                            th2 = th6;
                                                                                            httpsURLConnectionI = httpsURLConnectionI;
                                                                                            r5 = 0;
                                                                                            th = th2;
                                                                                            r4 = r5;
                                                                                            if (httpsURLConnectionI != null) {
                                                                                                throw th;
                                                                                            }
                                                                                            httpsURLConnectionI.disconnect();
                                                                                            if (this.i == httpsURLConnectionI) {
                                                                                                throw th;
                                                                                            }
                                                                                            this.i = r4;
                                                                                            throw th;
                                                                                        }
                                                                                    } else {
                                                                                        httpURLConnection = null;
                                                                                    }
                                                                                    httpsURLConnectionI = httpsURLConnectionI;
                                                                                    try {
                                                                                        n(i, str, str5, str3, true);
                                                                                        httpsURLConnectionI.disconnect();
                                                                                        if (this.i == httpsURLConnectionI) {
                                                                                            this.i = httpURLConnection;
                                                                                            return;
                                                                                        }
                                                                                        return;
                                                                                    } catch (Exception e7) {
                                                                                        e = e7;
                                                                                        exc = e;
                                                                                        r8 = httpURLConnection;
                                                                                        file4 = file14;
                                                                                        httpsURLConnectionI = httpsURLConnectionI;
                                                                                        r5 = r8;
                                                                                        r13 = file4;
                                                                                        if (zStartsWith) {
                                                                                            if (r13.isFile()) {
                                                                                                k(i, 200, u(H(r13, 524288)), true);
                                                                                                if (httpsURLConnectionI != null) {
                                                                                                    httpsURLConnectionI.disconnect();
                                                                                                    if (this.i == httpsURLConnectionI) {
                                                                                                        this.i = r5;
                                                                                                        return;
                                                                                                    }
                                                                                                    return;
                                                                                                }
                                                                                                return;
                                                                                            }
                                                                                        }
                                                                                        if (exc instanceof SocketTimeoutException) {
                                                                                            str4 = "timeout";
                                                                                        } else {
                                                                                            str4 = "unavailable";
                                                                                        }
                                                                                        k(i, 0, l(str4), false);
                                                                                        if (httpsURLConnectionI != null) {
                                                                                            httpsURLConnectionI.disconnect();
                                                                                            r6 = r5;
                                                                                            if (this.i != httpsURLConnectionI) {
                                                                                                return;
                                                                                            }
                                                                                            this.i = r6;
                                                                                            return;
                                                                                        }
                                                                                        return;
                                                                                    } catch (Throwable th7) {
                                                                                        th = th7;
                                                                                        th = th;
                                                                                        r7 = httpURLConnection;
                                                                                        httpsURLConnectionI = httpsURLConnectionI;
                                                                                        r4 = r7;
                                                                                        if (httpsURLConnectionI != null) {
                                                                                            throw th;
                                                                                        }
                                                                                        httpsURLConnectionI.disconnect();
                                                                                        if (this.i == httpsURLConnectionI) {
                                                                                            throw th;
                                                                                        }
                                                                                        this.i = r4;
                                                                                        throw th;
                                                                                    }
                                                                                } catch (Exception e8) {
                                                                                    e = e8;
                                                                                    httpsURLConnectionI = httpsURLConnectionI;
                                                                                    httpURLConnection = null;
                                                                                } catch (Throwable th8) {
                                                                                    th = th8;
                                                                                    httpsURLConnectionI = httpsURLConnectionI;
                                                                                    httpURLConnection = null;
                                                                                }
                                                                            }
                                                                        } catch (Exception e9) {
                                                                            e = e9;
                                                                            httpsURLConnectionI = httpsURLConnectionI;
                                                                            c2 = 0;
                                                                            file3 = file14;
                                                                            exc = e;
                                                                            r8 = c2;
                                                                            file4 = file3;
                                                                        }
                                                                    }
                                                                    r6 = 0;
                                                                    if (responseCode < 200 || responseCode >= 300 || !jSONObjectU5.optBoolean("ok")) {
                                                                        str5 = str5;
                                                                    } else {
                                                                        if (str5.equals("/auth/login") || str5.equals("/auth/register")) {
                                                                            String strOptString = jSONObjectU5.optString("token");
                                                                            String str10 = str6;
                                                                            long jOptLong = jSONObjectU5.optLong(str10);
                                                                            if (!strOptString.matches("[a-f0-9]{64}") || jOptLong <= System.currentTimeMillis() / 1000 || jSONObjectU5.optJSONObject("user") == null) {
                                                                                throw new IOException("response");
                                                                            }
                                                                            if (this.g) {
                                                                                httpsURLConnectionI.disconnect();
                                                                                if (this.i == httpsURLConnectionI) {
                                                                                    this.i = null;
                                                                                    return;
                                                                                }
                                                                                return;
                                                                            }
                                                                            if (!this.b.edit().putString("token", strOptString).putLong(str10, jOptLong).commit()) {
                                                                                throw new IOException("storage");
                                                                            }
                                                                            jSONObjectU5.remove("token");
                                                                        }
                                                                        if (zStartsWith && !this.g) {
                                                                            L(file14, bArrG);
                                                                            String headerField = httpsURLConnectionI.getHeaderField("ETag");
                                                                            if (headerField == null || headerField.length() > 128) {
                                                                                file6.delete();
                                                                            } else {
                                                                                L(file6, headerField.getBytes(StandardCharsets.UTF_8));
                                                                            }
                                                                        }
                                                                    }
                                                                    if (responseCode == 401) {
                                                                        str7 = str5;
                                                                        if (str7.equals("/me") || str7.startsWith("/forum/") || str7.startsWith("/news/") || str7.startsWith("/mods/")) {
                                                                            this.b.edit().clear().commit();
                                                                        }
                                                                    } else {
                                                                        str7 = str5;
                                                                    }
                                                                    if (str7.startsWith("/forum/")) {
                                                                        j(jSONObjectU5);
                                                                    }
                                                                    k(i, responseCode, jSONObjectU5, false);
                                                                    httpsURLConnectionI.disconnect();
                                                                    if (this.i != httpsURLConnectionI) {
                                                                        return;
                                                                    }
                                                                    this.i = r6;
                                                                    return;
                                                                } catch (Throwable th9) {
                                                                    httpsURLConnectionI = httpsURLConnectionI;
                                                                    c3 = 0;
                                                                    c3 = 0;
                                                                    c3 = 0;
                                                                    c3 = 0;
                                                                    if (errorStream == null) {
                                                                        throw th9;
                                                                    }
                                                                    try {
                                                                        errorStream.close();
                                                                        throw th9;
                                                                    } catch (Throwable th10) {
                                                                        th9.addSuppressed(th10);
                                                                        throw th9;
                                                                    }
                                                                }
                                                            } catch (Exception e10) {
                                                                e = e10;
                                                                file2 = file14;
                                                                c2 = 0;
                                                                file3 = file2;
                                                            }
                                                            exc = e;
                                                            r8 = c2;
                                                            file4 = file3;
                                                            httpsURLConnectionI = httpsURLConnectionI;
                                                            r5 = r8;
                                                            r13 = file4;
                                                        } catch (Exception e11) {
                                                            e = e11;
                                                            c2 = c3;
                                                            file3 = file14;
                                                        } catch (Throwable th11) {
                                                            th = th11;
                                                            c = c3;
                                                            th = th;
                                                            r7 = c;
                                                            httpsURLConnectionI = httpsURLConnectionI;
                                                            r4 = r7;
                                                            if (httpsURLConnectionI != null) {
                                                                throw th;
                                                            }
                                                            httpsURLConnectionI.disconnect();
                                                            if (this.i == httpsURLConnectionI) {
                                                                throw th;
                                                            }
                                                            this.i = r4;
                                                            throw th;
                                                        }
                                                    } catch (Exception e12) {
                                                        e = e12;
                                                    }
                                                } catch (Exception e13) {
                                                    e = e13;
                                                    file2 = file5;
                                                }
                                            } catch (Exception e14) {
                                                e = e14;
                                                r14 = file8;
                                                obj = null;
                                                r15 = r14;
                                                exc = e;
                                                r5 = obj;
                                                r13 = r15;
                                                if (zStartsWith) {
                                                    if (r13.isFile()) {
                                                        k(i, 200, u(H(r13, 524288)), true);
                                                        if (httpsURLConnectionI != null) {
                                                            httpsURLConnectionI.disconnect();
                                                            if (this.i == httpsURLConnectionI) {
                                                                this.i = r5;
                                                                return;
                                                            }
                                                            return;
                                                        }
                                                        return;
                                                    }
                                                }
                                                if (exc instanceof SocketTimeoutException) {
                                                    str4 = "timeout";
                                                } else {
                                                    str4 = "unavailable";
                                                }
                                                k(i, 0, l(str4), false);
                                                if (httpsURLConnectionI != null) {
                                                    httpsURLConnectionI.disconnect();
                                                    r6 = r5;
                                                    if (this.i != httpsURLConnectionI) {
                                                        return;
                                                    }
                                                    this.i = r6;
                                                    return;
                                                }
                                                return;
                                            }
                                        } catch (Throwable th12) {
                                            th2 = th12;
                                            httpsURLConnectionI = httpsURLConnectionI;
                                            r5 = 0;
                                            th = th2;
                                            r4 = r5;
                                            if (httpsURLConnectionI != null) {
                                                throw th;
                                            }
                                            httpsURLConnectionI.disconnect();
                                            if (this.i == httpsURLConnectionI) {
                                                throw th;
                                            }
                                            this.i = r4;
                                            throw th;
                                        }
                                    } catch (Throwable th13) {
                                        th = th13;
                                        httpsURLConnectionI = httpsURLConnectionI;
                                        c = 0;
                                    }
                                } catch (Exception e15) {
                                    e = e15;
                                    file2 = file8;
                                }
                            } catch (Exception e16) {
                                e = e16;
                                file8 = file8;
                                r5 = 0;
                                exc = e;
                                httpsURLConnectionI = null;
                                r13 = file8;
                            }
                            if (zStartsWith) {
                                if (r13.isFile() && System.currentTimeMillis() - r13.lastModified() < TimeUnit.DAYS.toMillis(7L)) {
                                    k(i, 200, u(H(r13, 524288)), true);
                                    if (httpsURLConnectionI != null) {
                                        httpsURLConnectionI.disconnect();
                                        if (this.i == httpsURLConnectionI) {
                                            this.i = r5;
                                            return;
                                        }
                                        return;
                                    }
                                    return;
                                }
                            }
                            if (exc instanceof SocketTimeoutException) {
                                str4 = "timeout";
                            } else {
                                str4 = "unavailable";
                            }
                            k(i, 0, l(str4), false);
                            if (httpsURLConnectionI != null) {
                                httpsURLConnectionI.disconnect();
                                r6 = r5;
                                if (this.i != httpsURLConnectionI) {
                                    return;
                                }
                                this.i = r6;
                                return;
                            }
                            return;
                        } catch (Exception e17) {
                            exc = e17;
                            file = file8;
                            r5 = 0;
                            httpsURLConnectionI = null;
                            r13 = file;
                        }
                    } catch (Exception e18) {
                        exc = e18;
                        file = file8;
                        r5 = 0;
                        httpsURLConnectionI = null;
                        r13 = file;
                        if (zStartsWith) {
                            if (r13.isFile()) {
                                k(i, 200, u(H(r13, 524288)), true);
                                if (httpsURLConnectionI != null) {
                                    httpsURLConnectionI.disconnect();
                                    if (this.i == httpsURLConnectionI) {
                                        this.i = r5;
                                        return;
                                    }
                                    return;
                                }
                                return;
                            }
                        }
                        if (exc instanceof SocketTimeoutException) {
                            str4 = "timeout";
                        } else {
                            str4 = "unavailable";
                        }
                        k(i, 0, l(str4), false);
                        if (httpsURLConnectionI != null) {
                            httpsURLConnectionI.disconnect();
                            r6 = r5;
                            if (this.i != httpsURLConnectionI) {
                                return;
                            }
                            this.i = r6;
                            return;
                        }
                        return;
                    }
                } catch (Throwable th14) {
                    th = th14;
                    r4 = 0;
                    httpsURLConnectionI = null;
                }
            } catch (Throwable th15) {
                r4 = 0;
                th = th15;
                httpsURLConnectionI = null;
            }
        } catch (Exception e19) {
            e = e19;
        }
        if (httpsURLConnectionI != null) {
            throw th;
        }
        httpsURLConnectionI.disconnect();
        if (this.i == httpsURLConnectionI) {
            throw th;
        }
        this.i = r4;
        throw th;
    }

    private TreeSet o() {
        TreeSet treeSet = new TreeSet();
        for (String str : this.c.getString("favorites", "").split(",")) {
            if (str.matches("[1-9][0-9]{0,9}") && treeSet.size() < 512) {
                treeSet.add(Long.valueOf(Long.parseLong(str)));
            }
        }
        return treeSet;
    }

    private void p(int i, JSONObject jSONObject) throws IOException {
        boolean zEquals;
        String strOptString = jSONObject.optString("sha256");
        String strOptString2 = jSONObject.optString("url");
        if (!strOptString.matches("[a-f0-9]{64}") || strOptString2.length() > 2048) {
            throw new IOException("image");
        }
        File file = new File(this.f53a.getFilesDir(), "community-media");
        if (!file.isDirectory() && !file.mkdirs()) {
            throw new IOException("storage");
        }
        File file2 = new File(file, strOptString + ".img");
        if (file2.isFile()) {
            try {
                zEquals = strOptString.equals(K(H(file2, 4194304)));
            } catch (IOException unused) {
                zEquals = false;
            }
        } else {
            zEquals = false;
        }
        if (!zEquals) {
            HttpsURLConnection httpsURLConnectionI = i(new URL(new URL("https://latecraft.ru/megacraft/api/v1/"), strOptString2));
            try {
                this.i = httpsURLConnectionI;
                if (httpsURLConnectionI.getResponseCode() != 200) {
                    throw new IOException("image");
                }
                String contentType = httpsURLConnectionI.getContentType();
                if (contentType == null || (!contentType.startsWith("image/jpeg") && !contentType.startsWith("image/png"))) {
                    throw new IOException("image");
                }
                InputStream inputStream = httpsURLConnectionI.getInputStream();
                try {
                    byte[] bArrG = G(inputStream, 4194304);
                    if (inputStream != null) {
                        inputStream.close();
                    }
                    if (!strOptString.equals(K(bArrG)) || this.g) {
                        throw new IOException("checksum");
                    }
                    L(file2, bArrG);
                    httpsURLConnectionI.disconnect();
                    this.i = null;
                } catch (Throwable th) {
                    if (inputStream == null) {
                        throw th;
                    }
                    try {
                        inputStream.close();
                        throw th;
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                        throw th;
                    }
                }
            } catch (Throwable th3) {
                httpsURLConnectionI.disconnect();
                this.i = null;
                throw th3;
            }
        }
        file2.setLastModified(System.currentTimeMillis());
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles != null) {
            Arrays.sort(fileArrListFiles, new Comparator() { // from class: com.lituty.megacraftpe.f
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    return C0041i.v((File) obj, (File) obj2);
                }
            });
            long length = 0;
            for (File file3 : fileArrListFiles) {
                if (file3.getName().matches("[a-f0-9]{64}\\.img")) {
                    length += file3.length();
                }
            }
            for (File file4 : fileArrListFiles) {
                if (length > 16777216 && !file4.equals(file2) && file4.getName().matches("[a-f0-9]{64}\\.img")) {
                    long length2 = file4.length();
                    if (file4.delete()) {
                        length -= length2;
                    }
                }
            }
        }
        k(i, 200, new JSONObject().put("schema", 1).put("ok", true).put("sha256", strOptString), false);
    }

    private void r(int i, JSONObject jSONObject) throws Throwable {
        HttpsURLConnection httpsURLConnection;
        String str = "id";
        String strOptString = jSONObject.optString("id");
        String strOptString2 = jSONObject.optString("sha256");
        String strOptString3 = jSONObject.optString("version");
        long jOptLong = jSONObject.optLong("size_bytes");
        if (!strOptString.matches("[a-zA-Z0-9_-]{1,64}") || !strOptString2.matches("[a-f0-9]{64}") || !jSONObject.optString("kind").equals("resource_pack") || jOptLong <= 0 || jOptLong > 33554432 || strOptString3.length() > 64) {
            throw new IOException("package");
        }
        File file = new File(this.f53a.getFilesDir(), "community-packs");
        if (!file.isDirectory() && !file.mkdirs()) {
            throw new IOException("storage");
        }
        File file2 = new File(file, strOptString2 + ".zip");
        File file3 = new File(file, strOptString2 + ".tmp");
        HttpsURLConnection httpsURLConnectionI = i(new URL(new URL("https://latecraft.ru/megacraft/api/v1/"), jSONObject.getString("url")));
        try {
            this.i = httpsURLConnectionI;
            try {
                if (httpsURLConnectionI.getResponseCode() != 200) {
                    throw new IOException("download");
                }
                MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
                InputStream inputStream = httpsURLConnectionI.getInputStream();
                try {
                    FileOutputStream fileOutputStream = new FileOutputStream(file3);
                    httpsURLConnection = httpsURLConnectionI;
                    try {
                        try {
                            byte[] bArr = new byte[16384];
                            long j = 0;
                            while (true) {
                                int i2 = inputStream.read(bArr);
                                String str2 = strOptString3;
                                if (i2 == -1) {
                                    String str3 = str;
                                    String str4 = strOptString;
                                    fileOutputStream.getFD().sync();
                                    fileOutputStream.close();
                                    inputStream.close();
                                    StringBuilder sb = new StringBuilder();
                                    byte[] bArrDigest = messageDigest.digest();
                                    int i3 = 0;
                                    for (int length = bArrDigest.length; i3 < length; length = length) {
                                        sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(bArrDigest[i3] & 255)));
                                        i3++;
                                        bArrDigest = bArrDigest;
                                    }
                                    if (j != jOptLong || !sb.toString().equals(strOptString2)) {
                                        throw new IOException("checksum");
                                    }
                                    ZipFile zipFile = new ZipFile(file3);
                                    try {
                                        if (!zipFile.entries().hasMoreElements() || zipFile.size() > 4096) {
                                            throw new IOException("package");
                                        }
                                        zipFile.close();
                                        if (!file3.renameTo(file2)) {
                                            throw new IOException("storage");
                                        }
                                        k(i, 200, new JSONObject().put("schema", 1).put("ok", true).put("manifest", new JSONObject().put("schema", 1).put(str3, str4).put("sha256", strOptString2).put("version", str2)), false);
                                        httpsURLConnection.disconnect();
                                        this.i = null;
                                        file3.delete();
                                        return;
                                    } catch (Throwable th) {
                                        try {
                                            zipFile.close();
                                            throw th;
                                        } catch (Throwable th2) {
                                            th.addSuppressed(th2);
                                            throw th;
                                        }
                                    }
                                    th = th;
                                    httpsURLConnection.disconnect();
                                    this.i = null;
                                    file3.delete();
                                    throw th;
                                }
                                String str5 = str;
                                String str6 = strOptString;
                                j += (long) i2;
                                if (this.g || j > jOptLong || j > 33554432) {
                                    break;
                                }
                                messageDigest.update(bArr, 0, i2);
                                fileOutputStream.write(bArr, 0, i2);
                                str = str5;
                                strOptString3 = str2;
                                strOptString = str6;
                            }
                            throw new IOException("limit");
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
                        th = th5;
                        Throwable th6 = th;
                        if (inputStream == null) {
                            throw th6;
                        }
                        try {
                            inputStream.close();
                            throw th6;
                        } catch (Throwable th7) {
                            th6.addSuppressed(th7);
                            throw th6;
                        }
                    }
                } catch (Throwable th8) {
                    th = th8;
                    httpsURLConnection = httpsURLConnectionI;
                }
            } catch (Throwable th9) {
                th = th9;
            }
        } catch (Throwable th10) {
            th = th10;
            httpsURLConnection = httpsURLConnectionI;
        }
    }

    private void s(int i, JSONObject jSONObject) throws IOException {
        String strOptString = jSONObject.optString("id", jSONObject.optString("sha256"));
        if (!strOptString.matches("[a-f0-9]{64}")) {
            throw new IOException("mod");
        }
        final JSONObject jSONObjectI = I(strOptString, false);
        String strOptString2 = jSONObjectI.optString("sha256");
        long jOptLong = jSONObjectI.optLong("size_bytes");
        if (!strOptString2.matches("[a-f0-9]{64}") || jOptLong < 22 || jOptLong > 67108864) {
            throw new IOException("mod");
        }
        if (!jSONObjectI.optString("url").equals("/megacraft/api/v1/modfiles/" + strOptString2 + ".zip")) {
            throw new IOException("origin");
        }
        final File fileCreateTempFile = File.createTempFile("community-mod-", ".zip", this.f53a.getCacheDir());
        HttpsURLConnection httpsURLConnectionI = i(new URL("https://latecraft.ru/megacraft/api/v1/modfiles/" + strOptString2 + ".zip"));
        this.i = httpsURLConnectionI;
        try {
            httpsURLConnectionI.setReadTimeout(120000);
            if (httpsURLConnectionI.getResponseCode() != 200) {
                throw new IOException("download");
            }
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
            InputStream inputStream = httpsURLConnectionI.getInputStream();
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(fileCreateTempFile);
                try {
                    byte[] bArr = new byte[32768];
                    long j = 0;
                    while (true) {
                        int i2 = inputStream.read(bArr);
                        final String str = strOptString2;
                        if (i2 == -1) {
                            fileOutputStream.getFD().sync();
                            fileOutputStream.close();
                            inputStream.close();
                            StringBuilder sb = new StringBuilder();
                            byte[] bArrDigest = messageDigest.digest();
                            int length = bArrDigest.length;
                            int i3 = 0;
                            while (i3 < length) {
                                sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(bArrDigest[i3] & 255)));
                                i3++;
                                bArrDigest = bArrDigest;
                            }
                            if (j != jOptLong || !sb.toString().equals(str)) {
                                throw new IOException("checksum");
                            }
                            k(i, 200, new JSONObject().put("schema", 1).put("ok", true).put("mod", (JSONObject) this.e.submit(new Callable() { // from class: com.lituty.megacraftpe.g
                                @Override // java.util.concurrent.Callable
                                public final Object call() {
                                    return this.f50a.x(fileCreateTempFile, jSONObjectI, str);
                                }
                            }).get()), false);
                            httpsURLConnectionI.disconnect();
                            if (this.i == httpsURLConnectionI) {
                                this.i = null;
                            }
                            fileCreateTempFile.delete();
                            return;
                        }
                        j += (long) i2;
                        if (this.g || j > jOptLong) {
                            throw new IOException("limit");
                        }
                        messageDigest.update(bArr, 0, i2);
                        fileOutputStream.write(bArr, 0, i2);
                        strOptString2 = str;
                    }
                } catch (Throwable th) {
                    try {
                        fileOutputStream.close();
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
        } catch (Throwable th5) {
            httpsURLConnectionI.disconnect();
            if (this.i == httpsURLConnectionI) {
                this.i = null;
            }
            fileCreateTempFile.delete();
            throw th5;
        }
    }

    private static String t(Set set) {
        StringBuilder sb = new StringBuilder();
        Iterator it = set.iterator();
        while (it.hasNext()) {
            long jLongValue = ((Long) it.next()).longValue();
            if (sb.length() > 0) {
                sb.append(',');
            }
            sb.append(jLongValue);
        }
        return sb.toString();
    }

    private static JSONObject u(byte[] bArr) throws IOException {
        JSONObject jSONObject = new JSONObject(new String(bArr, StandardCharsets.UTF_8));
        if (jSONObject.optInt("schema") == 1) {
            return jSONObject;
        }
        throw new IOException("schema");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ int v(File file, File file2) {
        return Long.compare(file.lastModified(), file2.lastModified());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void w(InterfaceC0039h interfaceC0039h, String str, int i) {
        try {
            InputStream inputStreamA = interfaceC0039h.a();
            try {
                if (inputStreamA == null) {
                    throw new IOException("empty");
                }
                k(i, 200, new JSONObject().put("schema", 1).put("ok", true).put("mod", new C0032d0(this.f53a.getFilesDir()).m(inputStreamA, str)), false);
                inputStreamA.close();
            } catch (Throwable th) {
                if (inputStreamA != null) {
                    try {
                        inputStreamA.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Exception unused) {
            k(i, 422, l("mod_import_failed"), false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ JSONObject x(File file, JSONObject jSONObject, String str) throws IOException {
        C0032d0 c0032d0 = new C0032d0(this.f53a.getFilesDir());
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            c0032d0.m(fileInputStream, jSONObject.optString("name", "Mod") + ".zip");
            JSONObject jSONObjectU = c0032d0.u(str, jSONObject);
            fileInputStream.close();
            return jSONObjectU;
        } catch (Throwable th) {
            try {
                fileInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Thread y(Runnable runnable) {
        Thread thread = new Thread(runnable, "MegaCraft-Community");
        thread.setDaemon(true);
        return thread;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Thread z(Runnable runnable) {
        Thread thread = new Thread(runnable, "MegaCraft-ModLibrary");
        thread.setDaemon(true);
        return thread;
    }

    String D() {
        String str = (String) this.f.poll();
        return str == null ? "" : str;
    }

    void J(final int i, final String str, final String str2, final String str3) {
        if (this.g) {
            return;
        }
        if (str2 == null || str == null || str3 == null || str3.length() > 8192) {
            k(i, 400, l("invalid_request"), false);
            return;
        }
        boolean z = true;
        boolean z2 = (str.equals("GET") && (str2.matches("/forum/threads/[1-9][0-9]{0,9}\\?sort=(date|popular|oldest)&page=[1-9][0-9]{0,3}") || str2.matches("/(news/[A-Za-z0-9_-]{1,64}|mods/[a-f0-9]{64})/comments\\?sort=(date|popular|oldest)&page=[1-9][0-9]{0,3}") || str2.matches("/mods\\?sort=(date|popular|oldest)&page=[1-9][0-9]{0,3}") || str2.matches("/mods/[a-f0-9]{64}"))) | ((str.equals("GET") && (str2.equals("/me") || str2.equals("/auth/captcha") || str2.matches("/feed\\?lang=(ru|en|es|tr|pl|fr)"))) || (str.equals("POST") && (str2.equals("/auth/login") || str2.equals("/auth/register") || str2.equals("/auth/logout") || str2.equals("/local/install") || str2.equals("/local/remove") || str2.equals("/local/image")))) | (str.equals("GET") && (str2.matches("/forum/threads\\?sort=(date|popular|oldest)&favorites=[01]&page=[0-9]{1,4}") || str2.matches("/forum/threads/[1-9][0-9]{0,9}\\?after=[0-9]{1,12}"))) | (str.equals("POST") && (str2.equals("/forum/threads") || str2.matches("/forum/threads/[1-9][0-9]{0,9}/(posts|favorite|like)") || str2.matches("/forum/posts/[1-9][0-9]{0,11}/like"))) | (str.equals("GET") && (str2.equals("/news/reactions") || str2.equals("/local/mods") || str2.matches("/local/mods/[a-f0-9]{64}"))) | (str.equals("POST") && (str2.matches("/news/[A-Za-z0-9_-]{1,64}/like") || str2.matches("/local/mods/[a-f0-9]{64}/remove")));
        if (!str.equals("POST") || (!str2.matches("/mods/[a-f0-9]{64}/like") && !str2.matches("/local/mods/[a-f0-9]{64}/publish") && !str2.equals("/local/mods/install") && !str2.equals("/local/mods/prune"))) {
            z = false;
        }
        if (!z2 && !z) {
            k(i, 400, l("invalid_request"), false);
            return;
        }
        try {
            (((!str2.startsWith("/local/mods") || str2.endsWith("/publish") || str2.equals("/local/mods/install")) && !str2.endsWith("/favorite")) ? this.d : this.e).execute(new Runnable() { // from class: com.lituty.megacraftpe.a
                @Override // java.lang.Runnable
                public final void run() throws Throwable {
                    this.f43a.B(i, str, str2, str3);
                }
            });
        } catch (RejectedExecutionException unused) {
            k(i, 429, l("busy"), false);
        }
    }

    @Override // java.lang.AutoCloseable
    public void close() {
        this.g = true;
        this.d.shutdownNow();
        this.e.shutdownNow();
        HttpURLConnection httpURLConnection = this.i;
        if (httpURLConnection != null) {
            httpURLConnection.disconnect();
        }
        this.f.clear();
    }

    void h(int i) {
        k(i, 200, l("cancelled"), false);
    }

    void q(final int i, final InterfaceC0039h interfaceC0039h, final String str) {
        if (this.g) {
            return;
        }
        try {
            this.e.execute(new Runnable() { // from class: com.lituty.megacraftpe.b
                @Override // java.lang.Runnable
                public final void run() {
                    this.f45a.w(interfaceC0039h, str, i);
                }
            });
        } catch (RejectedExecutionException unused) {
            k(i, 429, l("busy"), false);
        }
    }
}
