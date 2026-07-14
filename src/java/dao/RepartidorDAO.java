package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import modelo.Repartidor;

public class RepartidorDAO {

    private final Conexion conexion = new Conexion();

    public ArrayList<Repartidor> listarRepartidores() {

        ArrayList<Repartidor> lista = new ArrayList<>();

        String sql = "SELECT r.*, "
                + "p.id_pedido AS id_pedido_actual, "
                + "p.cliente AS cliente_pedido_actual "
                + "FROM repartidores r "
                + "LEFT JOIN LATERAL ( "
                + "    SELECT id_pedido, cliente "
                + "    FROM pedido "
                + "    WHERE id_repartidor = r.id_repartidor "
                + "      AND estado = 'En progreso' "
                + "    ORDER BY id_pedido DESC "
                + "    LIMIT 1 "
                + ") p ON TRUE "
                + "ORDER BY r.id_repartidor";

        try (
                Connection con = conexion.conectar();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()
        ) {

            while (rs.next()) {

                Repartidor repartidor = new Repartidor();

                repartidor.setIdRepartidor(
                        rs.getInt("id_repartidor")
                );

                repartidor.setDni(
                        rs.getString("dni")
                );

                repartidor.setNombres(
                        rs.getString("nombres")
                );

                repartidor.setLicencia(
                        rs.getString("licencia")
                );

                repartidor.setTelefono(
                        rs.getString("telefono")
                );

                repartidor.setUnidad(
                        rs.getString("unidad")
                );

                repartidor.setEstado(
                        rs.getString("estado")
                );

                repartidor.setUltimaActualizacion(
                        rs.getTimestamp("ultima_actualizacion")
                );

                repartidor.setIdPedidoActual(
                        rs.getInt("id_pedido_actual")
                );

                repartidor.setClientePedidoActual(
                        rs.getString("cliente_pedido_actual")
                );

                lista.add(repartidor);
            }

        } catch (Exception e) {

            System.out.println(
                    "Error al listar repartidores: "
                    + e.getMessage()
            );
        }

        return lista;
    }

    public ArrayList<Repartidor> listarDisponibles() {

        ArrayList<Repartidor> lista = new ArrayList<>();

        String sql = "SELECT * "
                + "FROM repartidores "
                + "WHERE estado = 'Disponible' "
                + "ORDER BY nombres";

        try (
                Connection con = conexion.conectar();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()
        ) {

            while (rs.next()) {

                Repartidor repartidor = new Repartidor();

                repartidor.setIdRepartidor(
                        rs.getInt("id_repartidor")
                );

                repartidor.setDni(
                        rs.getString("dni")
                );

                repartidor.setNombres(
                        rs.getString("nombres")
                );

                repartidor.setLicencia(
                        rs.getString("licencia")
                );

                repartidor.setTelefono(
                        rs.getString("telefono")
                );

                repartidor.setUnidad(
                        rs.getString("unidad")
                );

                repartidor.setEstado(
                        rs.getString("estado")
                );

                repartidor.setUltimaActualizacion(
                        rs.getTimestamp("ultima_actualizacion")
                );

                lista.add(repartidor);
            }

        } catch (Exception e) {

            System.out.println(
                    "Error al listar repartidores disponibles: "
                    + e.getMessage()
            );
        }

        return lista;
    }

    public boolean registrarRepartidor(
            Repartidor repartidor
    ) {

        String sql = "INSERT INTO repartidores "
                + "(dni, nombres, licencia, telefono, unidad, estado) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (
                Connection con = conexion.conectar();
                PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(
                    1,
                    repartidor.getDni()
            );

            ps.setString(
                    2,
                    repartidor.getNombres()
            );

            ps.setString(
                    3,
                    repartidor.getLicencia()
            );

            ps.setString(
                    4,
                    repartidor.getTelefono()
            );

            ps.setString(
                    5,
                    repartidor.getUnidad()
            );

            ps.setString(
                    6,
                    repartidor.getEstado()
            );

            int filas = ps.executeUpdate();

            return filas > 0;

        } catch (Exception e) {

            System.out.println(
                    "Error al registrar repartidor: "
                    + e.getMessage()
            );

            return false;
        }
    }

    public Repartidor buscarRepartidorPorId(
            int id
    ) {

        Repartidor repartidor = null;

        String sql = "SELECT * "
                + "FROM repartidores "
                + "WHERE id_repartidor = ?";

        try (
                Connection con = conexion.conectar();
                PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    repartidor = new Repartidor();

                    repartidor.setIdRepartidor(
                            rs.getInt("id_repartidor")
                    );

                    repartidor.setDni(
                            rs.getString("dni")
                    );

                    repartidor.setNombres(
                            rs.getString("nombres")
                    );

                    repartidor.setLicencia(
                            rs.getString("licencia")
                    );

                    repartidor.setTelefono(
                            rs.getString("telefono")
                    );

                    repartidor.setUnidad(
                            rs.getString("unidad")
                    );

                    repartidor.setEstado(
                            rs.getString("estado")
                    );

                    repartidor.setUltimaActualizacion(
                            rs.getTimestamp("ultima_actualizacion")
                    );
                }
            }

        } catch (Exception e) {

            System.out.println(
                    "Error al buscar repartidor: "
                    + e.getMessage()
            );
        }

        return repartidor;
    }

    public boolean actualizarRepartidor(
            Repartidor repartidor
    ) {

        String sql = "UPDATE repartidores SET "
                + "dni = ?, "
                + "nombres = ?, "
                + "licencia = ?, "
                + "telefono = ?, "
                + "unidad = ?, "
                + "estado = ?, "
                + "ultima_actualizacion = CURRENT_TIMESTAMP "
                + "WHERE id_repartidor = ?";

        try (
                Connection con = conexion.conectar();
                PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(
                    1,
                    repartidor.getDni()
            );

            ps.setString(
                    2,
                    repartidor.getNombres()
            );

            ps.setString(
                    3,
                    repartidor.getLicencia()
            );

            ps.setString(
                    4,
                    repartidor.getTelefono()
            );

            ps.setString(
                    5,
                    repartidor.getUnidad()
            );

            ps.setString(
                    6,
                    repartidor.getEstado()
            );

            ps.setInt(
                    7,
                    repartidor.getIdRepartidor()
            );

            int filas = ps.executeUpdate();

            return filas > 0;

        } catch (Exception e) {

            System.out.println(
                    "Error al actualizar repartidor: "
                    + e.getMessage()
            );

            return false;
        }
    }

    public boolean eliminarRepartidor(
            int id
    ) {

        String sql = "DELETE FROM repartidores "
                + "WHERE id_repartidor = ?";

        try (
                Connection con = conexion.conectar();
                PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, id);

            int filas = ps.executeUpdate();

            System.out.println(
                    "Repartidores eliminados: "
                    + filas
            );

            return filas > 0;

        } catch (Exception e) {

            System.out.println(
                    "Error al eliminar repartidor: "
                    + e.getMessage()
            );

            return false;
        }
    }

    public int contarRepartidores() {

        int total = 0;

        String sql = "SELECT COUNT(*) "
                + "FROM repartidores";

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
                    "Error al contar repartidores: "
                    + e.getMessage()
            );
        }

        return total;
    }

    public int contarPorEstado(
            String estado
    ) {

        int total = 0;

        String sql = "SELECT COUNT(*) "
                + "FROM repartidores "
                + "WHERE estado = ?";

        try (
                Connection con = conexion.conectar();
                PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(1, estado);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    total = rs.getInt(1);
                }
            }

        } catch (Exception e) {

            System.out.println(
                    "Error al contar repartidores por estado: "
                    + e.getMessage()
            );
        }

        return total;
    }

    public boolean actualizarEstado(
            int idRepartidor,
            String estado
    ) {

        String sql = "UPDATE repartidores "
                + "SET estado = ?, "
                + "ultima_actualizacion = CURRENT_TIMESTAMP "
                + "WHERE id_repartidor = ?";

        try (
                Connection con = conexion.conectar();
                PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(
                    1,
                    estado
            );

            ps.setInt(
                    2,
                    idRepartidor
            );

            int filas = ps.executeUpdate();

            System.out.println(
                    "Estado del repartidor actualizado. Filas: "
                    + filas
            );

            return filas > 0;

        } catch (Exception e) {

            System.out.println(
                    "Error al actualizar estado del repartidor: "
                    + e.getMessage()
            );

            return false;
        }
    }
}