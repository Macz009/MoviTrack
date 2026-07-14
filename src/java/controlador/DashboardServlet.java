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

@WebServlet(name = "DashboardServlet", urlPatterns = {"/DashboardServlet"})
public class DashboardServlet extends HttpServlet {

    private final ClienteDAO clienteDAO = new ClienteDAO();
    private final PedidoDAO pedidoDAO = new PedidoDAO();
    private final RepartidorDAO repartidorDAO = new RepartidorDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        int totalClientes =
                clienteDAO.contarClientes();

        int pedidosEnProgreso =
                pedidoDAO.contarPedidosEnProgreso();

        int pedidosCompletados =
                pedidoDAO.contarPedidosCompletados();

        int incidencias =
                pedidoDAO.contarIncidencias();

        int repartidoresEnRuta =
                repartidorDAO.contarPorEstado("En ruta");

        ArrayList<Pedido> pedidosActivos =
                pedidoDAO.listarPedidosEnProgreso();

        request.setAttribute(
                "totalClientes",
                totalClientes
        );

        request.setAttribute(
                "pedidosEnProgreso",
                pedidosEnProgreso
        );

        request.setAttribute(
                "pedidosCompletados",
                pedidosCompletados
        );

        request.setAttribute(
                "incidencias",
                incidencias
        );

        request.setAttribute(
                "repartidoresEnRuta",
                repartidoresEnRuta
        );

        request.setAttribute(
                "pedidosActivos",
                pedidosActivos
        );

        request.getRequestDispatcher("dashboard.jsp")
                .forward(request, response);
    }
}