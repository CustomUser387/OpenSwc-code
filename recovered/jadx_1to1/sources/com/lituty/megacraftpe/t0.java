package com.lituty.megacraftpe;

import java.io.IOException;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class t0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final String f72a;
    final String b;
    final String c;
    final String d;
    final boolean e;
    final boolean f;
    final long g;

    t0(String str) throws JSONException, IOException {
        if (str.length() > 8192) {
            throw new IOException("files.invalid_request");
        }
        JSONObject jSONObject = new JSONObject(str);
        String string = jSONObject.getString("id");
        this.f72a = string;
        if (!string.matches("[a-f0-9]{32}")) {
            throw new IOException("files.invalid_request");
        }
        String string2 = jSONObject.getString("kind");
        boolean zEquals = "import".equals(string2);
        this.e = zEquals;
        if (!zEquals && !"export".equals(string2)) {
            throw new IOException("files.invalid_request");
        }
        String string3 = jSONObject.getString("mime");
        this.d = string3;
        if (string3.length() > 128 || !string3.matches("[A-Za-z0-9!#$&^_.+*%-]+/[A-Za-z0-9!#$&^_.+*%-]+")) {
            throw new IOException("files.invalid_mime");
        }
        this.c = u0.e(jSONObject.getString("name"));
        long j = jSONObject.getLong("bytes");
        this.g = j;
        this.f = !zEquals && jSONObject.optBoolean("downloads");
        if (j < 0 || j > 536870912) {
            throw new IOException("files.storage_limit");
        }
        this.b = str;
    }
}
