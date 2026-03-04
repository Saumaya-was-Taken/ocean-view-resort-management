package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    // Static instance of the class (Singleton)
    private static DBConnection instance;
    private Connection connection;

    // Database credentials
    private String url = "jdbc:mysql://localhost:3306/ocean_view_resort";
    private String username = "root";
    private String password = "";

    // Private constructor to prevent instantiation from other classes
    private DBConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            this.connection = DriverManager.getConnection(url, username, password);
        } catch (ClassNotFoundException e) {
            System.out.println("Database Driver not found: " + e.getMessage());
        }
    }

    // Public method to provide the global point of access
    public static DBConnection getInstance() throws SQLException {
        if (instance == null) {
            instance = new DBConnection();
        } else if (instance.getConnection().isClosed()) {
            instance = new DBConnection();
        }
        return instance;
    }

    public Connection getConnection() {
        return connection;
    }
}