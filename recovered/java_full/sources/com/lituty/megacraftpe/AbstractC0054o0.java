package com.lituty.megacraftpe;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.Uri;

/* JADX INFO: renamed from: com.lituty.megacraftpe.o0, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
abstract class AbstractC0054o0 {
    static boolean a(Activity activity, String str) {
        if (!q0.c(str)) {
            return false;
        }
        Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(str));
        intent.addCategory("android.intent.category.BROWSABLE");
        try {
            activity.startActivity(intent.setPackage("com.android.chrome"));
            return true;
        } catch (ActivityNotFoundException unused) {
            try {
                activity.startActivity(intent.setPackage(null));
                return true;
            } catch (RuntimeException unused2) {
                return false;
            }
        } catch (RuntimeException unused3) {
            return false;
        }
    }
}
