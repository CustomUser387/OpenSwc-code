package com.lituty.megacraftpe;

import java.security.GeneralSecurityException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;
import javax.crypto.Cipher;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class G0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Cipher f28a;
    private final boolean b;
    private final boolean c;
    private final byte[] d;
    private byte[] e;
    private byte[] f;

    G0(byte[] bArr, boolean z, boolean z2) throws NoSuchPaddingException, NoSuchAlgorithmException, InvalidKeyException {
        this.b = z;
        SecretKeySpec secretKeySpec = new SecretKeySpec(bArr, "AES");
        byte[] bArrCopyOf = Arrays.copyOf(bArr, 16);
        this.d = bArrCopyOf;
        if (!z2) {
            try {
                Cipher cipher = Cipher.getInstance("AES/CFB8/NoPadding");
                this.f28a = cipher;
                cipher.init(z ? 1 : 2, secretKeySpec, new IvParameterSpec(bArrCopyOf));
            } catch (GeneralSecurityException unused) {
                this.f28a = null;
            }
        }
        boolean z3 = this.f28a == null;
        this.c = z3;
        if (z3) {
            Cipher cipher2 = Cipher.getInstance("AES/ECB/NoPadding");
            this.f28a = cipher2;
            cipher2.init(1, secretKeySpec);
            byte[] bArr2 = new byte[z ? 16 : 4096];
            this.e = bArr2;
            this.f = new byte[bArr2.length];
        }
    }

    void a() {
        this.f28a = null;
        Arrays.fill(this.d, (byte) 0);
        byte[] bArr = this.e;
        if (bArr != null) {
            Arrays.fill(bArr, (byte) 0);
        }
        byte[] bArr2 = this.f;
        if (bArr2 != null) {
            Arrays.fill(bArr2, (byte) 0);
        }
    }

    byte[] b(byte[] bArr) throws GeneralSecurityException {
        if (!this.c) {
            byte[] bArrUpdate = this.f28a.update(bArr);
            if (bArrUpdate == null || bArrUpdate.length != bArr.length) {
                throw new GeneralSecurityException("CFB8 buffering");
            }
            return bArrUpdate;
        }
        byte[] bArr2 = new byte[bArr.length];
        if (this.b) {
            for (int i = 0; i < bArr.length; i++) {
                if (this.f28a.update(this.d, 0, 16, this.f, 0) != 16) {
                    throw new GeneralSecurityException("AES block");
                }
                bArr2[i] = (byte) (bArr[i] ^ this.f[0]);
                byte[] bArr3 = this.d;
                System.arraycopy(bArr3, 1, bArr3, 0, 15);
                this.d[15] = bArr2[i];
            }
        } else {
            int i2 = 0;
            while (i2 < bArr.length) {
                int iMin = Math.min(256, bArr.length - i2);
                for (int i3 = 0; i3 < iMin; i3++) {
                    if (i3 < 16) {
                        int i4 = i3 * 16;
                        System.arraycopy(this.d, i3, this.e, i4, 16 - i3);
                        System.arraycopy(bArr, i2, this.e, (i4 + 16) - i3, i3);
                    } else {
                        System.arraycopy(bArr, (i2 + i3) - 16, this.e, i3 * 16, 16);
                    }
                }
                int i5 = iMin * 16;
                if (this.f28a.update(this.e, 0, i5, this.f, 0) != i5) {
                    throw new GeneralSecurityException("AES blocks");
                }
                for (int i6 = 0; i6 < iMin; i6++) {
                    int i7 = i2 + i6;
                    bArr2[i7] = (byte) (bArr[i7] ^ this.f[i6 * 16]);
                }
                if (iMin >= 16) {
                    System.arraycopy(bArr, (i2 + iMin) - 16, this.d, 0, 16);
                } else {
                    byte[] bArr4 = this.d;
                    int i8 = 16 - iMin;
                    System.arraycopy(bArr4, iMin, bArr4, 0, i8);
                    System.arraycopy(bArr, i2, this.d, i8, iMin);
                }
                i2 += iMin;
            }
        }
        return bArr2;
    }
}
