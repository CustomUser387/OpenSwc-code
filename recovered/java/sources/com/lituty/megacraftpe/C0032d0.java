package com.lituty.megacraftpe;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Enumeration;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Locale;
import java.util.zip.CRC32;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.lituty.megacraftpe.d0, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class C0032d0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final File f47a;

    C0032d0(File file) {
        this.f47a = new File(file, "community-mods");
    }

    private void b(String str, JSONObject jSONObject) throws JSONException, IOException {
        if (jSONObject.optBoolean("runtime_available")) {
            String strOptString = jSONObject.optString("runtime_id");
            if (strOptString.isEmpty()) {
                return;
            }
            JSONObject jSONObjectC = c();
            jSONObjectC.put(strOptString, str);
            e(new File(this.f47a, "active.json"), jSONObjectC.toString().getBytes(StandardCharsets.UTF_8));
        }
    }

    private JSONObject c() throws IOException {
        File file = new File(this.f47a, "active.json");
        if (!file.isFile()) {
            return new JSONObject();
        }
        try {
            return n(file);
        } catch (Exception e) {
            throw new IOException("active_index", e);
        }
    }

    private static void e(File file, byte[] bArr) throws IOException {
        File parentFile = file.getParentFile();
        if (!parentFile.isDirectory() && !parentFile.mkdirs()) {
            throw new IOException("storage");
        }
        File fileCreateTempFile = File.createTempFile("mod-", ".part", parentFile);
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(fileCreateTempFile);
            try {
                fileOutputStream.write(bArr);
                fileOutputStream.getFD().sync();
                fileOutputStream.close();
                if (!fileCreateTempFile.renameTo(file)) {
                    throw new IOException("storage");
                }
                fileCreateTempFile.delete();
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Throwable th3) {
            fileCreateTempFile.delete();
            throw th3;
        }
    }

    private static boolean f(String str) {
        int i = 0;
        boolean z = false;
        boolean z2 = false;
        for (int i2 = 0; i2 < str.length(); i2++) {
            char cCharAt = str.charAt(i2);
            if (z) {
                if (z2) {
                    z2 = false;
                } else if (cCharAt == '\\') {
                    z2 = true;
                } else if (cCharAt == '\"') {
                    z = false;
                }
            } else if (cCharAt == '\"') {
                z = true;
            } else if (cCharAt == '[' || cCharAt == '{') {
                i++;
                if (i > 24) {
                    return false;
                }
            } else if ((cCharAt == ']' || cCharAt == '}') && (i = i - 1) < 0) {
                return false;
            }
        }
        return i == 0 && !z;
    }

    private static void g(ZipFile zipFile, ZipEntry zipEntry, File file) throws IOException {
        File parentFile = file.getParentFile();
        if (!parentFile.isDirectory() && !parentFile.mkdirs()) {
            throw new IOException("storage");
        }
        File fileCreateTempFile = File.createTempFile("asset-", ".part", parentFile);
        try {
            InputStream inputStream = zipFile.getInputStream(zipEntry);
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(fileCreateTempFile);
                try {
                    byte[] bArr = new byte[16384];
                    long j = 0;
                    while (true) {
                        int i = inputStream.read(bArr);
                        if (i == -1) {
                            if (j != zipEntry.getSize()) {
                                throw new IOException("resource_size");
                            }
                            fileOutputStream.close();
                            inputStream.close();
                            if (!fileCreateTempFile.renameTo(file)) {
                                throw new IOException("storage");
                            }
                            fileCreateTempFile.delete();
                            return;
                        }
                        if (Thread.currentThread().isInterrupted()) {
                            throw new InterruptedIOException();
                        }
                        j += (long) i;
                        if (j > 33554432) {
                            throw new IOException("resource_size");
                        }
                        fileOutputStream.write(bArr, 0, i);
                    }
                } catch (Throwable th) {
                    try {
                        fileOutputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable th4) {
                        th3.addSuppressed(th4);
                    }
                }
                throw th3;
            }
        } catch (Throwable th5) {
            fileCreateTempFile.delete();
            throw th5;
        }
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0067  */
    private JSONObject h(String str, JSONObject jSONObject) throws JSONException, IOException {
        String string;
        JSONObject jSONObject2 = new JSONObject(jSONObject.toString());
        boolean zA = D0.a(str, jSONObject.optString("runtime_id"));
        String strOptString = jSONObject2.optString("author");
        File fileK = k(str, ".publisher.json");
        String str2 = "MegaCraft";
        if (fileK.isFile()) {
            JSONObject jSONObjectN = n(fileK);
            if (str.equals(jSONObjectN.optString("sha256")) && jSONObjectN.optString("publisher").matches("[A-Za-z0-9_]{3,24}")) {
                string = jSONObjectN.getString("publisher");
                zA |= jSONObjectN.optBoolean("official") && jSONObjectN.optString("author").equals("MegaCraft");
                strOptString = zA ? "MegaCraft" : string;
            } else {
                string = "";
            }
        } else {
            string = "";
        }
        if (!zA) {
            str2 = (string.isEmpty() && D0.b(strOptString)) ? "" : strOptString;
        }
        return jSONObject2.put("author", str2).put("publisher", string).put("official", zA);
    }

    private static void i(File file) throws IOException {
        if (file.exists()) {
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles != null) {
                for (File file2 : fileArrListFiles) {
                    i(file2);
                }
            }
            if (!file.delete()) {
                throw new IOException("storage");
            }
        }
    }

    private File k(String str, String str2) throws IOException {
        if (str == null || !str.matches("[a-f0-9]{64}")) {
            throw new IOException("id");
        }
        return new File(this.f47a, str + str2);
    }

    private static String l(byte[] bArr) {
        StringBuilder sb = new StringBuilder();
        for (byte b : bArr) {
            sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & 255)));
        }
        return sb.toString();
    }

    private static JSONObject n(File file) throws IOException {
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            JSONObject jSONObject = new JSONObject(new String(t(fileInputStream, 524288), StandardCharsets.UTF_8));
            fileInputStream.close();
            return jSONObject;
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
    public static /* synthetic */ int o(JSONObject jSONObject, JSONObject jSONObject2) {
        return Long.compare(jSONObject2.optLong("imported_at"), jSONObject.optLong("imported_at"));
    }

    private static boolean q(byte[] bArr) {
        int i;
        if (bArr.length < 33 || bArr[0] != -119 || bArr[1] != 80 || bArr[2] != 78 || bArr[3] != 71 || bArr[4] != 13 || bArr[5] != 10 || bArr[6] != 26 || bArr[7] != 10 || bArr[12] != 73 || bArr[13] != 72 || bArr[14] != 68 || bArr[15] != 82) {
            return false;
        }
        int i2 = 16;
        long j = 0;
        while (true) {
            if (i2 >= 20) {
                break;
            }
            j = (j << 8) | ((long) (bArr[i2] & 255));
            i2++;
        }
        long j2 = 0;
        for (i = 20; i < 24; i++) {
            j2 = (j2 << 8) | ((long) (bArr[i] & 255));
        }
        return j > 0 && j <= 512 && j2 > 0 && j2 <= 512;
    }

    /* JADX WARN: Code duplicated, block: B:115:0x0205 A[Catch: all -> 0x010b, TRY_ENTER, TRY_LEAVE, TryCatch #4 {all -> 0x010b, blocks: (B:12:0x005c, B:15:0x006a, B:26:0x00aa, B:28:0x00b0, B:31:0x00bf, B:35:0x00cc, B:50:0x0107, B:64:0x0124, B:62:0x011d, B:18:0x0092, B:21:0x009c, B:70:0x0147, B:71:0x014c, B:73:0x0164, B:75:0x016c, B:77:0x0174, B:79:0x017c, B:83:0x0187, B:85:0x018d, B:99:0x01c9, B:115:0x0205, B:126:0x021d, B:127:0x0225, B:128:0x022f, B:130:0x0235, B:132:0x024b, B:135:0x0259, B:137:0x0269, B:140:0x02a4, B:143:0x02ae, B:146:0x02b4, B:148:0x02bc, B:150:0x02c7, B:152:0x02d4, B:154:0x02f4, B:155:0x02fb, B:156:0x02fc, B:157:0x0303, B:158:0x0304, B:160:0x0326, B:162:0x032c, B:164:0x0334, B:173:0x0360, B:181:0x0371, B:180:0x036e, B:182:0x0372, B:184:0x0378, B:185:0x0380, B:187:0x03d9, B:189:0x03e3, B:191:0x03fa, B:193:0x0404, B:192:0x03ff, B:188:0x03de, B:123:0x0214, B:122:0x0211, B:90:0x01ae, B:92:0x01b4, B:176:0x0368, B:118:0x020b, B:166:0x033a, B:168:0x0344, B:101:0x01cf, B:103:0x01d6, B:105:0x01df, B:108:0x01ee), top: B:216:0x005c, inners: #5, #7, #10, #11 }] */
    private JSONObject r(String str, JSONObject jSONObject) throws Throwable {
        String str2;
        String str3;
        String str4;
        JSONObject jSONObject2;
        String str5;
        String str6;
        int i;
        int length;
        int i2;
        String str7 = "memory_mb";
        String str8 = "version";
        String str9 = "lua";
        String str10 = "dependencies";
        File file = new File(new File(this.f47a, "runtime"), str);
        if (!file.isDirectory() && !file.mkdirs()) {
            throw new IOException("storage");
        }
        ZipFile zipFile = new ZipFile(k(str, ".zip"));
        try {
            Enumeration<? extends ZipEntry> enumerationEntries = zipFile.entries();
            String strL = "";
            JSONObject jSONObject3 = null;
            String strSubstring = "";
            int i3 = Integer.MAX_VALUE;
            while (true) {
                try {
                    str9 = str9;
                    str7 = str7;
                    if (!enumerationEntries.hasMoreElements()) {
                        String str11 = str8;
                        String str12 = str10;
                        if (jSONObject3 == null) {
                            jSONObject3 = new JSONObject();
                        }
                        JSONObject jSONObject4 = jSONObject3;
                        String strOptString = jSONObject4.optString("id");
                        String strOptString2 = jSONObject4.optString("api");
                        String strOptString3 = jSONObject4.optString("entry", "main.lua");
                        boolean z = strOptString.matches("[a-z0-9_.-]{1,96}") && (strOptString2.equals("megacraft.mod/0.3") || strOptString2.equals("megacraft.mod/0.2") || strOptString2.equals("megacraft.mod/0.1") || strOptString2.equals("megacraft.mod/0.1-draft"));
                        ZipEntry entry = w(strOptString3) ? zipFile.getEntry(strSubstring + strOptString3) : null;
                        if (!z) {
                            str2 = "Нужны ID мода и поддерживаемая версия MegaCraft API";
                        } else if (entry == null || entry.isDirectory() || entry.getSize() > 262144) {
                            str2 = "Не найден main.lua или файл слишком большой";
                            z = false;
                        } else {
                            str2 = "";
                        }
                        if (z) {
                            InputStream inputStream = zipFile.getInputStream(entry);
                            boolean z2 = z;
                            try {
                                byte[] bArrT = t(inputStream, 262144);
                                if (bArrT.length != 0) {
                                    str3 = "manifest.json";
                                    if (bArrT[0] != 27 && new String(bArrT, StandardCharsets.UTF_8).indexOf(0) < 0) {
                                        e(new File(file, "main.lua"), bArrT);
                                        str4 = str2;
                                        z = z2;
                                    }
                                    if (inputStream != null) {
                                        inputStream.close();
                                    }
                                } else {
                                    str3 = "manifest.json";
                                }
                                str4 = "Ожидается текстовый Lua-скрипт";
                                z = false;
                                if (inputStream != null) {
                                    inputStream.close();
                                }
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
                        } else {
                            str3 = "manifest.json";
                            str4 = str2;
                        }
                        if (!z) {
                            new File(file, "main.lua").delete();
                        }
                        Enumeration<? extends ZipEntry> enumerationEntries2 = zipFile.entries();
                        String str13 = "name";
                        String str14 = "api";
                        long size = 0;
                        while (enumerationEntries2.hasMoreElements()) {
                            Enumeration<? extends ZipEntry> enumeration = enumerationEntries2;
                            ZipEntry zipEntryNextElement = enumerationEntries2.nextElement();
                            String str15 = str14;
                            String name = zipEntryNextElement.getName();
                            if (zipEntryNextElement.isDirectory() || !name.startsWith(strSubstring)) {
                                jSONObject2 = jSONObject4;
                                str5 = strOptString2;
                                str6 = str13;
                            } else {
                                jSONObject2 = jSONObject4;
                                String strSubstring2 = name.substring(strSubstring.length());
                                if (!w(strSubstring2)) {
                                    throw new IOException("resource_path");
                                }
                                String lowerCase = strSubstring2.toLowerCase(Locale.ROOT);
                                String[] strArr = {".png", ".tga", ".json", ".lua", ".txt", ".glsl", ".vs", ".fs", ".vertex", ".fragment", ".wav", ".ogg", ".mp3", ".bin", ".md", ".vert", ".frag", ".lang", ".properties"};
                                str5 = strOptString2;
                                str6 = str13;
                                boolean z3 = false;
                                for (int i4 = 0; i4 < 19; i4++) {
                                    if (lowerCase.endsWith(strArr[i4])) {
                                        z3 = true;
                                    }
                                }
                                if (z3) {
                                    if (zipEntryNextElement.getSize() < 0 || zipEntryNextElement.getSize() > 33554432 || size + zipEntryNextElement.getSize() > 134217728) {
                                        throw new IOException("resource_size");
                                    }
                                    g(zipFile, zipEntryNextElement, new File(new File(file, "assets"), strSubstring2));
                                    size += zipEntryNextElement.getSize();
                                }
                            }
                            str14 = str15;
                            enumerationEntries2 = enumeration;
                            jSONObject4 = jSONObject2;
                            strOptString2 = str5;
                            str13 = str6;
                        }
                        JSONObject jSONObject5 = jSONObject4;
                        String str16 = strOptString2;
                        String str17 = str13;
                        String str18 = str14;
                        jSONObject.put("staged_bytes", size);
                        ZipEntry entry2 = zipFile.getEntry(strSubstring + "mod.png");
                        if (entry2 != null && !entry2.isDirectory() && entry2.getSize() <= 262144) {
                            InputStream inputStream2 = zipFile.getInputStream(entry2);
                            try {
                                byte[] bArrT2 = t(inputStream2, 262144);
                                if (q(bArrT2)) {
                                    strL = l(MessageDigest.getInstance("SHA-256").digest(bArrT2));
                                    e(new File(file, "mod.png"), bArrT2);
                                }
                                if (inputStream2 != null) {
                                    inputStream2.close();
                                }
                            } catch (Throwable th3) {
                                if (inputStream2 == null) {
                                    throw th3;
                                }
                                try {
                                    inputStream2.close();
                                    throw th3;
                                } catch (Throwable th4) {
                                    th3.addSuppressed(th4);
                                    throw th3;
                                }
                            }
                        }
                        String str19 = strL;
                        if (str19.isEmpty()) {
                            new File(file, "mod.png").delete();
                        }
                        jSONObject.put("runtime_version", 3).put("runtime_available", z).put("runtime_id", strOptString).put("runtime_error", str4).put("icon_hash", str19);
                        JSONObject jSONObjectPut = new JSONObject().put("id", strOptString).put(str17, jSONObject.optString(str17)).put(str18, str16).put("supported", z).put("error", str4).put(str11, jSONObject.optString(str11)).put(str12, jSONObject5.optJSONArray(str12) != null ? jSONObject5.optJSONArray(str12) : new JSONArray()).put(str7, jSONObject5.optInt(str7, 0)).put(str9, jSONObject5.optJSONObject(str9) != null ? jSONObject5.optJSONObject(str9) : new JSONObject()).put("server_entry", jSONObject5.optString("server_entry", "server.lua"));
                        File file2 = new File(file, str3);
                        String string = jSONObjectPut.toString();
                        Charset charset = StandardCharsets.UTF_8;
                        e(file2, string.getBytes(charset));
                        e(k(str, ".json"), jSONObject.toString().getBytes(charset));
                        zipFile.close();
                        return jSONObject;
                    }
                    ZipEntry zipEntryNextElement2 = enumerationEntries.nextElement();
                    String name2 = zipEntryNextElement2.getName();
                    enumerationEntries = enumerationEntries;
                    String strSubstring3 = name2.substring(name2.lastIndexOf(47) + 1);
                    str10 = str10;
                    str8 = str8;
                    if (strSubstring3.equals("megacraft.mod.json")) {
                        i = 0;
                    } else if (strSubstring3.equals("mod.json")) {
                        i = 1;
                    } else {
                        i = strSubstring3.equals("manifest.json") ? 2 : 99;
                    }
                    if (i == 99 || zipEntryNextElement2.isDirectory() || zipEntryNextElement2.getSize() > 131072 || (length = (name2.split("/").length * 4) + i) >= i3) {
                        i3 = i3;
                    } else {
                        try {
                            InputStream inputStream3 = zipFile.getInputStream(zipEntryNextElement2);
                            try {
                                i2 = i3;
                                try {
                                    String str20 = new String(t(inputStream3, 131072), StandardCharsets.UTF_8);
                                    if (f(str20)) {
                                        JSONObject jSONObject6 = new JSONObject(str20);
                                        try {
                                            strSubstring = name2.substring(0, name2.length() - strSubstring3.length());
                                            jSONObject3 = jSONObject6;
                                            i3 = length;
                                        } catch (Throwable th5) {
                                            th = th5;
                                            jSONObject3 = jSONObject6;
                                            Throwable th6 = th;
                                            if (inputStream3 != null) {
                                                try {
                                                    inputStream3.close();
                                                } catch (Throwable th7) {
                                                    try {
                                                        th6.addSuppressed(th7);
                                                    } catch (IOException | JSONException unused) {
                                                        i3 = i2;
                                                    }
                                                }
                                            }
                                            throw th6;
                                        }
                                    } else {
                                        i3 = i2;
                                    }
                                    if (inputStream3 != null) {
                                        try {
                                            inputStream3.close();
                                        } catch (IOException | JSONException unused2) {
                                        }
                                    }
                                } catch (Throwable th8) {
                                    th = th8;
                                }
                            } catch (Throwable th9) {
                                th = th9;
                                i2 = i3;
                            }
                        } catch (IOException | JSONException unused3) {
                        }
                    }
                } catch (Throwable th10) {
                    th = th10;
                    Throwable th11 = th;
                    try {
                        zipFile.close();
                        throw th11;
                    } catch (Throwable th12) {
                        th11.addSuppressed(th12);
                        throw th11;
                    }
                }
            }
        } catch (Throwable th13) {
            th = th13;
        }
    }

    private static byte[] t(InputStream inputStream, int i) throws IOException {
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

    private static boolean w(String str) {
        return (str.isEmpty() || str.length() > 256 || str.startsWith("/") || str.contains("\\") || str.matches("^[A-Za-z]:.*") || Arrays.asList(str.split("/", -1)).contains("..") || str.indexOf(0) >= 0) ? false : true;
    }

    private static String x(Object obj, int i) {
        String strReplaceAll = ((obj == null || obj == JSONObject.NULL) ? "" : obj.toString()).replaceAll("[\\x00-\\x08\\x0b\\x0c\\x0e-\\x1f\\x7f]", "");
        return strReplaceAll.length() > i ? strReplaceAll.substring(0, i) : strReplaceAll;
    }

    File d(String str) throws IOException {
        File fileK = k(str, ".zip");
        if (fileK.isFile()) {
            return fileK;
        }
        throw new IOException("missing_mod");
    }

    JSONObject j(String str) throws Throwable {
        if (!k(str, ".zip").isFile()) {
            throw new IOException("missing_mod");
        }
        JSONObject jSONObjectN = n(k(str, ".json"));
        if (jSONObjectN.optInt("runtime_version") != 3) {
            jSONObjectN = r(str, jSONObjectN);
        }
        return h(str, jSONObjectN);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r2v13, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r2v15 */
    /* JADX WARN: Type inference failed for: r2v18 */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v4 */
    /* JADX WARN: Type inference failed for: r2v6 */
    JSONObject m(InputStream inputStream, String str) throws Throwable {
        File file;
        File file2;
        Throwable th;
        JSONObject jSONObject;
        JSONObject jSONObjectOptJSONObject;
        Object objX;
        String str2;
        ?? r2 = "id";
        String str3 = "version";
        String str4 = "/";
        String str5 = "author";
        if (!this.f47a.isDirectory() && !this.f47a.mkdirs()) {
            throw new IOException("storage");
        }
        String str6 = ".part";
        File fileCreateTempFile = File.createTempFile("import-", ".part", this.f47a);
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
            FileOutputStream fileOutputStream = new FileOutputStream(fileCreateTempFile);
            try {
                try {
                    byte[] bArr = new byte[16384];
                    long j = 0;
                    while (true) {
                        int i = inputStream.read(bArr);
                        String str7 = str6;
                        if (i == -1) {
                            fileOutputStream.getFD().sync();
                            fileOutputStream.close();
                            String strL = l(messageDigest.digest());
                            File fileK = k(strL, ".zip");
                            File fileK2 = k(strL, ".json");
                            if (fileK.isFile() && fileK2.isFile()) {
                                try {
                                    JSONObject jSONObjectJ = j(strL);
                                    b(strL, jSONObjectJ);
                                    fileCreateTempFile.delete();
                                    return jSONObjectJ;
                                } catch (Exception unused) {
                                }
                            }
                            JSONArray jSONArrayP = p();
                            JSONArray jSONArray = new JSONArray();
                            HashSet hashSet = new HashSet();
                            ZipFile zipFile = new ZipFile(fileCreateTempFile);
                            try {
                                if (zipFile.size() <= 8192) {
                                    try {
                                        Enumeration<? extends ZipEntry> enumerationEntries = zipFile.entries();
                                        String str8 = "";
                                        String strX = "";
                                        JSONArray jSONArray2 = jSONArrayP;
                                        JSONObject jSONObject2 = null;
                                        int i2 = 0;
                                        int i3 = Integer.MAX_VALUE;
                                        long j2 = 0;
                                        while (true) {
                                            boolean z = true;
                                            if (!enumerationEntries.hasMoreElements()) {
                                                JSONObject jSONObject3 = jSONObject2;
                                                long j3 = j;
                                                String str9 = str3;
                                                String str10 = str5;
                                                String str11 = str8;
                                                JSONArray jSONArray3 = jSONArray;
                                                try {
                                                    zipFile.close();
                                                    if (i2 == 0) {
                                                        throw new IOException("empty_zip");
                                                    }
                                                    String strReplaceFirst = x(str, 96).replaceFirst("(?i)\\.zip$", str11);
                                                    if (strReplaceFirst.isEmpty()) {
                                                        strReplaceFirst = "Mod";
                                                    }
                                                    String str12 = "size_bytes";
                                                    JSONObject jSONObjectPut = new JSONObject().put("id", strL).put("name", strReplaceFirst).put(str9, str11).put(str10, str11).put("description", str11).put("size_bytes", j3).put("file_count", i2).put("imported_at", System.currentTimeMillis() / 1000).put("readme", strX).put("files", jSONArray3).put("files_truncated", i2 > jSONArray3.length());
                                                    if (jSONObject3 != null) {
                                                        jSONObject = jSONObject3;
                                                        JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("header");
                                                        if (jSONObjectOptJSONObject2 == null) {
                                                            jSONObjectOptJSONObject2 = jSONObject;
                                                        }
                                                        String strX2 = x(jSONObjectOptJSONObject2.opt("name"), 96);
                                                        if (strX2.isEmpty()) {
                                                            strX2 = x(jSONObjectOptJSONObject2.opt("title"), 96);
                                                        }
                                                        if (!strX2.isEmpty()) {
                                                            jSONObjectPut.put("name", strX2);
                                                        }
                                                        Object objOpt = jSONObjectOptJSONObject2.opt(str9);
                                                        if (objOpt instanceof JSONArray) {
                                                            JSONArray jSONArray4 = (JSONArray) objOpt;
                                                            StringBuilder sb = new StringBuilder();
                                                            for (int i4 = 0; i4 < Math.min(4, jSONArray4.length()); i4++) {
                                                                if (i4 > 0) {
                                                                    sb.append('.');
                                                                }
                                                                sb.append(jSONArray4.opt(i4));
                                                            }
                                                            objOpt = sb.toString();
                                                        }
                                                        jSONObjectPut.put(str9, x(objOpt, 64)).put("description", x(jSONObjectOptJSONObject2.opt("description"), 2048)).put(str10, x(jSONObjectOptJSONObject2.opt(str10), 128));
                                                        if (jSONObjectPut.optString(str10).isEmpty() && (jSONObjectOptJSONObject = jSONObject.optJSONObject("metadata")) != null) {
                                                            JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("authors");
                                                            if (jSONArrayOptJSONArray != null) {
                                                                StringBuilder sb2 = new StringBuilder();
                                                                for (int i5 = 0; i5 < Math.min(8, jSONArrayOptJSONArray.length()); i5++) {
                                                                    if (i5 > 0) {
                                                                        sb2.append(", ");
                                                                    }
                                                                    sb2.append(x(jSONArrayOptJSONArray.opt(i5), 96));
                                                                }
                                                                objX = x(sb2, 128);
                                                            } else {
                                                                objX = x(jSONObjectOptJSONObject.opt("authors"), 128);
                                                            }
                                                            jSONObjectPut.put(str10, objX);
                                                        }
                                                    } else {
                                                        jSONObject = jSONObject3;
                                                    }
                                                    String strOptString = jSONObject == null ? str11 : jSONObject.optString("id");
                                                    long jOptLong = j3;
                                                    long jOptLong2 = 0;
                                                    int i6 = 0;
                                                    int i7 = 0;
                                                    while (i6 < jSONArray2.length()) {
                                                        JSONArray jSONArray5 = jSONArray2;
                                                        JSONObject jSONObject4 = jSONArray5.getJSONObject(i6);
                                                        String str13 = str12;
                                                        jOptLong += jSONObject4.optLong(str13);
                                                        if (!strOptString.isEmpty() && strOptString.equals(jSONObject4.optString("runtime_id"))) {
                                                            i7++;
                                                            jOptLong2 += jSONObject4.optLong(str13);
                                                        }
                                                        i6++;
                                                        jSONArray2 = jSONArray5;
                                                        str12 = str13;
                                                    }
                                                    if (jSONArray2.length() - i7 >= 128 || jOptLong - jOptLong2 > 536870912) {
                                                        throw new IOException("library_limit");
                                                    }
                                                    r2 = fileCreateTempFile;
                                                    try {
                                                        if (!r2.renameTo(fileK)) {
                                                            throw new IOException("storage");
                                                        }
                                                        File fileCreateTempFile2 = File.createTempFile("metadata-", str7, this.f47a);
                                                        try {
                                                            FileOutputStream fileOutputStream2 = new FileOutputStream(fileCreateTempFile2);
                                                            try {
                                                                fileOutputStream2.write(jSONObjectPut.toString().getBytes(StandardCharsets.UTF_8));
                                                                fileOutputStream2.getFD().sync();
                                                                fileOutputStream2.close();
                                                                if (!fileCreateTempFile2.renameTo(fileK2)) {
                                                                    throw new IOException("storage");
                                                                }
                                                                fileCreateTempFile2.delete();
                                                                try {
                                                                    JSONObject jSONObjectR = r(strL, jSONObjectPut);
                                                                    if (i7 > 0 && !jSONObjectR.optBoolean("runtime_available")) {
                                                                        throw new IOException("invalid_replacement");
                                                                    }
                                                                    b(strL, jSONObjectR);
                                                                    JSONObject jSONObjectH = h(strL, jSONObjectR);
                                                                    r2.delete();
                                                                    return jSONObjectH;
                                                                } catch (Exception e) {
                                                                    v(strL);
                                                                    throw e;
                                                                }
                                                            } catch (Throwable th2) {
                                                                try {
                                                                    fileOutputStream2.close();
                                                                    throw th2;
                                                                } catch (Throwable th3) {
                                                                    th2.addSuppressed(th3);
                                                                    throw th2;
                                                                }
                                                            }
                                                        } catch (Throwable th4) {
                                                            fileCreateTempFile2.delete();
                                                            throw th4;
                                                        }
                                                    } catch (Throwable th5) {
                                                        th = th5;
                                                        file = r2;
                                                    }
                                                } catch (Throwable th6) {
                                                    th = th6;
                                                    file = fileCreateTempFile;
                                                }
                                                file.delete();
                                                throw th;
                                            }
                                            try {
                                                enumerationEntries = enumerationEntries;
                                                ZipEntry zipEntryNextElement = enumerationEntries.nextElement();
                                                JSONObject jSONObject5 = jSONObject2;
                                                String name = zipEntryNextElement.getName();
                                                if (!hashSet.add(name)) {
                                                    throw new IOException("duplicate_entry");
                                                }
                                                hashSet = hashSet;
                                                j = j;
                                                if (name.length() > 256 || name.startsWith(str4) || name.indexOf(92) >= 0 || name.matches("^[A-Za-z]:.*") || Arrays.asList(name.split(str4, -1)).contains("..") || name.indexOf(0) >= 0) {
                                                    throw new IOException("entry_path");
                                                }
                                                if (zipEntryNextElement.isDirectory()) {
                                                    jSONObject2 = jSONObject5;
                                                } else {
                                                    if (zipEntryNextElement.getSize() < 0 || zipEntryNextElement.getSize() > 33554432) {
                                                        throw new IOException("entry_size");
                                                    }
                                                    int i8 = i2 + 1;
                                                    if (jSONArray.length() < 160) {
                                                        jSONArray.put(name);
                                                    }
                                                    String lowerCase = name.substring(name.lastIndexOf(47) + 1).toLowerCase(Locale.ROOT);
                                                    int length = name.split(str4).length;
                                                    boolean z2 = lowerCase.equals("megacraft.mod.json") || lowerCase.equals("manifest.json") || lowerCase.equals("mod.json");
                                                    if (!lowerCase.equals("readme.md") && !lowerCase.equals("readme.txt")) {
                                                        z = false;
                                                    }
                                                    ByteArrayOutputStream byteArrayOutputStream = (z2 || z) ? new ByteArrayOutputStream() : null;
                                                    CRC32 crc32 = new CRC32();
                                                    ByteArrayOutputStream byteArrayOutputStream2 = byteArrayOutputStream;
                                                    InputStream inputStream2 = zipFile.getInputStream(zipEntryNextElement);
                                                    String str14 = str4;
                                                    try {
                                                        byte[] bArr2 = new byte[8192];
                                                        long j4 = 0;
                                                        ByteArrayOutputStream byteArrayOutputStream3 = byteArrayOutputStream2;
                                                        JSONArray jSONArray6 = jSONArray;
                                                        while (true) {
                                                            int i9 = inputStream2.read(bArr2);
                                                            String str15 = str5;
                                                            if (i9 == -1) {
                                                                String str16 = str3;
                                                                String str17 = str8;
                                                                inputStream2.close();
                                                                if (j4 != zipEntryNextElement.getSize() || crc32.getValue() != zipEntryNextElement.getCrc()) {
                                                                    throw new IOException("zip_crc");
                                                                }
                                                                if (byteArrayOutputStream3 != null) {
                                                                    String str18 = new String(byteArrayOutputStream3.toByteArray(), StandardCharsets.UTF_8);
                                                                    if (z2 && length < i3 && f(str18)) {
                                                                        try {
                                                                            i3 = length;
                                                                            jSONObject5 = new JSONObject(str18);
                                                                        } catch (JSONException unused2) {
                                                                        }
                                                                    } else if (z && strX.isEmpty()) {
                                                                        strX = x(str18, 8192);
                                                                    }
                                                                }
                                                                str8 = str17;
                                                                str3 = str16;
                                                                jSONObject2 = jSONObject5;
                                                                jSONArray = jSONArray6;
                                                                str4 = str14;
                                                                i2 = i8;
                                                                str5 = str15;
                                                                break;
                                                            }
                                                            if (Thread.currentThread().isInterrupted()) {
                                                                throw new InterruptedIOException();
                                                            }
                                                            str8 = str8;
                                                            long j5 = i9;
                                                            j4 += j5;
                                                            j2 += j5;
                                                            if (j4 > 33554432 || j2 > 134217728) {
                                                                throw new IOException("unpacked_limit");
                                                            }
                                                            crc32.update(bArr2, 0, i9);
                                                            if (byteArrayOutputStream3 != null) {
                                                                str2 = str3;
                                                                if (byteArrayOutputStream3.size() + i9 <= 131072) {
                                                                    byteArrayOutputStream3.write(bArr2, 0, i9);
                                                                    str3 = str2;
                                                                }
                                                                str5 = str15;
                                                            } else {
                                                                str2 = str3;
                                                            }
                                                            str3 = str2;
                                                            byteArrayOutputStream3 = null;
                                                            str5 = str15;
                                                        }
                                                    } catch (Throwable th7) {
                                                        if (inputStream2 == null) {
                                                            throw th7;
                                                        }
                                                        try {
                                                            inputStream2.close();
                                                            throw th7;
                                                        } catch (Throwable th8) {
                                                            th7.addSuppressed(th8);
                                                            throw th7;
                                                        }
                                                    }
                                                }
                                            } catch (Throwable th9) {
                                                th = th9;
                                                r2 = fileCreateTempFile;
                                            }
                                        }
                                    } catch (Throwable th10) {
                                        th = th10;
                                        file2 = fileCreateTempFile;
                                        th = th;
                                        r2 = file2;
                                    }
                                } else {
                                    file2 = fileCreateTempFile;
                                    try {
                                        throw new IOException("entries_limit");
                                    } catch (Throwable th11) {
                                        th = th11;
                                    }
                                }
                            } catch (Throwable th12) {
                                th = th12;
                                file2 = fileCreateTempFile;
                            }
                            th = th;
                            r2 = file2;
                            try {
                                zipFile.close();
                                throw th;
                            } catch (Throwable th13) {
                                th.addSuppressed(th13);
                                throw th;
                            }
                        }
                        if (Thread.currentThread().isInterrupted()) {
                            throw new InterruptedIOException();
                        }
                        FileOutputStream fileOutputStream3 = fileOutputStream;
                        j += (long) i;
                        if (j > 67108864) {
                            throw new IOException("zip_limit");
                        }
                        try {
                            messageDigest.update(bArr, 0, i);
                            fileOutputStream = fileOutputStream3;
                            fileOutputStream.write(bArr, 0, i);
                            str6 = str7;
                        } catch (Throwable th14) {
                            th = th14;
                            fileOutputStream = fileOutputStream3;
                            r2 = fileCreateTempFile;
                            Throwable th15 = th;
                            try {
                                fileOutputStream.close();
                                throw th15;
                            } catch (Throwable th16) {
                                th15.addSuppressed(th16);
                                throw th15;
                            }
                        }
                    }
                } catch (Throwable th17) {
                    th = th17;
                    file = r2;
                }
            } catch (Throwable th18) {
                th = th18;
            }
        } catch (Throwable th19) {
            th = th19;
            file = fileCreateTempFile;
        }
    }

    JSONArray p() throws Throwable {
        try {
            JSONObject jSONObjectC = c();
            ArrayList arrayList = new ArrayList();
            File[] fileArrListFiles = this.f47a.listFiles();
            if (fileArrListFiles != null) {
                for (File file : fileArrListFiles) {
                    if (file.getName().matches("[a-f0-9]{64}\\.json") && arrayList.size() < 128) {
                        try {
                            String strSubstring = file.getName().substring(0, 64);
                            JSONObject jSONObjectJ = j(strSubstring);
                            String strOptString = jSONObjectJ.optString("runtime_id");
                            if ((strOptString.isEmpty() || !jSONObjectC.has(strOptString) || strSubstring.equals(jSONObjectC.optString(strOptString))) && k(strSubstring, ".zip").isFile()) {
                                JSONObject jSONObject = new JSONObject(jSONObjectJ.toString());
                                jSONObject.put("id", strSubstring);
                                jSONObject.remove("files");
                                jSONObject.remove("readme");
                                jSONObject.put("description", x(jSONObject.opt("description"), 240));
                                arrayList.add(jSONObject);
                            }
                        } catch (Exception unused) {
                        }
                    }
                }
            }
            Collections.sort(arrayList, new Comparator() { // from class: com.lituty.megacraftpe.c0
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    return C0032d0.o((JSONObject) obj, (JSONObject) obj2);
                }
            });
            JSONArray jSONArray = new JSONArray();
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                jSONArray.put((JSONObject) it.next());
            }
            return jSONArray;
        } catch (IOException unused2) {
            return new JSONArray();
        }
    }

    void s() throws IOException {
        JSONObject jSONObjectC = c();
        File[] fileArrListFiles = this.f47a.listFiles();
        if (fileArrListFiles == null) {
            return;
        }
        for (File file : fileArrListFiles) {
            if (file.getName().matches("[a-f0-9]{64}\\.json")) {
                String strSubstring = file.getName().substring(0, 64);
                String strOptString = n(file).optString("runtime_id");
                if (!strOptString.isEmpty() && jSONObjectC.has(strOptString) && !strSubstring.equals(jSONObjectC.optString(strOptString))) {
                    v(strSubstring);
                }
            }
        }
        ArrayList arrayList = new ArrayList();
        Iterator<String> itKeys = jSONObjectC.keys();
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            if ("-".equals(jSONObjectC.optString(next))) {
                arrayList.add(next);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            jSONObjectC.remove((String) it.next());
        }
        if (arrayList.isEmpty()) {
            return;
        }
        e(new File(this.f47a, "active.json"), jSONObjectC.toString().getBytes(StandardCharsets.UTF_8));
    }

    JSONObject u(String str, JSONObject jSONObject) throws JSONException, IOException {
        if (!str.equals(jSONObject.optString("sha256"))) {
            throw new IOException("publisher_hash");
        }
        String strOptString = jSONObject.optString("publisher", jSONObject.optString("author"));
        if (!strOptString.matches("[A-Za-z0-9_]{3,24}")) {
            throw new IOException("publisher");
        }
        e(k(str, ".publisher.json"), new JSONObject().put("sha256", str).put("publisher", strOptString).put("author", jSONObject.optString("author")).put("official", jSONObject.optBoolean("official")).toString().getBytes(StandardCharsets.UTF_8));
        return j(str);
    }

    void v(String str) throws IOException {
        try {
            JSONObject jSONObjectC = c();
            ArrayList arrayList = new ArrayList();
            Iterator<String> itKeys = jSONObjectC.keys();
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                if (str.equals(jSONObjectC.optString(next))) {
                    arrayList.add(next);
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                jSONObjectC.put((String) it.next(), "-");
            }
            if (!arrayList.isEmpty()) {
                e(new File(this.f47a, "active.json"), jSONObjectC.toString().getBytes(StandardCharsets.UTF_8));
            }
            File fileK = k(str, ".publisher.json");
            if (fileK.isFile() && !fileK.delete()) {
                throw new IOException("storage");
            }
            i(new File(new File(this.f47a, "runtime"), str));
            File fileK2 = k(str, ".zip");
            File fileK3 = k(str, ".json");
            if (fileK2.exists() && !fileK2.delete()) {
                throw new IOException("storage");
            }
            if (fileK3.exists() && !fileK3.delete()) {
                throw new IOException("storage");
            }
        } catch (IOException e) {
            throw e;
        } catch (Exception e2) {
            throw new IOException("active_index", e2);
        }
    }
}
