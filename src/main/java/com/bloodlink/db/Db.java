package com.bloodlink.db;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.Objects;

/**
 * Connection pool cho toàn ứng dụng.
 *
 * Tham số môi trường (có thể đặt trong Run Config hoặc OS):
 *  - BL_DB_URL  (vd: jdbc:sqlserver://localhost;databaseName=bloodlink;encrypt=true;trustServerCertificate=true)
 *  - BL_DB_USER (vd: sa)
 *  - BL_DB_PASS (vd: YourStrong!Passw0rd)
 */
public final class Db {

    private static volatile HikariDataSource ds;

    private Db() {}

    private static HikariDataSource buildDataSource() {
        String url  = envOr("BL_DB_URL",
                "jdbc:sqlserver://localhost;databaseName=bloodlink;encrypt=true;trustServerCertificate=true");
        String user = envOr("BL_DB_USER", "sa");
        String pass = envOr("BL_DB_PASS", "123456789");

        HikariConfig cfg = new HikariConfig();
        cfg.setJdbcUrl(url);
        cfg.setUsername(user);
        cfg.setPassword(pass);

        // SQL Server driver (tự động load, nhưng set rõ để chắc chắn)
        cfg.setDriverClassName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

        // Pool tuning cơ bản (tùy hạ tầng)
        cfg.setMaximumPoolSize(10);
        cfg.setMinimumIdle(2);
        cfg.setConnectionTimeout(15_000); // 15s
        cfg.setIdleTimeout(300_000);      // 5 phút
        cfg.setValidationTimeout(5_000);

        // Query kiểm tra kết nối (SQL Server)
        cfg.setConnectionTestQuery("SELECT 1");

        // Tên pool để debug dễ
        cfg.setPoolName("bloodlink-pool");

        return new HikariDataSource(cfg);
    }

    private static String envOr(String key, String def) {
        String v = System.getenv(key);
        return (v == null || v.isBlank()) ? def : v;
    }

    /** Lấy 1 connection từ pool (đừng quên try-with-resources để tự đóng). */
    public static Connection getConnection() throws SQLException {
        if (ds == null) {
            synchronized (Db.class) {
                if (ds == null) {
                    ds = buildDataSource();
                }
            }
        }
        return ds.getConnection();
    }

    /** Đóng pool khi ứng dụng tắt (gọi từ ContextListener). */
    public static void shutdown() {
        HikariDataSource s = ds;
        ds = null;
        if (s != null) {
            s.close();
        }
    }
}
