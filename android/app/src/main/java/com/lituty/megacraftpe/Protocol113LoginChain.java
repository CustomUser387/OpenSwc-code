package com.lituty.megacraftpe;

import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.spec.ECGenParameterSpec;
import java.util.Locale;
import java.util.Map;
import java.util.SortedMap;
import java.util.TreeMap;
import java.util.UUID;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
abstract class Protocol113LoginChain {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static KeyPair f25a;
    private static String b;
    private static String c;
    private static String d;
    private static String e;
    private static UUID f;
    private static long g;
    private static long h;

    static synchronized byte[] b(long j, UUID uuid, String str, String str2, String str3, byte[] bArr, Locale locale) throws GeneralSecurityException, IOException {
        String str4;
        ByteArrayOutputStream byteArrayOutputStream;
        try {
            long jCurrentTimeMillis = System.currentTimeMillis() / 1000;
            if (f25a == null) {
                KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance("EC");
                keyPairGenerator.initialize(new ECGenParameterSpec("secp384r1"));
                KeyPair keyPairGenerateKeyPair = keyPairGenerator.generateKeyPair();
                f25a = keyPairGenerateKeyPair;
                c = ProfileCodec.f(keyPairGenerateKeyPair.getPublic().getEncoded(), false);
                b = "{\"alg\":\"ES384\",\"x5u\":" + ProfileCodec.l(c) + "}\n";
            }
            if (d == null || !str.equals(e) || !uuid.equals(f) || jCurrentTimeMillis >= g || jCurrentTimeMillis < h - 60) {
                long j2 = 31536000 + jCurrentTimeMillis;
                TreeMap treeMap = new TreeMap();
                treeMap.put("exp", Long.toString(j2));
                treeMap.put("extraData", "{\"displayName\":" + ProfileCodec.l(str) + ",\"identity\":" + ProfileCodec.l(uuid.toString()) + "}");
                treeMap.put("identityPublicKey", ProfileCodec.l(c));
                treeMap.put("nbf", Long.toString(jCurrentTimeMillis - 1));
                d = ProfileCodec.n(b, c(treeMap), f25a);
                e = str;
                f = uuid;
                h = jCurrentTimeMillis;
                g = j2;
            }
            String language = locale.getLanguage().isEmpty() ? "en" : locale.getLanguage();
            StringBuilder sb = new StringBuilder();
            sb.append(language);
            if (locale.getCountry().isEmpty()) {
                str4 = "";
            } else {
                str4 = "_" + locale.getCountry();
            }
            sb.append(str4);
            String string = sb.toString();
            TreeMap treeMap2 = new TreeMap();
            treeMap2.put("ADRole", "2");
            treeMap2.put("ClientRandomId", Long.toString(j));
            treeMap2.put("CurrentInputMode", "2");
            treeMap2.put("DefaultInputMode", "2");
            treeMap2.put("DeviceModel", ProfileCodec.l(ProfileCodec.h()));
            treeMap2.put("DeviceOS", "1");
            treeMap2.put("GameVersion", ProfileCodec.l("1.1.5"));
            treeMap2.put("GuiScale", "0");
            treeMap2.put("LanguageCode", ProfileCodec.l(string));
            treeMap2.put("ServerAddress", ProfileCodec.l(str2));
            treeMap2.put("SkinData", ProfileCodec.l(ProfileCodec.f(bArr, false)));
            treeMap2.put("SkinId", ProfileCodec.l(str3));
            treeMap2.put("TenantId", ProfileCodec.l(""));
            treeMap2.put("UIProfile", "1");
            String str5 = "{\"chain\":[" + ProfileCodec.l(d) + "]}\n";
            Charset charset = StandardCharsets.UTF_8;
            byte[] bytes = str5.getBytes(charset);
            byte[] bytes2 = ProfileCodec.n(b, c(treeMap2), f25a).getBytes(charset);
            ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
            ProfileCodec.k(byteArrayOutputStream2, bytes.length);
            byteArrayOutputStream2.write(bytes);
            ProfileCodec.k(byteArrayOutputStream2, bytes2.length);
            byteArrayOutputStream2.write(bytes2);
            byteArrayOutputStream = new ByteArrayOutputStream();
            DataOutputStream dataOutputStream = new DataOutputStream(byteArrayOutputStream);
            dataOutputStream.writeByte(1);
            dataOutputStream.writeInt(113);
            dataOutputStream.writeByte(0);
            int size = byteArrayOutputStream2.size();
            do {
                int i = size & 127;
                size >>>= 7;
                dataOutputStream.writeByte(i | (size != 0 ? 128 : 0));
            } while (size != 0);
            dataOutputStream.write(byteArrayOutputStream2.toByteArray());
        } catch (Throwable th) {
            throw th;
        }
        return byteArrayOutputStream.toByteArray();
    }

    private static String c(SortedMap<String, String> sortedMap) {
        StringBuilder sb = new StringBuilder("{");
        boolean z = false;
        for (Map.Entry<String, String> entry : sortedMap.entrySet()) {
            if (z) {
                sb.append(',');
            }
            sb.append(ProfileCodec.l((String) entry.getKey()));
            sb.append(':');
            sb.append((String) entry.getValue());
            z = true;
        }
        sb.append("}\n");
        return sb.toString();
    }
}
