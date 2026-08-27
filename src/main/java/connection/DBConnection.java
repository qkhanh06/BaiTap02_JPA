package connection;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private final String serverName = "localhost";
    private final String portNumber = "1433";
    private final String dbName = "ServletCRUDMVC";

    private final String userID = "sa";
    private final String password = "722006";

    public Connection getConnection() throws Exception {

        String url =
                "jdbc:sqlserver://"
                + serverName
                + ":"
                + portNumber
                + ";databaseName="
                + dbName
                + ";encrypt=true"
                + ";trustServerCertificate=true"
                + ";loginTimeout=5";

        Class.forName(
                "com.microsoft.sqlserver.jdbc.SQLServerDriver");

        return DriverManager.getConnection(
                url,
                userID,
                password);
    }
}
