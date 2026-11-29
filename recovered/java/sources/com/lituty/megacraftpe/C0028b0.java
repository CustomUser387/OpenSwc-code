package com.lituty.megacraftpe;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.security.KeyFactory;
import java.security.SecureRandom;
import java.security.interfaces.RSAPublicKey;
import java.security.spec.X509EncodedKeySpec;
import java.util.Arrays;
import javax.crypto.Cipher;

/* JADX INFO: renamed from: com.lituty.megacraftpe.b0, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class C0028b0 {
    private static final ThreadLocal c = new ThreadLocal();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final G0 f46a;
    private final G0 b;

    C0028b0(byte[] bArr, boolean z) {
        if (bArr.length != 16) {
            throw new IllegalArgumentException("legacy AES key");
        }
        this.f46a = new G0(bArr, true, z);
        this.b = new G0(bArr, false, z);
    }

    static byte[] a(int i, byte[] bArr) throws IOException {
        if (bArr == null || bArr.length > 2097152) {
            throw new IllegalArgumentException("legacy crypto size");
        }
        if (i == 0) {
            ThreadLocal threadLocal = c;
            C0028b0 c0028b0 = (C0028b0) threadLocal.get();
            if (c0028b0 != null) {
                c0028b0.b();
            }
            threadLocal.remove();
            return new byte[0];
        }
        if (i != 1) {
            C0028b0 c0028b1 = (C0028b0) c.get();
            if (c0028b1 != null) {
                return c0028b1.d(i, bArr);
            }
            throw new IllegalStateException("legacy cipher not initialized");
        }
        ThreadLocal threadLocal2 = c;
        C0028b0 c0028b2 = (C0028b0) threadLocal2.get();
        if (c0028b2 != null) {
            c0028b2.b();
        }
        threadLocal2.remove();
        DataInputStream dataInputStream = new DataInputStream(new ByteArrayInputStream(bArr));
        byte[] bArrC = c(dataInputStream, 1024);
        byte[] bArrC2 = c(dataInputStream, 256);
        if (dataInputStream.available() != 0) {
            throw new IllegalArgumentException("legacy crypto tail");
        }
        RSAPublicKey rSAPublicKey = (RSAPublicKey) KeyFactory.getInstance("RSA").generatePublic(new X509EncodedKeySpec(bArrC));
        int iBitLength = rSAPublicKey.getModulus().bitLength();
        if (iBitLength < 512 || iBitLength > 4096) {
            throw new IllegalArgumentException("legacy RSA size");
        }
        byte[] bArr2 = new byte[16];
        new SecureRandom().nextBytes(bArr2);
        try {
            Cipher cipher = Cipher.getInstance("RSA/ECB/PKCS1Padding");
            cipher.init(1, rSAPublicKey);
            byte[] bArrDoFinal = cipher.doFinal(bArr2);
            byte[] bArrDoFinal2 = cipher.doFinal(bArrC2);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            DataOutputStream dataOutputStream = new DataOutputStream(byteArrayOutputStream);
            dataOutputStream.writeShort(bArrDoFinal.length);
            dataOutputStream.write(bArrDoFinal);
            dataOutputStream.writeShort(bArrDoFinal2.length);
            dataOutputStream.write(bArrDoFinal2);
            threadLocal2.set(new C0028b0(bArr2, false));
            return byteArrayOutputStream.toByteArray();
        } finally {
            Arrays.fill(bArr2, (byte) 0);
        }
    }

    private static byte[] c(DataInputStream dataInputStream, int i) throws IOException {
        int unsignedShort = dataInputStream.readUnsignedShort();
        if (unsignedShort < 1 || unsignedShort > i || unsignedShort > dataInputStream.available()) {
            throw new IllegalArgumentException("legacy crypto field");
        }
        byte[] bArr = new byte[unsignedShort];
        dataInputStream.readFully(bArr);
        return bArr;
    }

    void b() {
        this.f46a.a();
        this.b.a();
    }

    byte[] d(int i, byte[] bArr) {
        if (i != 2 && i != 3) {
            throw new IllegalArgumentException("legacy crypto operation");
        }
        if (bArr.length == 0) {
            return new byte[0];
        }
        return (i == 2 ? this.f46a : this.b).b(bArr);
    }
}
