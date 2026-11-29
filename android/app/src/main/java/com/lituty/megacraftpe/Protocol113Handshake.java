package com.lituty.megacraftpe;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.security.GeneralSecurityException;
import java.security.KeyFactory;
import java.security.KeyPair;
import java.security.MessageDigest;
import java.security.interfaces.ECPublicKey;
import java.security.spec.ECParameterSpec;
import java.security.spec.X509EncodedKeySpec;
import java.util.Arrays;
import javax.crypto.KeyAgreement;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
public final class Protocol113Handshake {
    private static final ThreadLocal h = new ThreadLocal();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final byte[] f30a;
    private final AesCipher b;
    private final AesCipher c;
    private final MessageDigest d;
    private long e;
    private long f;
    private boolean g;

    Protocol113Handshake(byte[] bArr, boolean z) throws GeneralSecurityException, IOException {
        if (bArr.length > 2048) {
            throw new GeneralSecurityException("handshake size");
        }
        ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArr);
        if (byteArrayInputStream.read() != 3) {
            throw new GeneralSecurityException("handshake ID");
        }
        byte[] bArrA = a(g(byteArrayInputStream, 1024));
        byte[] bArrG = g(byteArrayInputStream, 64);
        if (byteArrayInputStream.available() != 0 || bArrG.length == 0) {
            throw new GeneralSecurityException("handshake salt");
        }
        KeyPair keyPairI = ProfileCodec.i();
        ECPublicKey eCPublicKey = (ECPublicKey) KeyFactory.getInstance("EC").generatePublic(new X509EncodedKeySpec(bArrA));
        ECParameterSpec params = ((ECPublicKey) keyPairI.getPublic()).getParams();
        ECParameterSpec params2 = eCPublicKey.getParams();
        if (!params.getCurve().equals(params2.getCurve()) || !params.getGenerator().equals(params2.getGenerator()) || !params.getOrder().equals(params2.getOrder()) || params.getCofactor() != params2.getCofactor()) {
            throw new GeneralSecurityException("handshake curve");
        }
        KeyAgreement keyAgreement = KeyAgreement.getInstance("ECDH");
        keyAgreement.init(keyPairI.getPrivate());
        keyAgreement.doPhase(eCPublicKey, true);
        byte[] bArrGenerateSecret = keyAgreement.generateSecret();
        if (bArrGenerateSecret.length < 1 || bArrGenerateSecret.length > 48) {
            throw new GeneralSecurityException("ECDH width");
        }
        byte[] bArr2 = new byte[48];
        System.arraycopy(bArrGenerateSecret, 0, bArr2, 48 - bArrGenerateSecret.length, bArrGenerateSecret.length);
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        this.d = messageDigest;
        messageDigest.update(bArrG);
        byte[] bArrDigest = messageDigest.digest(bArr2);
        this.f30a = bArrDigest;
        Arrays.fill(bArrGenerateSecret, (byte) 0);
        Arrays.fill(bArr2, (byte) 0);
        this.b = new AesCipher(bArrDigest, true, z);
        this.c = new AesCipher(bArrDigest, false, z);
    }

    private static byte[] a(byte[] bArr) throws GeneralSecurityException {
        if ((bArr.length & 3) != 0) {
            throw new GeneralSecurityException("public key base64");
        }
        byte[] bArr2 = new byte[(bArr.length / 4) * 3];
        int i = 0;
        for (int i2 = 0; i2 < bArr.length; i2 += 4) {
            int iIndexOf = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".indexOf(bArr[i2] & 255);
            int iIndexOf2 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".indexOf(bArr[i2 + 1] & 255);
            int i3 = i2 + 2;
            byte b = bArr[i3];
            int iIndexOf3 = b == 61 ? -1 : "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".indexOf(b & 255);
            int i4 = i2 + 3;
            byte b2 = bArr[i4];
            int iIndexOf4 = b2 != 61 ? "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".indexOf(b2 & 255) : -1;
            if (iIndexOf < 0 || iIndexOf2 < 0 || ((iIndexOf3 < 0 && bArr[i3] != 61) || ((iIndexOf4 < 0 && bArr[i4] != 61) || ((iIndexOf3 < 0 && iIndexOf4 >= 0) || (((iIndexOf3 < 0 || iIndexOf4 < 0) && i2 + 4 != bArr.length) || ((iIndexOf3 < 0 && (iIndexOf2 & 15) != 0) || (iIndexOf3 >= 0 && iIndexOf4 < 0 && (iIndexOf3 & 3) != 0))))))) {
                throw new GeneralSecurityException("public key base64");
            }
            int i5 = i + 1;
            bArr2[i] = (byte) ((iIndexOf << 2) | (iIndexOf2 >> 4));
            if (iIndexOf3 >= 0) {
                bArr2[i5] = (byte) ((iIndexOf2 << 4) | (iIndexOf3 >> 2));
                i5 = i + 2;
            }
            if (iIndexOf4 >= 0) {
                i = i5 + 1;
                bArr2[i5] = (byte) ((iIndexOf3 << 6) | iIndexOf4);
            } else {
                i = i5;
            }
        }
        return Arrays.copyOf(bArr2, i);
    }

    public static byte[] b(int i, byte[] bArr) throws Exception {
        if (i == 0) {
            ThreadLocal threadLocal = h;
            Protocol113Handshake h0 = (Protocol113Handshake) threadLocal.get();
            if (h0 != null) {
                h0.d();
            }
            threadLocal.remove();
            return new byte[0];
        }
        if (bArr == null || bArr.length > 2098176) {
            throw new GeneralSecurityException("cipher input");
        }
        if (i == 1) {
            ThreadLocal threadLocal2 = h;
            if (threadLocal2.get() != null) {
                throw new GeneralSecurityException("duplicate handshake");
            }
            threadLocal2.set(new Protocol113Handshake(bArr, false));
            return new byte[0];
        }
        Protocol113Handshake h1 = (Protocol113Handshake) h.get();
        if (h1 == null || h1.g) {
            throw new GeneralSecurityException("cipher unavailable");
        }
        try {
            if (i == 2) {
                return h1.f(bArr);
            }
            if (i == 3) {
                return h1.e(bArr);
            }
            throw new GeneralSecurityException("cipher operation");
        } catch (Exception e) {
            h1.d();
            throw e;
        }
    }

    private byte[] c(long j, byte[] bArr, int i) {
        this.d.reset();
        for (int i2 = 0; i2 < 8; i2++) {
            this.d.update((byte) (j >>> (i2 * 8)));
        }
        this.d.update(bArr, 0, i);
        this.d.update(this.f30a);
        return this.d.digest();
    }

    private static byte[] g(ByteArrayInputStream byteArrayInputStream, int i) throws GeneralSecurityException, IOException {
        int i2 = 0;
        int i3 = 0;
        while (true) {
            int i4 = byteArrayInputStream.read();
            if (i4 < 0 || i2 > 21) {
                break;
            }
            i3 |= (i4 & 127) << i2;
            if ((i4 & 128) == 0) {
                if (i3 < 1 || i3 > i || i3 > byteArrayInputStream.available()) {
                    throw new GeneralSecurityException("handshake field");
                }
                byte[] bArr = new byte[i3];
                if (byteArrayInputStream.read(bArr) == i3) {
                    return bArr;
                }
                throw new GeneralSecurityException("handshake truncated");
            }
            i2 += 7;
        }
        throw new GeneralSecurityException("handshake length");
    }

    void d() {
        this.g = true;
        Arrays.fill(this.f30a, (byte) 0);
        this.b.a();
        this.c.a();
        this.d.reset();
    }

    byte[] e(byte[] bArr) throws GeneralSecurityException {
        if (this.g || bArr.length < 9 || bArr.length > 2098176 || this.f == Long.MAX_VALUE) {
            throw new GeneralSecurityException("decrypt size/state");
        }
        byte[] bArrB = this.c.b(bArr);
        int length = bArrB.length - 8;
        long j = this.f;
        this.f = 1 + j;
        byte[] bArrC = c(j, bArrB, length);
        int i = 0;
        for (int i2 = 0; i2 < 8; i2++) {
            i |= bArrB[length + i2] ^ bArrC[i2];
        }
        if (i == 0) {
            return Arrays.copyOf(bArrB, length);
        }
        d();
        Arrays.fill(bArrB, (byte) 0);
        throw new GeneralSecurityException("packet checksum");
    }

    byte[] f(byte[] bArr) throws GeneralSecurityException {
        if (this.g || bArr.length < 1 || bArr.length > 2098168 || this.e == Long.MAX_VALUE) {
            throw new GeneralSecurityException("encrypt size/state");
        }
        byte[] bArrCopyOf = Arrays.copyOf(bArr, bArr.length + 8);
        long j = this.e;
        this.e = 1 + j;
        System.arraycopy(c(j, bArr, bArr.length), 0, bArrCopyOf, bArr.length, 8);
        return this.b.b(bArrCopyOf);
    }
}
