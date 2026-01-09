package DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
	private static final String jdbcURL = "jdbc:mysql://localhost:3306/dbthethao?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String jdbcUsername = "root";
    private static final String jdbcPassword = "Chuvantai26082005@#";

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }
}
