package controlador;

import dao.PedidoDAO;
import java.io.IOException;
import java.util.ArrayList;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Pedido;

@WebServlet(name = "MapaServlet", urlPatterns = {"/MapaServlet"})
public class MapaServlet extends HttpServlet {

    private final PedidoDAO pedidoDAO = new PedidoDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        ArrayList<Pedido> pedidosActivos =
                pedidoDAO.listarPedidosEnProgreso();

        request.setAttribute(
                "pedidosActivos",
                pedidosActivos
        );

        request.getRequestDispatcher("mapa.jsp")
                .forward(request, response);
    }
}