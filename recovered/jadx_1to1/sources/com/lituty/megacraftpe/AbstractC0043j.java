package com.lituty.megacraftpe;

import java.net.HttpURLConnection;
import java.nio.charset.StandardCharsets;
import java.security.InvalidKeyException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.util.Locale;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: renamed from: com.lituty.megacraftpe.j, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
abstract class AbstractC0043j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final SecureRandom f55a = new SecureRandom();

    static String a(String str) {
        return b(MessageDigest.getInstance("SHA-256").digest(str.getBytes(StandardCharsets.UTF_8)));
    }

    private static String b(byte[] bArr) {
        StringBuilder sb = new StringBuilder();
        for (byte b : bArr) {
            sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & 255)));
        }
        return sb.toString();
    }

    static void c(HttpURLConnection httpURLConnection, String str, String str2, String str3, String str4, long j) throws NoSuchAlgorithmException, InvalidKeyException {
        if (!str.equals("POST")) {
            str3 = "";
        }
        d(httpURLConnection, str, str2, a(str3), str4, j);
    }

    static void d(HttpURLConnection httpURLConnection, String str, String str2, String str3, String str4, long j) throws NoSuchAlgorithmException, InvalidKeyException {
        String string = Long.toString((System.currentTimeMillis() + j) / 1000);
        byte[] bArr = new byte[16];
        f55a.nextBytes(bArr);
        String strB = b(bArr);
        byte[] bArr2 = new byte[32];
        for (int i = 0; i < 32; i++) {
            int i2 = i * 2;
            bArr2[i] = (byte) Integer.parseInt("e0dfa13f48b87640f7cf20c29d6876195e21ab0c09aed1725d537fc2ff489e82".substring(i2, i2 + 2), 16);
        }
        StringBuilder sb = new StringBuilder();
        sb.append(str);
        sb.append("\n/megacraft/api/v1");
        sb.append(str2);
        sb.append("\n");
        sb.append(string);
        sb.append("\n");
        sb.append(strB);
        sb.append("\n");
        sb.append(str3);
        sb.append("\n");
        sb.append(a(str4.isEmpty() ? "" : "Bearer " + str4));
        String string2 = sb.toString();
        Mac mac = Mac.getInstance("HmacSHA256");
        mac.init(new SecretKeySpec(bArr2, "HmacSHA256"));
        httpURLConnection.setRequestProperty("X-MegaCraft-Time", string);
        httpURLConnection.setRequestProperty("X-MegaCraft-Nonce", strB);
        httpURLConnection.setRequestProperty("X-MegaCraft-Signature", b(mac.doFinal(string2.getBytes(StandardCharsets.UTF_8))));
    }
}
