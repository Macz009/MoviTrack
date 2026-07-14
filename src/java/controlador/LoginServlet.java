package controlador;

import dao.UsuarioDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import modelo.Usuario;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    private final UsuarioDAO dao = new UsuarioDAO();

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        String correo = request.getParameter("correo");
        String clave = request.getParameter("clave");

        Usuario usuario =
                dao.validarLogin(correo, clave);

        if (usuario != null) {

            HttpSession sesion =
                    request.getSession(true);

            sesion.setAttribute(
                    "usuario",
                    usuario
            );

            sesion.setMaxInactiveInterval(
                    30 * 60
            );

            response.sendRedirect(
                    "DashboardServlet"
            );

        } else {

            response.sendRedirect(
                    "login.jsp?error=1"
            );
        }
    }
}