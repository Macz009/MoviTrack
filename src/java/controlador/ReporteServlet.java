package controlador;

import dao.ClienteDAO;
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

@WebServlet(name = "ReporteServlet", urlPatterns = {"/ReporteServlet"})
public class ReporteServlet extends HttpServlet {

    private final PedidoDAO pedidoDAO = new PedidoDAO();
    private final ClienteDAO clienteDAO = new ClienteDAO();
    private final RepartidorDAO repartidorDAO = new RepartidorDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        int totalPedidos =
                pedidoDAO.contarTodosLosPedidos();

        int pedidosCompletados =
                pedidoDAO.contarPedidosCompletados();

        int pedidosEnProgreso =
                pedidoDAO.contarPedidosEnProgreso();

        int incidencias =
                pedidoDAO.contarIncidencias();

        int pedidosCancelados =
                pedidoDAO.contarPedidosCancelados();

        int totalClientes =
                clienteDAO.contarClientes();

        int totalRepartidores =
                repartidorDAO.contarRepartidores();

        int repartidoresEnRuta =
                repartidorDAO.contarPorEstado("En ruta");

        int repartidoresDisponibles =
                repartidorDAO.contarPorEstado("Disponible");

        double porcentajeExito = 0;

        if (totalPedidos > 0) {
            porcentajeExito =
                    (pedidosCompletados * 100.0)
                    / totalPedidos;
        }

        ArrayList<Pedido> pedidos =
                pedidoDAO.listarPedidos();

        ArrayList<Repartidor> repartidores =
                repartidorDAO.listarRepartidores();

        request.setAttribute(
                "totalPedidos",
                totalPedidos
        );

        request.setAttribute(
                "pedidosCompletados",
                pedidosCompletados
        );

        request.setAttribute(
                "pedidosEnProgreso",
                pedidosEnProgreso
        );

        request.setAttribute(
                "incidencias",
                incidencias
        );

        request.setAttribute(
                "pedidosCancelados",
                pedidosCancelados
        );

        request.setAttribute(
                "totalClientes",
                totalClientes
        );

        request.setAttribute(
                "totalRepartidores",
                totalRepartidores
        );

        request.setAttribute(
                "repartidoresEnRuta",
                repartidoresEnRuta
        );

        request.setAttribute(
                "repartidoresDisponibles",
                repartidoresDisponibles
        );

        request.setAttribute(
                "porcentajeExito",
                porcentajeExito
        );

        request.setAttribute(
                "pedidos",
                pedidos
        );

        request.setAttribute(
                "repartidores",
                repartidores
        );

        request.getRequestDispatcher("reportes.jsp")
                .forward(request, response);
    }
}