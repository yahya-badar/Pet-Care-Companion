package db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Manages MySQL database connections for PetCareDB.
 * Change URL, USER, and PASS below to match your MySQL setup.
 */
public class DatabaseConnection {

    private static final String URL  = "jdbc:mysql://localhost:3306/PetCareDB";
    private static final String USER = "petcare";
    private static final String PASS = "petpass";

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
