package com.lituty.megacraftpe;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.InvalidAlgorithmParameterException;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.NoSuchAlgorithmException;
import java.security.Provider;
import java.security.Security;
import java.security.Signature;
import java.security.spec.ECGenParameterSpec;
import java.util.Locale;
import java.util.UUID;
import java.util.zip.DeflaterOutputStream;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
public abstract class F0 {
    /* JADX INFO: Access modifiers changed from: private */
    public static String f(byte[] bArr, boolean z) {
        String str = z ? "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_" : "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
        StringBuilder sb = new StringBuilder(((bArr.length + 2) / 3) * 4);
        for (int i = 0; i < bArr.length; i += 3) {
            byte b = bArr[i];
            int i2 = b & 255;
            int i3 = i + 1;
            int i4 = i3 < bArr.length ? bArr[i3] & 255 : 0;
            int i5 = i + 2;
            int i6 = i5 < bArr.length ? bArr[i5] & 255 : 0;
            sb.append(str.charAt(i2 >> 2));
            sb.append(str.charAt(((b & 3) << 4) | (i4 >> 4)));
            if (i3 < bArr.length) {
                sb.append(str.charAt(((i4 & 15) << 2) | (i6 >> 6)));
            } else if (!z) {
                sb.append('=');
            }
            if (i5 < bArr.length) {
                sb.append(str.charAt(i6 & 63));
            } else if (!z) {
                sb.append('=');
            }
        }
        return sb.toString();
    }

    public static byte[] g(byte[] bArr, Locale locale) throws NoSuchAlgorithmException, IOException, InvalidAlgorithmParameterException {
        DataInputStream dataInputStream = new DataInputStream(new ByteArrayInputStream(bArr));
        int i = dataInputStream.readInt();
        if (((i < 81 || i > 84) && i != 113) || bArr.length > 32768) {
            throw new IllegalArgumentException("profile");
        }
        long j = dataInputStream.readLong();
        UUID uuid = new UUID(dataInputStream.readLong(), dataInputStream.readLong());
        String strM = m(dataInputStream);
        String strM2 = m(dataInputStream);
        String strM3 = m(dataInputStream);
        int i2 = dataInputStream.readInt();
        if (i2 != 8192 && i2 != 16384) {
            throw new IllegalArgumentException("skin dimensions");
        }
        byte[] bArr2 = new byte[i2];
        dataInputStream.readFully(bArr2);
        if (dataInputStream.available() != 0) {
            throw new IllegalArgumentException("profile trailing data");
        }
        if (i == 113) {
            return E0.b(j, uuid, strM, strM2, strM3, bArr2, locale);
        }
        KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance("EC");
        keyPairGenerator.initialize(new ECGenParameterSpec("secp384r1"));
        KeyPair keyPairGenerateKeyPair = keyPairGenerator.generateKeyPair();
        String strF = f(keyPairGenerateKeyPair.getPublic().getEncoded(), false);
        String str = "{\"alg\":\"ES384\",\"x5u\":" + l(strF) + "}";
        long jCurrentTimeMillis = System.currentTimeMillis() / 1000;
        String str2 = "{\"chain\":[" + l(n(str, "{\"nbf\":" + (jCurrentTimeMillis - 60) + ",\"exp\":" + (jCurrentTimeMillis + 86400) + ",\"identityPublicKey\":" + l(strF) + ",\"certificateAuthority\":true,\"extraData\":{\"displayName\":" + l(strM) + ",\"identity\":" + l(uuid.toString()) + "}}", keyPairGenerateKeyPair)) + "]}";
        String str3 = "{\"ClientRandomId\":" + j + ",\"ServerAddress\":" + l(strM2) + ",\"SkinId\":" + l(strM3) + ",\"SkinData\":" + l(f(bArr2, false)) + "}";
        Charset charset = StandardCharsets.UTF_8;
        byte[] bytes = str2.getBytes(charset);
        byte[] bytes2 = n(str, str3, keyPairGenerateKeyPair).getBytes(charset);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        k(byteArrayOutputStream, bytes.length);
        byteArrayOutputStream.write(bytes);
        k(byteArrayOutputStream, bytes2.length);
        byteArrayOutputStream.write(bytes2);
        ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
        DeflaterOutputStream deflaterOutputStream = new DeflaterOutputStream(byteArrayOutputStream2);
        try {
            deflaterOutputStream.write(byteArrayOutputStream.toByteArray());
            deflaterOutputStream.close();
            ByteArrayOutputStream byteArrayOutputStream3 = new ByteArrayOutputStream();
            DataOutputStream dataOutputStream = new DataOutputStream(byteArrayOutputStream3);
            dataOutputStream.writeByte(1);
            dataOutputStream.writeInt(i);
            dataOutputStream.writeInt(byteArrayOutputStream2.size());
            dataOutputStream.write(byteArrayOutputStream2.toByteArray());
            return byteArrayOutputStream3.toByteArray();
        } catch (Throwable th) {
            try {
                deflaterOutputStream.close();
                throw th;
            } catch (Throwable th2) {
                th.addSuppressed(th2);
                throw th;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String h() {
        try {
            Class<?> cls = Class.forName("android.os.Build");
            String str = (String) cls.getField("MANUFACTURER").get(null);
            String str2 = (String) cls.getField("MODEL").get(null);
            if (str2 == null) {
                return "MegaCraft";
            }
            if (str == null) {
                str = "";
            }
            if (str2.startsWith(str)) {
                return str2.toUpperCase();
            }
            return str.toUpperCase() + " " + str2;
        } catch (LinkageError | ReflectiveOperationException unused) {
            return "MegaCraft";
        }
    }

    static KeyPair i() {
        KeyPair keyPair;
        synchronized (E0.class) {
            try {
                if (E0.f25a == null) {
                    throw new GeneralSecurityException("Login key unavailable");
                }
                keyPair = E0.f25a;
            } catch (Throwable th) {
                throw th;
            }
        }
        return keyPair;
    }

    private static byte[] j(byte[] bArr) {
        int i;
        if (bArr.length >= 8) {
            int i2 = 0;
            if (bArr[0] == 48 && (bArr[1] & 255) == bArr.length - 2) {
                byte[] bArr2 = new byte[96];
                int i3 = 2;
                while (i2 < 2) {
                    if (i3 + 2 <= bArr.length) {
                        int i4 = i3 + 1;
                        if (bArr[i3] == 2) {
                            int i5 = i3 + 2;
                            int i6 = bArr[i4] & 255;
                            if (i6 < 1 || (i = i5 + i6) > bArr.length) {
                                throw new IllegalArgumentException("ECDSA length");
                            }
                            byte b = bArr[i5];
                            if ((b & 128) != 0 || (i6 > 1 && b == 0 && (bArr[i3 + 3] & 128) == 0)) {
                                throw new IllegalArgumentException("ECDSA noncanonical integer");
                            }
                            while (i6 > 48 && bArr[i5] == 0) {
                                i5++;
                                i6--;
                            }
                            if (i6 > 48) {
                                throw new IllegalArgumentException("ECDSA limb");
                            }
                            System.arraycopy(bArr, i5, bArr2, ((i2 * 48) + 48) - i6, i6);
                            i2++;
                            i3 = i;
                        }
                    }
                    throw new IllegalArgumentException("ECDSA integer");
                }
                if (i3 == bArr.length) {
                    return bArr2;
                }
                throw new IllegalArgumentException("ECDSA trailing");
            }
        }
        throw new IllegalArgumentException("ECDSA DER");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void k(ByteArrayOutputStream byteArrayOutputStream, int i) {
        for (int i2 = 0; i2 < 4; i2++) {
            byteArrayOutputStream.write((i >>> (i2 * 8)) & 255);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String l(String str) {
        StringBuilder sb = new StringBuilder("\"");
        for (int i = 0; i < str.length(); i++) {
            char cCharAt = str.charAt(i);
            if (cCharAt == '\"' || cCharAt == '\\') {
                sb.append('\\');
                sb.append(cCharAt);
            } else if (cCharAt < ' ') {
                sb.append("\\u00");
                sb.append("0123456789abcdef".charAt(cCharAt >> 4));
                sb.append("0123456789abcdef".charAt(cCharAt & 15));
            } else {
                sb.append(cCharAt);
            }
        }
        sb.append('\"');
        return sb.toString();
    }

    private static String m(DataInputStream dataInputStream) throws IOException {
        byte[] bArr = new byte[dataInputStream.readUnsignedShort()];
        dataInputStream.readFully(bArr);
        return new String(bArr, StandardCharsets.UTF_8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String n(String str, String str2, KeyPair keyPair) throws GeneralSecurityException {
        StringBuilder sb = new StringBuilder();
        Charset charset = StandardCharsets.UTF_8;
        sb.append(f(str.getBytes(charset), true));
        String str3 = ".";
        sb.append(".");
        sb.append(f(str2.getBytes(charset), true));
        String string = sb.toString();
        byte[] bytes = string.getBytes(StandardCharsets.US_ASCII);
        Signature signature = Signature.getInstance("SHA384withECDSA");
        try {
            return string + "." + f(o(signature, keyPair, bytes), true);
        } catch (IllegalArgumentException | GeneralSecurityException e) {
            for (Provider provider : Security.getProviders()) {
                if (!provider.equals(signature.getProvider())) {
                    try {
                        return string + str3 + f(o(Signature.getInstance("SHA384withECDSA", provider), keyPair, bytes), true);
                    } catch (IllegalArgumentException | GeneralSecurityException unused) {
                        continue;
                    }
                }
            }
            throw new GeneralSecurityException("ES384 login signature self-check failed", e);
        }
    }

    private static byte[] o(Signature signature, KeyPair keyPair, byte[] bArr) throws GeneralSecurityException {
        signature.initSign(keyPair.getPrivate());
        signature.update(bArr);
        byte[] bArrSign = signature.sign();
        byte[] bArrJ = j(bArrSign);
        signature.initVerify(keyPair.getPublic());
        signature.update(bArr);
        if (signature.verify(bArrSign)) {
            return bArrJ;
        }
        throw new GeneralSecurityException("ES384 public/private key mismatch");
    }
}
