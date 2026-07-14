package controlador;

import dao.RepartidorDAO;
import java.io.IOException;
import java.util.ArrayList;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Repartidor;

@WebServlet(
        name = "RepartidorServlet",
        urlPatterns = {"/RepartidorServlet"}
)
public class RepartidorServlet extends HttpServlet {

    RepartidorDAO dao = new RepartidorDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        String accion = request.getParameter("accion");

        try {

            if ("editar".equals(accion)) {

                int id = Integer.parseInt(
                        request.getParameter("id")
                );

                Repartidor repartidor
                        = dao.buscarRepartidorPorId(id);

                request.setAttribute(
                        "repartidor",
                        repartidor
                );

                request.getRequestDispatcher(
                        "editarRepartidor.jsp"
                ).forward(request, response);

            } else if ("eliminar".equals(accion)) {

                int id = Integer.parseInt(
                        request.getParameter("id")
                );

                dao.eliminarRepartidor(id);

                response.sendRedirect(
                        "RepartidorServlet"
                );

            } else {

                ArrayList<Repartidor> lista
                        = dao.listarRepartidores();

                request.setAttribute(
                        "repartidores",
                        lista
                );

                request.setAttribute(
                        "totalRepartidores",
                        dao.contarRepartidores()
                );

                request.setAttribute(
                        "totalEnRuta",
                        dao.contarPorEstado("En ruta")
                );

                request.setAttribute(
                        "totalEnPausa",
                        dao.contarPorEstado("En pausa")
                );

                request.setAttribute(
                        "totalIncidencias",
                        dao.contarPorEstado("Incidencia")
                );

                request.getRequestDispatcher(
                        "repartidores.jsp"
                ).forward(request, response);
            }

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    "RepartidorServlet"
            );
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String accion = request.getParameter("accion");

        if ("registrar".equals(accion)) {

            Repartidor repartidor
                    = construirRepartidor(request);

            dao.registrarRepartidor(repartidor);

            response.sendRedirect(
                    "RepartidorServlet"
            );

        } else if ("actualizar".equals(accion)) {

            int id = Integer.parseInt(
                    request.getParameter("id")
            );

            Repartidor repartidor
                    = construirRepartidor(request);

            repartidor.setIdRepartidor(id);

            dao.actualizarRepartidor(repartidor);

            response.sendRedirect(
                    "RepartidorServlet"
            );
        }
    }

    private Repartidor construirRepartidor(
            HttpServletRequest request
    ) {

        Repartidor repartidor = new Repartidor();

        repartidor.setDni(
                request.getParameter("dni")
        );

        repartidor.setNombres(
                request.getParameter("nombres")
        );

        repartidor.setLicencia(
                request.getParameter("licencia")
        );

        repartidor.setTelefono(
                request.getParameter("telefono")
        );

        repartidor.setUnidad(
                request.getParameter("unidad")
        );

        repartidor.setEstado(
                request.getParameter("estado")
        );

        return repartidor;
    }
}
