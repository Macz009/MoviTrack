package controlador;

import dao.PedidoDAO;
import dao.RepartidorDAO;
import java.io.IOException;
import java.util.ArrayList;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Pedido;
import modelo.Repartidor;

@WebServlet(name = "PedidoServlet", urlPatterns = {"/PedidoServlet"})
public class PedidoServlet extends HttpServlet {

    private final PedidoDAO pedidoDAO = new PedidoDAO();
    private final RepartidorDAO repartidorDAO = new RepartidorDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        String accion = request.getParameter("accion");

        try {

            if ("editar".equals(accion)) {

                int idPedido = Integer.parseInt(
                        request.getParameter("id")
                );

                Pedido pedido =
                        pedidoDAO.buscarPedidoPorId(idPedido);

                ArrayList<Repartidor> repartidores =
                        repartidorDAO.listarRepartidores();

                request.setAttribute("pedido", pedido);
                request.setAttribute("repartidores", repartidores);

                request.getRequestDispatcher("editarPedido.jsp")
                        .forward(request, response);

            } else if ("eliminar".equals(accion)) {

                int idPedido = Integer.parseInt(
                        request.getParameter("id")
                );

                Pedido pedido =
                        pedidoDAO.buscarPedidoPorId(idPedido);

                boolean eliminado =
                        pedidoDAO.eliminarPedido(idPedido);

                if (eliminado
                        && pedido != null
                        && pedido.getIdRepartidor() > 0) {

                    /*
                     * Solo se libera al repartidor si ya no tiene
                     * otro pedido activo.
                     */
                    boolean tieneOtroPedidoActivo =
                            pedidoDAO.tienePedidoActivo(
                                    pedido.getIdRepartidor(),
                                    0
                            );

                    if (!tieneOtroPedidoActivo) {

                        repartidorDAO.actualizarEstado(
                                pedido.getIdRepartidor(),
                                "Disponible"
                        );
                    }
                }

                response.sendRedirect(
                        "PedidoServlet?mensaje=eliminado"
                );

            } else {

                cargarPaginaPedidos(request, response);
            }

        } catch (NumberFormatException e) {

            System.out.println(
                    "Error en el identificador del pedido: "
                    + e.getMessage()
            );

            response.sendRedirect("PedidoServlet");

        } catch (Exception e) {

            System.out.println(
                    "Error al cargar pedidos: "
                    + e.getMessage()
            );

            response.sendRedirect("PedidoServlet");
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String accion = request.getParameter("accion");

        try {

            if ("actualizar".equals(accion)) {

                actualizarPedido(request, response);

            } else {

                registrarPedido(request, response);
            }

        } catch (NumberFormatException e) {

            System.out.println(
                    "Error en los datos numéricos del pedido: "
                    + e.getMessage()
            );

            response.sendRedirect(
                    "PedidoServlet?error=datosInvalidos"
            );

        } catch (Exception e) {

            System.out.println(
                    "Error al procesar el pedido: "
                    + e.getMessage()
            );

            response.sendRedirect(
                    "PedidoServlet?error=proceso"
            );
        }
    }

    private void registrarPedido(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws IOException {

        Pedido pedido = construirPedido(request);

        pedido.setEstado("En progreso");

        boolean repartidorOcupado =
                pedidoDAO.tienePedidoActivo(
                        pedido.getIdRepartidor(),
                        0
                );

        if (repartidorOcupado) {

            response.sendRedirect(
                    "PedidoServlet?error=repartidorOcupado"
            );

            return;
        }

        boolean registrado =
                pedidoDAO.registrarPedido(pedido);

        if (registrado) {

            repartidorDAO.actualizarEstado(
                    pedido.getIdRepartidor(),
                    "En ruta"
            );

            response.sendRedirect(
                    "PedidoServlet?mensaje=registrado"
            );

        } else {

            response.sendRedirect(
                    "PedidoServlet?error=registro"
            );
        }
    }

    private void actualizarPedido(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws IOException {

        int idPedido = Integer.parseInt(
                request.getParameter("id")
        );

        Pedido pedidoAnterior =
                pedidoDAO.buscarPedidoPorId(idPedido);

        Pedido pedidoActualizado =
                construirPedido(request);

        pedidoActualizado.setIdPedido(idPedido);

        String estado = request.getParameter("estado");

        if (estado == null || estado.trim().isEmpty()) {
            estado = "En progreso";
        }

        pedidoActualizado.setEstado(estado);

        /*
         * Si el pedido continuará en progreso,
         * validamos que el repartidor no tenga otro pedido activo.
         */
        if ("En progreso".equalsIgnoreCase(estado)) {

            boolean repartidorOcupado =
                    pedidoDAO.tienePedidoActivo(
                            pedidoActualizado.getIdRepartidor(),
                            idPedido
                    );

            if (repartidorOcupado) {

                response.sendRedirect(
                        "PedidoServlet?accion=editar&id="
                        + idPedido
                        + "&error=repartidorOcupado"
                );

                return;
            }
        }

        boolean actualizado =
                pedidoDAO.actualizarPedido(pedidoActualizado);

        if (!actualizado) {

            response.sendRedirect(
                    "PedidoServlet?accion=editar&id="
                    + idPedido
                    + "&error=actualizacion"
            );

            return;
        }

        /*
         * Si se cambió de repartidor, se revisa si el anterior
         * puede volver a Disponible.
         */
        if (pedidoAnterior != null
                && pedidoAnterior.getIdRepartidor() > 0
                && pedidoAnterior.getIdRepartidor()
                != pedidoActualizado.getIdRepartidor()) {

            boolean anteriorTieneOtroActivo =
                    pedidoDAO.tienePedidoActivo(
                            pedidoAnterior.getIdRepartidor(),
                            idPedido
                    );

            if (!anteriorTieneOtroActivo) {

                repartidorDAO.actualizarEstado(
                        pedidoAnterior.getIdRepartidor(),
                        "Disponible"
                );
            }
        }

        /*
         * Actualizamos el estado del repartidor asignado
         * según el estado actual del pedido.
         */
        if ("Completado".equalsIgnoreCase(estado)
                || "Cancelado".equalsIgnoreCase(estado)) {

            boolean tieneOtroPedidoActivo =
                    pedidoDAO.tienePedidoActivo(
                            pedidoActualizado.getIdRepartidor(),
                            idPedido
                    );

            if (!tieneOtroPedidoActivo) {

                repartidorDAO.actualizarEstado(
                        pedidoActualizado.getIdRepartidor(),
                        "Disponible"
                );
            }

        } else if ("Incidencia".equalsIgnoreCase(estado)) {

            repartidorDAO.actualizarEstado(
                    pedidoActualizado.getIdRepartidor(),
                    "Incidencia"
            );

        } else {

            repartidorDAO.actualizarEstado(
                    pedidoActualizado.getIdRepartidor(),
                    "En ruta"
            );
        }

        response.sendRedirect(
                "PedidoServlet?mensaje=actualizado"
        );
    }

    private Pedido construirPedido(
            HttpServletRequest request
    ) {

        Pedido pedido = new Pedido();

        pedido.setCliente(
                request.getParameter("cliente")
        );

        pedido.setDireccionEntrega(
                request.getParameter("direccion")
        );

        pedido.setProducto(
                request.getParameter("producto")
        );

        pedido.setLote(
                request.getParameter("lote")
        );

        pedido.setTemperaturaMin(
                Double.parseDouble(
                        request.getParameter("tempMin")
                )
        );

        pedido.setTemperaturaMax(
                Double.parseDouble(
                        request.getParameter("tempMax")
                )
        );

        int idRepartidor = Integer.parseInt(
                request.getParameter("idRepartidor")
        );

        Repartidor repartidor =
                repartidorDAO.buscarRepartidorPorId(
                        idRepartidor
                );

        pedido.setIdRepartidor(idRepartidor);

        if (repartidor != null) {

            pedido.setConductor(
                    repartidor.getNombres()
            );

        } else {

            pedido.setConductor("Sin asignar");
        }

        return pedido;
    }

    private void cargarPaginaPedidos(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        ArrayList<Pedido> pedidos =
                pedidoDAO.listarPedidos();

        /*
         * Para registrar un nuevo pedido solo se muestran
         * repartidores disponibles.
         */
        ArrayList<Repartidor> repartidores =
                repartidorDAO.listarDisponibles();

        request.setAttribute(
                "pedidos",
                pedidos
        );

        request.setAttribute(
                "repartidores",
                repartidores
        );

        request.getRequestDispatcher("pedidos.jsp")
                .forward(request, response);
    }
}