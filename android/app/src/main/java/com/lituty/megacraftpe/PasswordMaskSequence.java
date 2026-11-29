package com.lituty.megacraftpe;

import java.util.Arrays;

/* JADX INFO: renamed from: com.lituty.megacraftpe.y, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class PasswordMaskSequence implements CharSequence {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final CharSequence f78a;

    PasswordMaskSequence(CharSequence charSequence) {
        this.f78a = charSequence;
    }

    @Override // java.lang.CharSequence
    public char charAt(int i) {
        if (i < 0 || i >= length()) {
            throw new IndexOutOfBoundsException();
        }
        return (char) 8226;
    }

    @Override // java.lang.CharSequence
    public int length() {
        return this.f78a.length();
    }

    @Override // java.lang.CharSequence
    public CharSequence subSequence(int i, int i2) {
        return new PasswordMaskSequence(this.f78a.subSequence(i, i2));
    }

    @Override // java.lang.CharSequence
    public String toString() {
        char[] cArr = new char[length()];
        Arrays.fill(cArr, (char) 8226);
        return new String(cArr);
    }
}
