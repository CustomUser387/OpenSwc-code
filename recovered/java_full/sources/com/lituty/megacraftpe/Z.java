package com.lituty.megacraftpe;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import java.io.IOException;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
abstract class Z {
    static byte[] a(byte[] bArr) throws IOException {
        int i;
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        BitmapFactory.decodeByteArray(bArr, 0, bArr.length, options);
        if (options.outWidth != 64 || ((i = options.outHeight) != 32 && i != 64)) {
            throw new IOException("skin_dimensions");
        }
        BitmapFactory.Options options2 = new BitmapFactory.Options();
        options2.inScaled = false;
        options2.inPreferredConfig = Bitmap.Config.ARGB_8888;
        Bitmap bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArr, 0, bArr.length, options2);
        if (bitmapDecodeByteArray == null) {
            throw new IOException("skin_png");
        }
        try {
            if (bitmapDecodeByteArray.getWidth() != 64 || (bitmapDecodeByteArray.getHeight() != 32 && bitmapDecodeByteArray.getHeight() != 64)) {
                throw new IOException("skin_dimensions");
            }
            int height = bitmapDecodeByteArray.getHeight();
            int i2 = height * 64;
            int[] iArr = new int[i2];
            bitmapDecodeByteArray.getPixels(iArr, 0, 64, 0, 0, 64, bitmapDecodeByteArray.getHeight());
            byte[] bArr2 = new byte[height * 256];
            for (int i3 = 0; i3 < i2; i3++) {
                int i4 = iArr[i3];
                int i5 = i3 * 4;
                bArr2[i5] = (byte) (i4 >> 16);
                bArr2[i5 + 1] = (byte) (i4 >> 8);
                bArr2[i5 + 2] = (byte) i4;
                bArr2[i5 + 3] = (byte) (i4 >> 24);
            }
            bitmapDecodeByteArray.recycle();
            return bArr2;
        } catch (Throwable th) {
            bitmapDecodeByteArray.recycle();
            throw th;
        }
    }
}
