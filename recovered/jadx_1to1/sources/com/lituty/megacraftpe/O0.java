package com.lituty.megacraftpe;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.Enumeration;
import java.util.HashSet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadFactory;
import java.util.zip.CRC32;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.json.JSONObject;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class O0 implements AutoCloseable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Activity f39a;
    private final File b;
    private String c = "";
    private String d = "";
    private ExecutorService e;
    private volatile boolean f;

    O0(Activity activity) {
        this.f39a = activity;
        this.b = new File(activity.getFilesDir(), "world-archives");
    }

    private static long e(InputStream inputStream, OutputStream outputStream, long j, CRC32 crc32) throws IOException {
        byte[] bArr = new byte[65536];
        long j2 = 0;
        while (true) {
            int i = inputStream.read(bArr);
            if (i == -1) {
                return j2;
            }
            if (Thread.currentThread().isInterrupted()) {
                throw new InterruptedIOException();
            }
            j2 += (long) i;
            if (j2 > j) {
                throw new IOException("size_limit");
            }
            outputStream.write(bArr, 0, i);
            if (crc32 != null) {
                crc32.update(bArr, 0, i);
            }
        }
    }

    private static void f(File file) {
        if (file.exists()) {
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles != null) {
                for (File file2 : fileArrListFiles) {
                    f(file2);
                }
            }
            file.delete();
        }
    }

    private static void g(File file) throws IOException {
        if (!file.isDirectory() && !file.mkdirs()) {
            throw new IOException("storage");
        }
    }

    private synchronized void h(Runnable runnable, String str) {
        try {
            if (this.f) {
                o(str, false, true, "");
                return;
            }
            if (this.e == null) {
                this.e = Executors.newSingleThreadExecutor(new ThreadFactory() { // from class: com.lituty.megacraftpe.N0
                    @Override // java.util.concurrent.ThreadFactory
                    public final Thread newThread(Runnable runnable2) {
                        return O0.k(runnable2);
                    }
                });
            }
            try {
                this.e.execute(runnable);
            } catch (RejectedExecutionException unused) {
                o(str, false, false, "Операция с архивом недоступна");
            }
        } catch (Throwable th) {
            throw th;
        }
    }

    static void i(File file, File file2) throws Throwable {
        Enumeration<? extends ZipEntry> enumeration;
        String str;
        File file3 = file2;
        if (file2.exists()) {
            throw new IOException("import_exists");
        }
        g(file2);
        g(new File(file3, "region"));
        try {
            ZipFile zipFile = new ZipFile(file);
            try {
                if (zipFile.size() > 4096) {
                    throw new IOException("entries_limit");
                }
                HashSet hashSet = new HashSet();
                Enumeration<? extends ZipEntry> enumerationEntries = zipFile.entries();
                String strSubstring = null;
                int i = Integer.MAX_VALUE;
                while (true) {
                    String str2 = "entry_path";
                    int i2 = 0;
                    if (!enumerationEntries.hasMoreElements()) {
                        if (strSubstring == null) {
                            throw new IOException("Мир: в ZIP не найден level.dat");
                        }
                        Enumeration<? extends ZipEntry> enumerationEntries2 = zipFile.entries();
                        long j = 0;
                        long j2 = 0;
                        while (enumerationEntries2.hasMoreElements()) {
                            try {
                                ZipEntry zipEntryNextElement = enumerationEntries2.nextElement();
                                String name = zipEntryNextElement.getName();
                                if (zipEntryNextElement.isDirectory() || !name.startsWith(strSubstring)) {
                                    enumeration = enumerationEntries2;
                                    str = str2;
                                } else {
                                    String strSubstring2 = name.substring(strSubstring.length());
                                    boolean zEquals = strSubstring2.equals("level.dat");
                                    boolean zMatches = strSubstring2.matches("region/r\\.-?[0-9]{1,7}\\.-?[0-9]{1,7}\\.mc[ra]");
                                    if (zEquals || zMatches) {
                                        if (zipEntryNextElement.getSize() >= j) {
                                            if (zipEntryNextElement.getSize() <= (zEquals ? 131072L : 268435456L)) {
                                                File file4 = new File(file3, strSubstring2);
                                                if (!file4.getCanonicalPath().startsWith(file2.getCanonicalPath() + File.separator)) {
                                                    throw new IOException(str2);
                                                }
                                                CRC32 crc32 = new CRC32();
                                                InputStream inputStream = zipFile.getInputStream(zipEntryNextElement);
                                                try {
                                                    FileOutputStream fileOutputStream = new FileOutputStream(file4);
                                                    enumeration = enumerationEntries2;
                                                    try {
                                                        str = str2;
                                                        long jE = e(inputStream, fileOutputStream, Math.min(zipEntryNextElement.getSize(), 536870912 - j2), crc32);
                                                        fileOutputStream.getFD().sync();
                                                        fileOutputStream.close();
                                                        if (inputStream != null) {
                                                            inputStream.close();
                                                        }
                                                        j2 += jE;
                                                        if (jE != zipEntryNextElement.getSize() || crc32.getValue() != zipEntryNextElement.getCrc() || j2 > 536870912) {
                                                            throw new IOException("zip_crc");
                                                        }
                                                        if (zMatches) {
                                                            i2++;
                                                        }
                                                    } catch (Throwable th) {
                                                        try {
                                                            fileOutputStream.close();
                                                            throw th;
                                                        } catch (Throwable th2) {
                                                            th.addSuppressed(th2);
                                                            throw th;
                                                        }
                                                    }
                                                } catch (Throwable th3) {
                                                    if (inputStream == null) {
                                                        throw th3;
                                                    }
                                                    try {
                                                        inputStream.close();
                                                        throw th3;
                                                    } catch (Throwable th4) {
                                                        th3.addSuppressed(th4);
                                                        throw th3;
                                                    }
                                                }
                                            }
                                        }
                                        throw new IOException("entry_size");
                                    }
                                    enumeration = enumerationEntries2;
                                    str = str2;
                                }
                                enumerationEntries2 = enumeration;
                                file3 = file2;
                                str2 = str;
                                j = 0;
                            } catch (Throwable th5) {
                                th = th5;
                                Throwable th6 = th;
                                try {
                                    zipFile.close();
                                    throw th6;
                                } catch (Throwable th7) {
                                    th6.addSuppressed(th7);
                                    throw th6;
                                }
                            }
                        }
                        if (!new File(file2, "level.dat").isFile() || i2 == 0) {
                            throw new IOException("Мир: в архиве нет файлов region/*.mcr или *.mca");
                        }
                        zipFile.close();
                        return;
                    }
                    ZipEntry zipEntryNextElement2 = enumerationEntries.nextElement();
                    String name2 = zipEntryNextElement2.getName();
                    if (!q(name2) || !hashSet.add(name2)) {
                        throw new IOException("entry_path");
                    }
                    if (!zipEntryNextElement2.isDirectory() && (name2.equals("level.dat") || name2.matches("[^/]+/level\\.dat"))) {
                        int length = name2.split("/").length;
                        if (length == i) {
                            throw new IOException("Мир: в ZIP несколько миров");
                        }
                        if (length < i) {
                            strSubstring = name2.substring(0, name2.length() - 9);
                            i = length;
                        }
                    }
                }
            } catch (Throwable th8) {
                th = th8;
            }
        } catch (IOException e) {
            f(file2);
            throw e;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void j(String str, String str2, Uri uri) {
        if (str.equals("save")) {
            try {
                FileInputStream fileInputStream = new FileInputStream(new File(this.b, "world-" + str2 + ".zip"));
                try {
                    OutputStream outputStreamOpenOutputStream = this.f39a.getContentResolver().openOutputStream(uri, "wt");
                    try {
                        if (outputStreamOpenOutputStream == null) {
                            throw new IOException("empty_output");
                        }
                        e(fileInputStream, outputStreamOpenOutputStream, 134217728L, null);
                        o(str2, true, false, "");
                        outputStreamOpenOutputStream.close();
                        fileInputStream.close();
                        return;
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
            } catch (Exception unused) {
                o(str2, false, false, "Не удалось сохранить ZIP. Проверьте свободное место");
                return;
            }
        }
        File file = new File(this.b, str2 + ".input.zip");
        File file2 = new File(this.b, str2 + ".import");
        try {
            try {
                g(this.b);
                InputStream inputStreamOpenInputStream = this.f39a.getContentResolver().openInputStream(uri);
                try {
                    FileOutputStream fileOutputStream = new FileOutputStream(file);
                    try {
                        if (inputStreamOpenInputStream == null) {
                            throw new IOException("empty_input");
                        }
                        e(inputStreamOpenInputStream, fileOutputStream, 134217728L, null);
                        fileOutputStream.getFD().sync();
                        fileOutputStream.close();
                        inputStreamOpenInputStream.close();
                        i(file, file2);
                        o(str2, true, false, "");
                        file.delete();
                    } catch (Throwable th5) {
                        try {
                            fileOutputStream.close();
                        } catch (Throwable th6) {
                            th5.addSuppressed(th6);
                        }
                        throw th5;
                    }
                } catch (Throwable th7) {
                    if (inputStreamOpenInputStream != null) {
                        try {
                            inputStreamOpenInputStream.close();
                        } catch (Throwable th8) {
                            th7.addSuppressed(th8);
                        }
                    }
                    throw th7;
                }
            } catch (Throwable th9) {
                file.delete();
                throw th9;
            }
        } catch (Exception e) {
            f(file2);
            String message = e.getMessage();
            if (message == null || !message.startsWith("Мир:")) {
                message = "Не удалось прочитать ZIP мира McRegion/Anvil";
            }
            o(str2, false, false, message);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Thread k(Runnable runnable) {
        Thread thread = new Thread(runnable, "MegaCraft-WorldFiles");
        thread.setDaemon(true);
        return thread;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void l(String str, String str2, JSONObject jSONObject) {
        if (this.f || !this.c.isEmpty()) {
            o(str, false, false, "Файловое окно уже открыто");
            return;
        }
        try {
            boolean zEndsWith = str2.endsWith("/save");
            if (zEndsWith) {
                if (!new File(this.b, "world-" + str + ".zip").isFile()) {
                    throw new IOException("Архив не найден");
                }
            }
            Intent intent = new Intent(zEndsWith ? "android.intent.action.CREATE_DOCUMENT" : "android.intent.action.OPEN_DOCUMENT");
            intent.addCategory("android.intent.category.OPENABLE");
            if (zEndsWith) {
                intent.setType("application/zip");
                String strReplaceAll = jSONObject.optString("name", "MegaCraft").replaceAll("[\\p{Cntrl}/\\\\:*?\"<>|]", "_");
                if (strReplaceAll.length() > 80) {
                    strReplaceAll = strReplaceAll.substring(0, 80);
                }
                intent.putExtra("android.intent.extra.TITLE", strReplaceAll + ".zip");
                intent.addFlags(2);
            } else {
                intent.setType("*/*");
                intent.putExtra("android.intent.extra.MIME_TYPES", new String[]{"application/zip", "application/x-zip-compressed", "application/octet-stream"});
                intent.addFlags(1);
            }
            this.c = str;
            this.d = zEndsWith ? "save" : "import";
            this.f39a.startActivityForResult(intent, zEndsWith ? 1004 : 1003);
        } catch (Exception unused) {
            this.c = "";
            this.d = "";
            o(str, false, false, "Не удалось открыть выбор файла");
        }
    }

    private void o(String str, boolean z, boolean z2, String str2) {
        if (s(str)) {
            try {
                g(this.b);
                File file = new File(this.b, "bridge-" + str + ".json");
                File file2 = new File(this.b, "bridge-" + str + ".part");
                byte[] bytes = new JSONObject().put("ok", z).put("cancelled", z2).put("error", str2).toString().getBytes(StandardCharsets.UTF_8);
                FileOutputStream fileOutputStream = new FileOutputStream(file2);
                try {
                    fileOutputStream.write(bytes);
                    fileOutputStream.getFD().sync();
                    fileOutputStream.close();
                    if (file2.renameTo(file)) {
                        return;
                    }
                    file2.delete();
                } catch (Throwable th) {
                    try {
                        fileOutputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } catch (Exception unused) {
            }
        }
    }

    static boolean p(String str, String str2) {
        return "POST".equals(str) && ("/local/worlds/import".equals(str2) || "/local/worlds/save".equals(str2));
    }

    private static boolean q(String str) {
        return (str.isEmpty() || str.length() > 256 || str.startsWith("/") || str.contains("\\") || str.matches("^[A-Za-z]:.*") || Arrays.asList(str.split("/", -1)).contains("..") || str.indexOf(0) >= 0) ? false : true;
    }

    private static boolean s(String str) {
        return str != null && str.matches("[a-f0-9]{32}");
    }

    @Override // java.lang.AutoCloseable
    public synchronized void close() {
        this.f = true;
        ExecutorService executorService = this.e;
        if (executorService != null) {
            executorService.shutdownNow();
        }
    }

    boolean d(int i, int i2, Intent intent) {
        if (i != 1003 && i != 1004) {
            return false;
        }
        final String str = this.c;
        final String str2 = this.d;
        this.c = "";
        this.d = "";
        if (!s(str)) {
            return true;
        }
        final Uri data = intent == null ? null : intent.getData();
        if (i2 != -1 || data == null) {
            o(str, false, true, "");
            return true;
        }
        h(new Runnable() { // from class: com.lituty.megacraftpe.L0
            @Override // java.lang.Runnable
            public final void run() {
                this.f34a.j(str2, str, data);
            }
        }, str);
        return true;
    }

    void m(final String str, String str2) {
        try {
            final JSONObject jSONObject = new JSONObject(str2);
            final String string = jSONObject.getString("id");
            if (!s(string) || str2.length() > 4096) {
                throw new IOException("invalid_request");
            }
            this.f39a.runOnUiThread(new Runnable() { // from class: com.lituty.megacraftpe.M0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f36a.l(string, str, jSONObject);
                }
            });
        } catch (Exception unused) {
            if (s("")) {
                o("", false, false, "Некорректный запрос архива");
            }
        }
    }

    void n(Bundle bundle) {
        String string = bundle.getString("megacraft.worldFileId", "");
        if (s(string)) {
            this.c = string;
            this.d = bundle.getString("megacraft.worldFileOperation", "");
        }
    }

    void r(Bundle bundle) {
        if (s(this.c)) {
            bundle.putString("megacraft.worldFileId", this.c);
            bundle.putString("megacraft.worldFileOperation", this.d);
        }
    }
}
