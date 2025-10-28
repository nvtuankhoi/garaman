package DAO;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public abstract class DAO {
    private static String URL;
    private static String USERNAME;
    private static String PASSWORD;

    static {
        Properties props = new Properties();
        try (InputStream in = DAO.class.getClassLoader().getResourceAsStream("db.properties")) {
            if (in == null) {
                throw new RuntimeException("db.properties not found in classpath");
            }
            props.load(in);
            String driver = props.getProperty("jdbc.driver");
            URL = props.getProperty("jdbc.url");
            USERNAME = props.getProperty("jdbc.username");
            PASSWORD = props.getProperty("jdbc.password");
            if (driver != null && !driver.isEmpty()) {
                Class.forName(driver);
            }
        } catch (IOException | ClassNotFoundException e) {
            throw new RuntimeException("Failed to initialize JDBC", e);
        }
    }

    protected Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }
}

