package util;

import java.io.FileInputStream;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.util.Properties;

public class ConexaoBD {
    public static Connection getConexao() throws Exception {
        Properties props = new Properties();
        try (InputStream is = ConexaoBD.class.getClassLoader().getResourceAsStream("db.properties")) {
            if (is != null) props.load(is);
            else try (FileInputStream fis = new FileInputStream("db.properties")) { props.load(fis); }
        }
        return DriverManager.getConnection(
            props.getProperty("db.url"), props.getProperty("db.user"), props.getProperty("db.password"));
    }
}
