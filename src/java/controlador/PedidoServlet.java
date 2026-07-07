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

@WebServlet(name = "PedidoServlet", urlPatterns = {"/PedidoServlet"})
public class PedidoServlet extends HttpServlet {

    PedidoDAO dao = new PedidoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if ("editar".equals(accion)) {

            int id = Integer.parseInt(request.getParameter("id"));

            Pedido pedido = dao.buscarPedidoPorId(id);

            request.setAttribute("pedido", pedido);

            request.getRequestDispatcher("editarPedido.jsp")
                    .forward(request, response);

        } else if ("eliminar".equals(accion)) {

            int id = Integer.parseInt(request.getParameter("id"));

            dao.eliminarPedido(id);

            response.sendRedirect("PedidoServlet");

        } else {

            ArrayList<Pedido> lista = dao.listarPedidos();

            request.setAttribute("pedidos", lista);

            request.getRequestDispatcher("pedidos.jsp")
                    .forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if ("actualizar".equals(accion)) {

            Pedido pedido = new Pedido();

            pedido.setIdPedido(Integer.parseInt(request.getParameter("id")));
            pedido.setCliente(request.getParameter("cliente"));
            pedido.setDireccionEntrega(request.getParameter("direccion"));
            pedido.setProducto(request.getParameter("producto"));
            pedido.setLote(request.getParameter("lote"));
            pedido.setTemperaturaMin(Double.parseDouble(request.getParameter("tempMin")));
            pedido.setTemperaturaMax(Double.parseDouble(request.getParameter("tempMax")));
            pedido.setConductor(request.getParameter("conductor"));
            pedido.setEstado(request.getParameter("estado"));

            dao.actualizarPedido(pedido);

            response.sendRedirect("PedidoServlet");

        } else {

            Pedido pedido = new Pedido();

            pedido.setCliente(request.getParameter("cliente"));
            pedido.setDireccionEntrega(request.getParameter("direccion"));
            pedido.setProducto(request.getParameter("producto"));
            pedido.setLote(request.getParameter("lote"));
            pedido.setTemperaturaMin(Double.parseDouble(request.getParameter("tempMin")));
            pedido.setTemperaturaMax(Double.parseDouble(request.getParameter("tempMax")));
            pedido.setConductor(request.getParameter("conductor"));
            pedido.setEstado("En progreso");

            dao.registrarPedido(pedido);

            response.sendRedirect("PedidoServlet");
        }
    }
}