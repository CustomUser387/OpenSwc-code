package com.lituty.megacraftpe;

import java.util.Locale;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
abstract class D0 {
    static boolean a(String str, String str2) {
        return ("megacraft.replay_camera".equals(str2) && "1b9db3e21cb4a2b40b0525ed1fc164dce5100648de13a9918a985ed040aa102c".equals(str)) || ("megacraft.modern_vanilla".equals(str2) && "7ab3e25003dcc46e08cb08ecd5b6b7e6af0e920da27694a64dab4590be9c80b7".equals(str)) || (("megacraft.my_statistics".equals(str2) && "4dcce75fc631038b8ab7355a4de08dd3932ea8ef64d192aa365b2c8d20f3b0f2".equals(str)) || ("megacraft.world_exporter".equals(str2) && "c2b337e89e14e17585de7e57c546253b250a4532e2e016880fa10b119c1eddc0".equals(str)));
    }

    static boolean b(String str) {
        String strReplace = str.toLowerCase(Locale.ROOT).replace("_", "");
        return strReplace.contains("megacraft") || strReplace.contains("lituty") || strReplace.contains("officialcommunity");
    }
}
