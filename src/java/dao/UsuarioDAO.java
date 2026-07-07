package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import modelo.Usuario;

public class UsuarioDAO {

    Conexion conexion = new Conexion();

    public Usuario validarLogin(String correo, String clave) {

        Usuario usuario = null;

        String sql = "SELECT * FROM usuario WHERE correo = ? AND clave = ?";

        try {
            Connection con = conexion.conectar();
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, correo);
            ps.setString(2, clave);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                usuario = new Usuario();

                usuario.setIdUsuario(rs.getInt("id_usuario"));
                usuario.setCorreo(rs.getString("correo"));
                usuario.setClave(rs.getString("clave"));
                usuario.setNombre(rs.getString("nombre"));
                usuario.setRol(rs.getString("rol"));
            }

        } catch (Exception e) {
            System.out.println("Error al validar usuario: " + e.getMessage());
        }

        return usuario;
    }
}
