package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import modelo.Pedido;

public class PedidoDAO {

    Conexion conexion = new Conexion();

    public int contarPedidosEnProgreso() {

        int total = 0;

        String sql = "SELECT COUNT(*) FROM pedido WHERE estado = 'En progreso'";

        try {
            Connection con = conexion.conectar();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                total = rs.getInt(1);
            }

        } catch (Exception e) {
            System.out.println("Error: " + e.getMessage());
        }

        return total;
    }

    public int contarPedidosCompletados() {

        int total = 0;

        String sql = "SELECT COUNT(*) FROM pedido WHERE estado = 'Completado'";

        try {
            Connection con = conexion.conectar();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                total = rs.getInt(1);
            }

        } catch (Exception e) {
            System.out.println("Error: " + e.getMessage());
        }

        return total;
    }

    public ArrayList<Pedido> listarPedidos() {

        ArrayList<Pedido> lista = new ArrayList<>();

        String sql = "SELECT * FROM pedido ORDER BY id_pedido";

        try {

            Connection con = conexion.conectar();

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Pedido p = new Pedido();

                p.setIdPedido(rs.getInt("id_pedido"));
                p.setCliente(rs.getString("cliente"));
                p.setDireccionEntrega(rs.getString("direccion_entrega"));
                p.setProducto(rs.getString("producto"));
                p.setLote(rs.getString("lote"));
                p.setTemperaturaMin(rs.getDouble("temperatura_min"));
                p.setTemperaturaMax(rs.getDouble("temperatura_max"));
                p.setConductor(rs.getString("conductor"));
                p.setIdRepartidor(rs.getInt("id_repartidor"));
                p.setEstado(rs.getString("estado"));

                lista.add(p);
            }

        } catch (Exception e) {

            System.out.println("Error al listar pedidos: " + e.getMessage());

        }

        return lista;
    }
    public boolean registrarPedido(Pedido pedido) {

    String sql = "INSERT INTO pedido "
        + "(cliente, direccion_entrega, producto, lote, temperatura_min, "
        + "temperatura_max, conductor, estado, id_repartidor) "
        + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

    try {
        Connection con = conexion.conectar();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, pedido.getCliente());
        ps.setString(2, pedido.getDireccionEntrega());
        ps.setString(3, pedido.getProducto());
        ps.setString(4, pedido.getLote());
        ps.setDouble(5, pedido.getTemperaturaMin());
        ps.setDouble(6, pedido.getTemperaturaMax());
        ps.setString(7, pedido.getConductor());
        ps.setString(8, pedido.getEstado());
        ps.setInt(9, pedido.getIdRepartidor());

        ps.executeUpdate();

        return true;

    } catch (Exception e) {
        System.out.println("Error al registrar pedido: " + e.getMessage());
        return false;
    }
}
    public boolean eliminarPedido(int id) {

    String sql = "DELETE FROM pedido WHERE id_pedido = ?";

    try {
        Connection con = conexion.conectar();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);

        ps.executeUpdate();

        return true;

    } catch (Exception e) {
        System.out.println("Error al eliminar pedido: " + e.getMessage());
        return false;
    }
}
    public Pedido buscarPedidoPorId(int id) {

    Pedido pedido = new Pedido();

    String sql = "SELECT * FROM pedido WHERE id_pedido = ?";

    try {
        Connection con = conexion.conectar();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            pedido.setIdPedido(rs.getInt("id_pedido"));
            pedido.setCliente(rs.getString("cliente"));
            pedido.setDireccionEntrega(rs.getString("direccion_entrega"));
            pedido.setProducto(rs.getString("producto"));
            pedido.setLote(rs.getString("lote"));
            pedido.setTemperaturaMin(rs.getDouble("temperatura_min"));
            pedido.setTemperaturaMax(rs.getDouble("temperatura_max"));
            pedido.setConductor(rs.getString("conductor"));
            pedido.setIdRepartidor(rs.getInt("id_repartidor"));
            pedido.setEstado(rs.getString("estado"));
        }

    } catch (Exception e) {
        System.out.println("Error al buscar pedido: " + e.getMessage());
    }

    return pedido;
}

public boolean actualizarPedido(Pedido pedido) {

   String sql = "UPDATE pedido SET "
        + "cliente=?, direccion_entrega=?, producto=?, lote=?, "
        + "temperatura_min=?, temperatura_max=?, conductor=?, "
        + "estado=?, id_repartidor=? "
        + "WHERE id_pedido=?";
   
    try {
        Connection con = conexion.conectar();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, pedido.getCliente());
        ps.setString(2, pedido.getDireccionEntrega());
        ps.setString(3, pedido.getProducto());
        ps.setString(4, pedido.getLote());
        ps.setDouble(5, pedido.getTemperaturaMin());
        ps.setDouble(6, pedido.getTemperaturaMax());
        ps.setString(7, pedido.getConductor());
        ps.setString(8, pedido.getEstado());
        ps.setInt(9, pedido.getIdRepartidor());
        ps.setInt(10, pedido.getIdPedido());

        ps.executeUpdate();

        return true;

    } catch (Exception e) {
        System.out.println("Error al actualizar pedido: " + e.getMessage());
        return false;
    }
}
public int contarIncidencias() {

    int total = 0;

    String sql = "SELECT COUNT(*) FROM pedido WHERE estado = 'Incidencia'";

    try {

        Connection con = conexion.conectar();

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            total = rs.getInt(1);
        }

    } catch (Exception e) {

        System.out.println("Error al contar incidencias: " + e.getMessage());

    }

    return total;
}
public boolean tienePedidoActivo(
        int idRepartidor,
        int idPedidoExcluir
) {

    String sql = "SELECT COUNT(*) "
            + "FROM pedido "
            + "WHERE id_repartidor = ? "
            + "AND estado = 'En progreso' "
            + "AND id_pedido <> ?";

    try (
            Connection con = conexion.conectar();
            PreparedStatement ps = con.prepareStatement(sql)
    ) {

        ps.setInt(1, idRepartidor);
        ps.setInt(2, idPedidoExcluir);

        try (ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        }

    } catch (Exception e) {

        System.out.println(
                "Error al validar pedido activo: "
                + e.getMessage()
        );
    }

    return false;
}
public ArrayList<Pedido> listarPedidosEnProgreso() {

    ArrayList<Pedido> lista = new ArrayList<>();

    String sql = "SELECT * "
            + "FROM pedido "
            + "WHERE estado = 'En progreso' "
            + "ORDER BY id_pedido DESC "
            + "LIMIT 5";

    try (
            Connection con = conexion.conectar();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
    ) {

        while (rs.next()) {

            Pedido pedido = new Pedido();

            pedido.setIdPedido(
                    rs.getInt("id_pedido")
            );

            pedido.setCliente(
                    rs.getString("cliente")
            );

            pedido.setDireccionEntrega(
                    rs.getString("direccion_entrega")
            );

            pedido.setProducto(
                    rs.getString("producto")
            );

            pedido.setLote(
                    rs.getString("lote")
            );

            pedido.setTemperaturaMin(
                    rs.getDouble("temperatura_min")
            );

            pedido.setTemperaturaMax(
                    rs.getDouble("temperatura_max")
            );

            pedido.setConductor(
                    rs.getString("conductor")
            );

            pedido.setEstado(
                    rs.getString("estado")
            );

            pedido.setIdRepartidor(
                    rs.getInt("id_repartidor")
            );

            lista.add(pedido);
        }

    } catch (Exception e) {

        System.out.println(
                "Error al listar pedidos en progreso: "
                + e.getMessage()
        );
    }

    return lista;
}
public int contarTodosLosPedidos() {

    int total = 0;

    String sql = "SELECT COUNT(*) FROM pedido";

    try (
            Connection con = conexion.conectar();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
    ) {

        if (rs.next()) {
            total = rs.getInt(1);
        }

    } catch (Exception e) {

        System.out.println(
                "Error al contar todos los pedidos: "
                + e.getMessage()
        );
    }

    return total;
}

public int contarPedidosCancelados() {

    int total = 0;

    String sql = "SELECT COUNT(*) "
            + "FROM pedido "
            + "WHERE estado = 'Cancelado'";

    try (
            Connection con = conexion.conectar();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
    ) {

        if (rs.next()) {
            total = rs.getInt(1);
        }

    } catch (Exception e) {

        System.out.println(
                "Error al contar pedidos cancelados: "
                + e.getMessage()
        );
    }

    return total;
}
}
