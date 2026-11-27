package DBConnect;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnectf {

    private static final String DEFAULT_URL =
            "jdbc:postgresql://ep-cool-boat-be8vfxbt-pooler.c-9.us-east-2.aws.neon.tech:5432/neondb?sslmode=require&channel_binding=require";
    private static final String DEFAULT_USER = "neondb_owner";
    private static final String DEFAULT_PASSWORD = "npg_N4a7uUQkOqDR";

    public static Connection getConnection() {
        String connectionURL = getEnvOrDefault("DB_URL", DEFAULT_URL);
        String user = getEnvOrDefault("DB_USER", DEFAULT_USER);
        String password = getEnvOrDefault("DB_PASSWORD", DEFAULT_PASSWORD);

        try {
            Class.forName("org.postgresql.Driver");
            return DriverManager.getConnection(connectionURL, user, password);
        } catch (ClassNotFoundException e) {
            System.err.println("LOI: Thieu thu vien PostgreSQL JDBC Driver!");
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("LOI: Khong the ket noi PostgreSQL!");
            e.printStackTrace();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    private static String getEnvOrDefault(String key, String defaultValue) {
        String value = System.getenv(key);
        return (value != null && !value.trim().isEmpty()) ? value.trim() : defaultValue;
    }

    public static void main(String[] args) {
        System.out.println("--- Dang kiem tra ket noi... ---");
        Connection conn = getConnection();
        if (conn != null) {
            System.out.println("THANH CONG: Da ket noi toi PostgreSQL!");
        } else {
            System.out.println("THAT BAI: Ket noi tra ve NULL.");
        }
    }
}