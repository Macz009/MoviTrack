package controlador;

import dao.ClienteDAO;
import java.io.IOException;
import java.util.ArrayList;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Cliente;

@WebServlet(name = "ClienteServlet", urlPatterns = {"/ClienteServlet"})
public class ClienteServlet extends HttpServlet {

    ClienteDAO dao = new ClienteDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if ("editar".equals(accion)) {

            int id = Integer.parseInt(request.getParameter("id"));

            Cliente cliente = dao.buscarClientePorId(id);

            request.setAttribute("cliente", cliente);

            request.getRequestDispatcher("editarCliente.jsp")
                    .forward(request, response);

        } else if ("eliminar".equals(accion)) {

            int id = Integer.parseInt(request.getParameter("id"));

            dao.eliminarCliente(id);

            response.sendRedirect("ClienteServlet");

            return;

        } else {

            ArrayList<Cliente> lista = dao.listarClientes();

            request.setAttribute("clientes", lista);

            request.getRequestDispatcher("clientes.jsp")
                    .forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if ("registrar".equals(accion)) {

            String nombre = request.getParameter("nombre");
            String correo = request.getParameter("correo");
            String telefono = request.getParameter("telefono");
            String estado = request.getParameter("estado");

            Cliente cliente = new Cliente();

            cliente.setNombre(nombre);
            cliente.setCorreo(correo);
            cliente.setTelefono(telefono);
            cliente.setEstado(estado);

            dao.registrarCliente(cliente);

            response.sendRedirect("ClienteServlet");
        }

        if ("actualizar".equals(accion)) {

            int id = Integer.parseInt(request.getParameter("id"));

            String nombre = request.getParameter("nombre");
            String correo = request.getParameter("correo");
            String telefono = request.getParameter("telefono");
            String estado = request.getParameter("estado");

            Cliente cliente = new Cliente();

            cliente.setIdCliente(id);
            cliente.setNombre(nombre);
            cliente.setCorreo(correo);
            cliente.setTelefono(telefono);
            cliente.setEstado(estado);

            dao.actualizarCliente(cliente);

            response.sendRedirect("ClienteServlet");
        }
    }
}