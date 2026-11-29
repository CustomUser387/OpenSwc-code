package com.lituty.megacraftpe;

import android.app.Activity;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.provider.MediaStore;
import android.util.Log;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import org.json.JSONObject;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class u0 {
    private static final String g = Environment.DIRECTORY_DOWNLOADS + "/MegaCraft/";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Activity f74a;
    private final File b;
    private t0 c;
    private boolean d;
    private boolean e;
    private boolean f;

    u0(Activity activity) {
        this.f74a = activity;
        this.b = new File(activity.getFilesDir(), "mod-file-exchange");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String e(String str) {
        String strTrim = str.replaceAll("[\\p{C}/\\\\:*?\"<>|]", "_").trim();
        if (strTrim.isEmpty() || strTrim.equals(".") || strTrim.equals("..")) {
            return "file";
        }
        return strTrim.codePointCount(0, strTrim.length()) > 240 ? strTrim.substring(0, strTrim.offsetByCodePoints(0, 240)) : strTrim;
    }

    private static String g(ContentResolver contentResolver, Uri uri, String str) {
        String string;
        try {
            Cursor cursorQuery = contentResolver.query(uri, new String[]{"_display_name"}, null, null, null);
            if (cursorQuery != null) {
                try {
                    if (cursorQuery.moveToFirst() && (string = cursorQuery.getString(0)) != null) {
                        String strE = e(string);
                        cursorQuery.close();
                        return strE;
                    }
                } catch (Throwable th) {
                    try {
                        cursorQuery.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            }
            if (cursorQuery != null) {
                cursorQuery.close();
            }
        } catch (RuntimeException unused) {
        }
        return str;
    }

    private void h(final t0 t0Var, final Uri uri) {
        this.d = true;
        final ContentResolver contentResolver = this.f74a.getContentResolver();
        Thread thread = new Thread(new Runnable() { // from class: com.lituty.megacraftpe.r0
            @Override // java.lang.Runnable
            public final void run() {
                this.f68a.m(t0Var, contentResolver, uri);
            }
        }, "MegaCraft-ModFileTransfer");
        thread.setDaemon(true);
        try {
            thread.start();
        } catch (RuntimeException unused) {
            this.d = false;
            q(t0Var.f72a, false, false, "", "", "files.worker_unavailable");
        }
    }

    private static void i(ContentResolver contentResolver, Uri uri, File file, long j) throws IOException {
        FileInputStream fileInputStream = new FileInputStream(new File(file, "payload"));
        try {
            OutputStream outputStreamOpenOutputStream = contentResolver.openOutputStream(uri, "wt");
            try {
                if (outputStreamOpenOutputStream == null) {
                    throw new IOException("files.android_io");
                }
                byte[] bArr = new byte[65536];
                while (j > 0) {
                    int i = fileInputStream.read(bArr, 0, (int) Math.min(j, 65536));
                    if (i <= 0) {
                        throw new IOException("files.export_changed");
                    }
                    outputStreamOpenOutputStream.write(bArr, 0, i);
                    j -= (long) i;
                }
                outputStreamOpenOutputStream.close();
                fileInputStream.close();
            } catch (Throwable th) {
                if (outputStreamOpenOutputStream != null) {
                    try {
                        outputStreamOpenOutputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            try {
                fileInputStream.close();
            } catch (Throwable th4) {
                th3.addSuppressed(th4);
            }
            throw th3;
        }
    }

    private static String j(ContentResolver contentResolver, File file, t0 t0Var) throws Throwable {
        ContentValues contentValues = new ContentValues();
        contentValues.put("_display_name", t0Var.c);
        contentValues.put("mime_type", t0Var.d);
        contentValues.put("relative_path", g);
        contentValues.put("is_pending", (Integer) 1);
        Uri uriInsert = contentResolver.insert(MediaStore.Downloads.getContentUri("external_primary"), contentValues);
        if (uriInsert == null) {
            throw new IOException("files.android_io");
        }
        boolean z = false;
        try {
            i(contentResolver, uriInsert, file, t0Var.g);
            if (!file.isDirectory()) {
                throw new IOException("files.exchange_closed");
            }
            contentValues.clear();
            contentValues.put("is_pending", (Integer) 0);
            boolean z2 = contentResolver.update(uriInsert, contentValues, null, null) == 1;
            try {
                if (!z2) {
                    throw new IOException("files.android_io");
                }
                String strG = g(contentResolver, uriInsert, t0Var.c);
                if (!z2) {
                    try {
                        contentResolver.delete(uriInsert, null, null);
                    } catch (RuntimeException unused) {
                    }
                }
                return strG;
            } catch (Throwable th) {
                th = th;
                z = z2;
                if (!z) {
                    try {
                        contentResolver.delete(uriInsert, null, null);
                    } catch (RuntimeException unused2) {
                    }
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    private static void k(ContentResolver contentResolver, Uri uri, File file) {
        File file2 = new File(file, "payload.part");
        try {
            InputStream inputStreamOpenInputStream = contentResolver.openInputStream(uri);
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file2);
                try {
                    if (inputStreamOpenInputStream == null) {
                        throw new IOException("files.android_io");
                    }
                    byte[] bArr = new byte[65536];
                    long j = 0;
                    while (true) {
                        int i = inputStreamOpenInputStream.read(bArr);
                        if (i == -1) {
                            fileOutputStream.getFD().sync();
                            fileOutputStream.close();
                            inputStreamOpenInputStream.close();
                            if (!file2.renameTo(new File(file, "payload"))) {
                                throw new IOException("files.android_io");
                            }
                            file2.delete();
                            return;
                        }
                        j += (long) i;
                        if (j > 536870912) {
                            throw new IOException("files.storage_limit");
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
                if (inputStreamOpenInputStream != null) {
                    try {
                        inputStreamOpenInputStream.close();
                    } catch (Throwable th4) {
                        th3.addSuppressed(th4);
                    }
                }
                throw th3;
            }
        } catch (Throwable th5) {
            file2.delete();
            throw th5;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void l() {
        this.d = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void m(t0 t0Var, ContentResolver contentResolver, Uri uri) {
        Activity activity;
        Runnable runnable;
        String strJ;
        String str;
        try {
            try {
                File fileT = t(t0Var.f72a);
                if (!fileT.isDirectory()) {
                    this.f74a.runOnUiThread(new Runnable() { // from class: com.lituty.megacraftpe.s0
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f70a.l();
                        }
                    });
                    return;
                }
                if (t0Var.e) {
                    strJ = g(contentResolver, uri, t0Var.c);
                    k(contentResolver, uri, fileT);
                    str = "private";
                } else if (uri != null) {
                    i(contentResolver, uri, fileT, t0Var.g);
                    strJ = g(contentResolver, uri, t0Var.c);
                    str = "document";
                } else {
                    strJ = j(contentResolver, fileT, t0Var);
                    str = "downloads";
                }
                q(t0Var.f72a, true, false, strJ, str, "");
                activity = this.f74a;
                runnable = new Runnable() { // from class: com.lituty.megacraftpe.s0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f70a.l();
                    }
                };
            } catch (Exception e) {
                q(t0Var.f72a, false, false, "", "", n(e));
                activity = this.f74a;
                runnable = new Runnable() { // from class: com.lituty.megacraftpe.s0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f70a.l();
                    }
                };
            }
            activity.runOnUiThread(runnable);
        } catch (Throwable th) {
            this.f74a.runOnUiThread(new Runnable() { // from class: com.lituty.megacraftpe.s0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f70a.l();
                }
            });
            throw th;
        }
    }

    private static String n(Exception exc) {
        String message = exc.getMessage();
        return (message == null || !message.matches("files\\.[a-z_]+")) ? "files.android_io" : message;
    }

    private void q(String str, boolean z, boolean z2, String str2, String str3, String str4) {
        try {
            File fileT = t(str);
            if (fileT.isDirectory()) {
                File file = new File(fileT, "result.part");
                try {
                    byte[] bytes = new JSONObject().put("ok", z).put("cancelled", z2).put("name", str2).put("location", str3).put("error", str4).toString().getBytes(StandardCharsets.UTF_8);
                    FileOutputStream fileOutputStream = new FileOutputStream(file);
                    try {
                        fileOutputStream.write(bytes);
                        fileOutputStream.close();
                        if (!file.renameTo(new File(fileT, "result.json"))) {
                            throw new IOException("files.report_failed");
                        }
                        file.delete();
                    } catch (Throwable th) {
                        try {
                            fileOutputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                } catch (Throwable th3) {
                    file.delete();
                    throw th3;
                }
            }
        } catch (Exception unused) {
            Log.w("MegaCraft", "Unable to publish mod file transfer result");
        }
    }

    static boolean r(String str, String str2) {
        return "POST".equals(str) && "/local/mod-files".equals(str2);
    }

    private File t(String str) throws IOException {
        if (!str.matches("[a-f0-9]{32}")) {
            throw new IOException("files.invalid_request");
        }
        File file = new File(this.b, str);
        if (file.getCanonicalFile().equals(new File(this.b.getCanonicalFile(), str))) {
            return file;
        }
        throw new IOException("files.invalid_request");
    }

    boolean d(int i, int i2, Intent intent) {
        if (i != 1006) {
            return false;
        }
        t0 t0Var = this.c;
        this.c = null;
        this.f = false;
        if (t0Var != null && !this.e) {
            Uri data = intent != null ? intent.getData() : null;
            if (i2 != -1 || data == null) {
                q(t0Var.f72a, false, true, "", "", "");
            } else {
                h(t0Var, data);
            }
        }
        return true;
    }

    void f() {
        this.e = true;
        t0 t0Var = this.c;
        if (t0Var != null && !this.f) {
            q(t0Var.f72a, false, true, "", "", "");
        }
        this.c = null;
    }

    void o(String str) {
        String strOptString = "";
        try {
            strOptString = str.length() <= 8192 ? new JSONObject(str).optString("id") : "";
            t0 t0Var = new t0(str);
            if (t(t0Var.f72a).isDirectory()) {
                if (this.e || this.d || this.c != null) {
                    throw new IOException("files.busy");
                }
                if (t0Var.f && Build.VERSION.SDK_INT >= 29) {
                    h(t0Var, null);
                    return;
                }
                Intent intent = new Intent(t0Var.e ? "android.intent.action.OPEN_DOCUMENT" : "android.intent.action.CREATE_DOCUMENT");
                intent.addCategory("android.intent.category.OPENABLE");
                intent.setType(t0Var.d);
                intent.addFlags(t0Var.e ? 1 : 2);
                if (!t0Var.e) {
                    intent.putExtra("android.intent.extra.TITLE", t0Var.c);
                }
                this.c = t0Var;
                this.f = false;
                try {
                    this.f74a.startActivityForResult(intent, 1006);
                } catch (RuntimeException e) {
                    this.c = null;
                    throw new IOException("files.picker_unavailable", e);
                }
            }
        } catch (Exception e2) {
            q(strOptString, false, false, "", "", n(e2));
        }
    }

    void p(Bundle bundle) {
        try {
            t0 t0Var = new t0(bundle.getString("megacraft.fileTransfer", ""));
            if (t(t0Var.f72a).isDirectory()) {
                this.c = t0Var;
            }
        } catch (Exception unused) {
        }
    }

    void s(Bundle bundle) {
        t0 t0Var = this.c;
        if (t0Var == null) {
            return;
        }
        this.f = true;
        bundle.putString("megacraft.fileTransfer", t0Var.b);
    }
}
