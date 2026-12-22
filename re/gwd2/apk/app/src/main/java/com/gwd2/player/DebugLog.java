package com.gwd2.player;

import android.content.Context;

import java.io.File;
import java.io.FileOutputStream;

/** 调试日志：写入应用外部私有目录 files/cloud_log.txt（可用 adb 读取）。 */
public class DebugLog {
    private static File logFile;

    public static void init(Context ctx) {
        try {
            File dir = ctx.getExternalFilesDir(null);
            if (dir != null) {
                if (!dir.exists()) dir.mkdirs();
                logFile = new File(dir, "cloud_log.txt");
                // 每次启动清空
                FileOutputStream fos = new FileOutputStream(logFile, false);
                fos.write(("=== start " + System.currentTimeMillis() + " ===\n").getBytes("UTF-8"));
                fos.close();
            }
        } catch (Throwable ignored) {
        }
    }

    public static synchronized void log(String msg) {
        if (logFile == null) return;
        try {
            String line = System.currentTimeMillis() + " [" + Thread.currentThread().getName() + "] " + msg + "\n";
            FileOutputStream fos = new FileOutputStream(logFile, true);
            fos.write(line.getBytes("UTF-8"));
            fos.close();
        } catch (Throwable ignored) {
        }
    }
}
