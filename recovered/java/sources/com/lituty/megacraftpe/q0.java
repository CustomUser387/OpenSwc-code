package com.lituty.megacraftpe;

import java.io.BufferedInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.security.SecureRandom;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class q0 implements AutoCloseable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Map f66a = new LinkedHashMap();
    private final SecureRandom b = new SecureRandom();
    private ServerSocket c;
    private int d;
    private boolean e;

    q0() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public void d(ServerSocket serverSocket) {
        while (!serverSocket.isClosed()) {
            try {
                Socket socketAccept = serverSocket.accept();
                try {
                    i(socketAccept, serverSocket.getLocalPort());
                    if (socketAccept != null) {
                        socketAccept.close();
                    }
                } catch (Throwable th) {
                    if (socketAccept != null) {
                        try {
                            socketAccept.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            } catch (IOException unused) {
            }
        }
    }

    static boolean c(String str) {
        if (str == null || str.length() > 256) {
            return false;
        }
        try {
            URI uri = new URI(str);
            return "http".equals(uri.getScheme()) && "127.0.0.1".equals(uri.getHost()) && uri.getPort() > 0 && uri.getPort() <= 65535 && uri.getRawUserInfo() == null && uri.getRawQuery() == null && uri.getRawFragment() == null && uri.getRawPath().matches("/megacraft/mod-error/[0-9a-f]{32}\\.txt");
        } catch (Exception unused) {
            return false;
        }
    }

    private static String e(BufferedInputStream bufferedInputStream, int[] iArr) throws IOException {
        StringBuilder sb = new StringBuilder();
        while (true) {
            int i = iArr[0];
            iArr[0] = i - 1;
            if (i <= 0) {
                throw new IOException("HTTP headers too large");
            }
            int i2 = bufferedInputStream.read();
            if (i2 < 0) {
                return null;
            }
            if (i2 == 10) {
                return sb.toString();
            }
            if (i2 != 13) {
                if ((i2 < 32 && i2 != 9) || i2 > 126 || sb.length() >= 2048) {
                    throw new IOException("invalid HTTP header");
                }
                sb.append((char) i2);
            }
        }
    }

    private static void g(Socket socket, int i, String str, boolean z) throws IOException {
        h(socket, i, (str + "\n").getBytes(StandardCharsets.UTF_8), z);
    }

    private static void h(Socket socket, int i, byte[] bArr, boolean z) throws IOException {
        String str;
        if (i == 200) {
            str = "OK";
        } else if (i == 400) {
            str = "Bad Request";
        } else if (i == 403) {
            str = "Forbidden";
        } else {
            str = i == 404 ? "Not Found" : "Method Not Allowed";
        }
        String str2 = "HTTP/1.1 " + i + " " + str + "\r\nContent-Type: text/plain; charset=utf-8\r\nContent-Length: " + bArr.length + "\r\nCache-Control: no-store\r\nX-Content-Type-Options: nosniff\r\nContent-Security-Policy: default-src 'none'\r\nConnection: close\r\n\r\n";
        OutputStream outputStream = socket.getOutputStream();
        outputStream.write(str2.getBytes(StandardCharsets.US_ASCII));
        if (!z) {
            outputStream.write(bArr);
        }
        outputStream.flush();
    }

    private void i(Socket socket, int i) throws IOException {
        byte[] bArr;
        socket.setSoTimeout(1500);
        BufferedInputStream bufferedInputStream = new BufferedInputStream(socket.getInputStream());
        int[] iArr = {8192};
        String strE = e(bufferedInputStream, iArr);
        if (strE == null) {
            return;
        }
        String[] strArrSplit = strE.split(" ", -1);
        if (strArrSplit.length != 3 || (!strArrSplit[2].equals("HTTP/1.1") && !strArrSplit[2].equals("HTTP/1.0"))) {
            g(socket, 400, "Bad request", false);
            return;
        }
        boolean zEquals = strArrSplit[0].equals("HEAD");
        if (!strArrSplit[0].equals("GET") && !zEquals) {
            g(socket, 405, "GET or HEAD required", false);
            return;
        }
        String strTrim = null;
        while (true) {
            String strE2 = e(bufferedInputStream, iArr);
            if (strE2 == null) {
                return;
            }
            if (strE2.isEmpty()) {
                if (!("127.0.0.1:" + i).equals(strTrim)) {
                    g(socket, 403, "Local report host required", zEquals);
                    return;
                }
                synchronized (this) {
                    bArr = (byte[]) this.f66a.get(strArrSplit[1]);
                }
                if (bArr == null) {
                    g(socket, 404, "Report is no longer available", zEquals);
                    return;
                } else {
                    h(socket, 200, bArr, zEquals);
                    return;
                }
            }
            int iIndexOf = strE2.indexOf(58);
            if (iIndexOf <= 0) {
                g(socket, 400, "Bad header", zEquals);
                return;
            } else if (strE2.substring(0, iIndexOf).equalsIgnoreCase("Host")) {
                if (strTrim != null) {
                    g(socket, 400, "Duplicate host", zEquals);
                    return;
                }
                strTrim = strE2.substring(iIndexOf + 1).trim();
            }
        }
    }

    @Override // java.lang.AutoCloseable
    public synchronized void close() {
        this.e = true;
        this.f66a.clear();
        this.d = 0;
        ServerSocket serverSocket = this.c;
        if (serverSocket != null) {
            try {
                serverSocket.close();
            } catch (IOException unused) {
            }
        }
        this.c = null;
    }

    synchronized String f(byte[] bArr) {
        String string;
        try {
            if (this.e) {
                throw new IOException("report viewer closed");
            }
            if (bArr == null || bArr.length == 0 || bArr.length > 65536) {
                throw new IOException("invalid report size");
            }
            if (this.c == null) {
                final ServerSocket serverSocket = new ServerSocket();
                try {
                    serverSocket.bind(new InetSocketAddress(InetAddress.getByName("127.0.0.1"), 0), 8);
                    this.c = serverSocket;
                    Thread thread = new Thread(new Runnable() { // from class: com.lituty.megacraftpe.p0
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f65a.d(serverSocket);
                        }
                    }, "MegaCraft mod reports");
                    thread.setDaemon(true);
                    thread.start();
                } catch (IOException e) {
                    serverSocket.close();
                    throw e;
                }
            }
            while (true) {
                if (this.f66a.size() < 32 && this.d + bArr.length <= 1048576) {
                    break;
                }
                this.d -= ((byte[]) this.f66a.remove((String) this.f66a.keySet().iterator().next())).length;
            }
            byte[] bArr2 = new byte[16];
            this.b.nextBytes(bArr2);
            StringBuilder sb = new StringBuilder("/megacraft/mod-error/");
            char[] charArray = "0123456789abcdef".toCharArray();
            for (int i = 0; i < 16; i++) {
                byte b = bArr2[i];
                sb.append(charArray[(b & 255) >>> 4]);
                sb.append(charArray[b & 15]);
            }
            sb.append(".txt");
            string = sb.toString();
            byte[] bArrCopyOf = Arrays.copyOf(bArr, bArr.length);
            this.f66a.put(string, bArrCopyOf);
            this.d += bArrCopyOf.length;
        } catch (Throwable th) {
            throw th;
        }
        return "http://127.0.0.1:" + this.c.getLocalPort() + string;
    }
}
