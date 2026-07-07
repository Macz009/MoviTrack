package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import modelo.Cliente;

public class ClienteDAO {

    Conexion conexion = new Conexion();

    public ArrayList<Cliente> listarClientes() {

        ArrayList<Cliente> lista = new ArrayList<>();

        String sql = "SELECT * FROM cliente ORDER BY id_cliente";

        try {
            Connection con = conexion.conectar();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Cliente c = new Cliente();

                c.setIdCliente(rs.getInt("id_cliente"));
                c.setNombre(rs.getString("nombre"));
                c.setCorreo(rs.getString("correo"));
                c.setTelefono(rs.getString("telefono"));
                c.setEstado(rs.getString("estado"));

                lista.add(c);
            }

        } catch (Exception e) {
            System.out.println("Error al listar clientes: " + e.getMessage());
        }

        return lista;
    }

    public boolean registrarCliente(Cliente cliente) {

        String sql = "INSERT INTO cliente(nombre, correo, telefono, estado) VALUES (?, ?, ?, ?)";

        try {
            Connection con = conexion.conectar();
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, cliente.getNombre());
            ps.setString(2, cliente.getCorreo());
            ps.setString(3, cliente.getTelefono());
            ps.setString(4, cliente.getEstado());

            ps.executeUpdate();

            return true;

        } catch (Exception e) {
            System.out.println("Error al registrar cliente: " + e.getMessage());
            return false;
        }
    }

    public Cliente buscarClientePorId(int id) {

        Cliente cliente = new Cliente();

        String sql = "SELECT * FROM cliente WHERE id_cliente = ?";

        try {
            Connection con = conexion.conectar();
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                cliente.setIdCliente(rs.getInt("id_cliente"));
                cliente.setNombre(rs.getString("nombre"));
                cliente.setCorreo(rs.getString("correo"));
                cliente.setTelefono(rs.getString("telefono"));
                cliente.setEstado(rs.getString("estado"));
            }

        } catch (Exception e) {
            System.out.println("Error al buscar cliente: " + e.getMessage());
        }

        return cliente;
    }

    public boolean actualizarCliente(Cliente cliente) {

        String sql = "UPDATE cliente SET nombre = ?, correo = ?, telefono = ?, estado = ? WHERE id_cliente = ?";

        try {
            Connection con = conexion.conectar();
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, cliente.getNombre());
            ps.setString(2, cliente.getCorreo());
            ps.setString(3, cliente.getTelefono());
            ps.setString(4, cliente.getEstado());
            ps.setInt(5, cliente.getIdCliente());

            ps.executeUpdate();

            return true;

        } catch (Exception e) {
            System.out.println("Error al actualizar cliente: " + e.getMessage());
            return false;
        }
    }
public boolean eliminarCliente(int id) {

    String sql = "DELETE FROM cliente WHERE id_cliente = ?";

    try {
        Connection con = conexion.conectar();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);

        int filas = ps.executeUpdate();

        System.out.println("Filas eliminadas: " + filas);

        return filas > 0;

    } catch (Exception e) {
        System.out.println("Error al eliminar cliente: " + e.getMessage());
        return false;
    }
    }
public int contarClientes() {

    int total = 0;

    String sql = "SELECT COUNT(*) FROM cliente";

    try {
        Connection con = conexion.conectar();
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            total = rs.getInt(1);
        }

    } catch (Exception e) {
        System.out.println("Error al contar clientes: " + e.getMessage());
    }

    return total;
}
}
