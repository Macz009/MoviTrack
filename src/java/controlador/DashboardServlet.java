package controlador;

import dao.ClienteDAO;
import dao.PedidoDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "DashboardServlet", urlPatterns = {"/DashboardServlet"})
public class DashboardServlet extends HttpServlet {

    ClienteDAO clienteDAO = new ClienteDAO();
    PedidoDAO pedidoDAO = new PedidoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int totalClientes = clienteDAO.contarClientes();
        int pedidosEnProgreso = pedidoDAO.contarPedidosEnProgreso();
        int pedidosCompletados = pedidoDAO.contarPedidosCompletados();
        int incidencias = pedidoDAO.contarIncidencias();
        
        request.setAttribute("pedidosCompletados", pedidosCompletados);
        request.setAttribute("totalClientes", totalClientes);
        request.setAttribute("pedidosEnProgreso", pedidosEnProgreso);
        request.setAttribute("incidencias", incidencias);

        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }
}