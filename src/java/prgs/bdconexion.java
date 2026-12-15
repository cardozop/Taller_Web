package prgs;

import java.sql.Statement;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.swing.JOptionPane;
import java.io.FileInputStream;
import java.util.Properties;
import java.io.FileInputStream;
import java.util.Properties;

public class bdconexion {

    public Statement sentencia;
    public Connection conexion = null;

    public java.sql.Statement st;
    public ResultSet rs;

    public bdconexion() {
    }

    public Connection crearConexion() throws Exception {

    Properties config = new Properties();

    String ruta = System.getProperty("user.home")
            + "/.tallerw-db.properties";

    try (FileInputStream archivo = new FileInputStream(ruta)) {
        config.load(archivo);
    }

    String driver = "com.mysql.cj.jdbc.Driver";
    String url = config.getProperty("db.url");
    String user = config.getProperty("db.user");
    String password = config.getProperty("db.password");

    if (url == null || user == null || password == null) {
        throw new Exception("Falta configurar la conexión a MySQL.");
    }

    Class.forName(driver);

    conexion = DriverManager.getConnection(url, user, password);

    return conexion;
}

    public void cerrarConexion(Connection connection) throws Exception         connection.close();
    }

    public void actualizar(String sql) throws SQLException {
        st = conexion.createStatement();
        st.executeUpdate(sql);
    }

    public ResultSet consultar(String sql) throws SQLException {
        st = conexion.createStatement(
                ResultSet.TYPE_SCROLL_INSENSITIVE,
                ResultSet.CONCUR_READ_ONLY
        );
        rs = st.executeQuery(sql);
        return rs;
    }

    public void listar_datos(String sql) {
        try {
            st = conexion.createStatement();
            rs = st.executeQuery(sql);
        } catch (Exception e) {
            JOptionPane.showMessageDialog(
                    null,
                    "Error al listar datos: " + e
            );
        }
    }
}
