<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="modelo.Repartidor"%>

<%
    ArrayList<Repartidor> repartidores =
            (ArrayList<Repartidor>) request.getAttribute("repartidores");

    Integer totalRepartidores =
            (Integer) request.getAttribute("totalRepartidores");

    Integer totalEnRuta =
            (Integer) request.getAttribute("totalEnRuta");

    Integer totalEnPausa =
            (Integer) request.getAttribute("totalEnPausa");

    Integer totalIncidencias =
            (Integer) request.getAttribute("totalIncidencias");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>MoviTrack Admin | Repartidores</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Poppins:wght@600;700&display=swap"
        rel="stylesheet">

    <link
        rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link rel="stylesheet" href="css/repartidores.css?v=12">
</head>

<body>

<div class="app">

    <aside class="sidebar">

        <div class="sidebar-main">

            <div class="brand">

                <div class="brand-icon">
                    <i class="bi bi-box-seam-fill"></i>
                    <span class="brand-cross">+</span>
                </div>

                <div class="brand-text">
                    <h2>MoviTrack Admin</h2>
                    <span>Logística Farmacéutica</span>
                </div>

            </div>

            <nav class="menu">

                <a class="menu-link" href="DashboardServlet">
                    <i class="bi bi-grid-fill"></i>
                    <span>Dashboard</span>
                </a>

                <a class="menu-link" href="PedidoServlet">
                    <i class="bi bi-clipboard2-check"></i>
                    <span>Pedidos</span>
                </a>

                <a class="menu-link" href="MapaServlet">
                    <i class="bi bi-geo-alt"></i>
                    <span>Mapa en Vivo</span>
                </a>

                <a class="menu-link active" href="RepartidorServlet">
                    <i class="bi bi-person-badge"></i>
                    <span>Repartidores</span>
                </a>

                <a class="menu-link" href="ClienteServlet">
                    <i class="bi bi-people"></i>
                    <span>Clientes</span>
                </a>

                <a class="menu-link" href="ReporteServlet">
                    <i class="bi bi-bar-chart-line"></i>
                    <span>Reportes</span>
                </a>

            </nav>

        </div>

    </aside>

    <main class="main">

        <header class="topbar">

            <div class="topbar-title">
                <span class="eyebrow">Control operativo</span>
                <h1>Repartidores</h1>
                <p>Supervisión de conductores, unidades y estado logístico.</p>
            </div>

            <div class="top-actions">

                <a class="primary-btn" href="registrarRepartidor.jsp">
                    <i class="bi bi-person-plus"></i>
                    Registrar repartidor
                </a>

                <button class="top-icon" type="button" aria-label="Notificaciones">
                    <i class="bi bi-bell"></i>
                    <span class="notification-dot">3</span>
                </button>

                <button class="top-icon" type="button" aria-label="Configuración">
                    <i class="bi bi-gear"></i>
                </button>

                <div class="profile">
                    <div class="avatar">A</div>

                    <div class="profile-info">
                        <strong>Administrador</strong>
                        <span>Cuenta principal</span>
                    </div>

                    <i class="bi bi-chevron-down"></i>
                </div>

            </div>

        </header>

        <section class="summary-grid">

            <article class="summary-card summary-blue">
                <div class="summary-icon">
                    <i class="bi bi-people"></i>
                </div>

                <div>
                    <span>Total repartidores</span>

                    <h3>
                        <%= totalRepartidores != null
                                ? totalRepartidores
                                : 0 %>
                    </h3>

                    <p>Registro actualizado</p>
                </div>
            </article>

            <article class="summary-card summary-green">
                <div class="summary-icon">
                    <i class="bi bi-truck"></i>
                </div>

                <div>
                    <span>En ruta</span>

                    <h3>
                        <%= totalEnRuta != null
                                ? totalEnRuta
                                : 0 %>
                    </h3>

                    <p>Operación activa</p>
                </div>
            </article>

            <article class="summary-card summary-orange">
                <div class="summary-icon">
                    <i class="bi bi-pause-circle"></i>
                </div>

                <div>
                    <span>En pausa</span>

                    <h3>
                        <%= totalEnPausa != null
                                ? totalEnPausa
                                : 0 %>
                    </h3>

                    <p>Esperando asignación</p>
                </div>
            </article>

            <article class="summary-card summary-red">
                <div class="summary-icon">
                    <i class="bi bi-exclamation-triangle"></i>
                </div>

                <div>
                    <span>Incidencias</span>

                    <h3>
                        <%= totalIncidencias != null
                                ? totalIncidencias
                                : 0 %>
                    </h3>

                    <p>Requieren supervisión</p>
                </div>
            </article>

        </section>

        <section class="content-grid">

            <article class="drivers-card">

                <div class="section-header">

                    <div class="section-title-area">
                        <div class="section-icon">
                            <i class="bi bi-person-lines-fill"></i>
                        </div>

                        <div>
                            <h2>Conductores registrados</h2>
                            <p>Estado, unidad y asignación actual.</p>
                        </div>
                    </div>

                    <div class="search-box">
                        <i class="bi bi-search"></i>

                        <input
                            type="text"
                            id="buscarRepartidor"
                            placeholder="Buscar repartidor..."
                            aria-label="Buscar repartidor"
                            onkeyup="filtrarRepartidores()">

                        <span class="search-shortcut">Ctrl K</span>
                    </div>

                </div>

                <div class="table-wrapper">

                    <table id="tablaRepartidores">

                        <thead>
                            <tr>
                                <th>Repartidor</th>
                                <th>Unidad</th>
                                <th>Ruta actual</th>
                                <th>Estado</th>
                                <th>Última actualización</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>

                        <tbody>

                        <%
                            if (repartidores != null
                                    && !repartidores.isEmpty()) {

                                for (Repartidor repartidor : repartidores) {

                                    String claseEstado = "pause";

                                    if ("En ruta".equalsIgnoreCase(
                                            repartidor.getEstado())) {

                                        claseEstado = "active";

                                    } else if ("Incidencia".equalsIgnoreCase(
                                            repartidor.getEstado())) {

                                        claseEstado = "critical";

                                    } else if ("Disponible".equalsIgnoreCase(
                                            repartidor.getEstado())) {

                                        claseEstado = "available";
                                    }

                                    String inicial = "R";

                                    if (repartidor.getNombres() != null
                                            && !repartidor.getNombres().isEmpty()) {

                                        inicial = repartidor.getNombres()
                                                .substring(0, 1)
                                                .toUpperCase();
                                    }
                        %>

                            <tr>

                                <td>
                                    <div class="driver-info">

                                        <div class="avatar-mini">
                                            <%= inicial %>
                                        </div>

                                        <div>
                                            <strong>
                                                <%= repartidor.getNombres() %>
                                            </strong>

                                            <span>
                                                Lic. <%= repartidor.getLicencia() %>
                                            </span>
                                        </div>

                                    </div>
                                </td>

                                <td>
                                    <span class="unit-badge">
                                        <i class="bi bi-truck-front"></i>

                                        <%= repartidor.getUnidad() != null
                                                && !repartidor.getUnidad().isEmpty()
                                                ? repartidor.getUnidad()
                                                : "Sin unidad" %>
                                    </span>
                                </td>

                                <td>
                                    <%
                                        if (repartidor.getIdPedidoActual() > 0) {
                                    %>

                                    <div class="route-cell">
                                        <strong>
                                            Pedido #<%= repartidor.getIdPedidoActual() %>
                                        </strong>

                                        <span>
                                            <%= repartidor.getClientePedidoActual() %>
                                        </span>
                                    </div>

                                    <%
                                        } else {
                                    %>

                                    <span class="no-route">
                                        <i class="bi bi-dash-circle"></i>
                                        Sin pedido asignado
                                    </span>

                                    <%
                                        }
                                    %>
                                </td>

                                <td>
                                    <span class="status <%= claseEstado %>">
                                        <span></span>
                                        <%= repartidor.getEstado() %>
                                    </span>
                                </td>

                                <td>
                                    <span class="update-data">
                                        <i class="bi bi-clock"></i>

                                        <%= repartidor.getUltimaActualizacion() != null
                                                ? repartidor.getUltimaActualizacion()
                                                : "-" %>
                                    </span>
                                </td>

                                <td>

                                    <div class="table-actions">

                                        <a
                                            class="action edit"
                                            href="RepartidorServlet?accion=editar&id=<%= repartidor.getIdRepartidor() %>">

                                            <i class="bi bi-pencil-square"></i>
                                            <span>Editar</span>
                                        </a>

                                        <a
                                            class="action delete"
                                            href="RepartidorServlet?accion=eliminar&id=<%= repartidor.getIdRepartidor() %>"
                                            onclick="return confirm('¿Está seguro de eliminar este repartidor?');">

                                            <i class="bi bi-trash3"></i>
                                            <span>Eliminar</span>
                                        </a>

                                    </div>

                                </td>

                            </tr>

                        <%
                                }

                            } else {
                        %>

                            <tr>
                                <td colspan="6">

                                    <div class="empty-table">
                                        <i class="bi bi-person-x"></i>
                                        <strong>No existen repartidores registrados</strong>
                                        <span>Los nuevos conductores aparecerán aquí.</span>
                                    </div>

                                </td>
                            </tr>

                        <%
                            }
                        %>

                        </tbody>

                    </table>

                </div>

            </article>

            <aside class="profile-card">

                <div class="profile-card-header">
                    <span>Vista rápida</span>
                    <h2>Perfil operativo</h2>
                </div>

                <%
                    Repartidor primerRepartidor = null;

                    if (repartidores != null
                            && !repartidores.isEmpty()) {

                        primerRepartidor = repartidores.get(0);
                    }

                    if (primerRepartidor != null) {

                        String inicialPerfil =
                                primerRepartidor.getNombres() != null
                                && !primerRepartidor.getNombres().isEmpty()
                                ? primerRepartidor.getNombres()
                                    .substring(0, 1)
                                    .toUpperCase()
                                : "R";
                %>

                <div class="profile-avatar">
                    <%= inicialPerfil %>
                </div>

                <h3><%= primerRepartidor.getNombres() %></h3>

                <span class="profile-status">
                    <i class="bi bi-circle-fill"></i>
                    <%= primerRepartidor.getEstado() %>
                </span>

                <div class="profile-details">

                    <div class="profile-row">
                        <span><i class="bi bi-truck-front"></i> Unidad</span>

                        <strong>
                            <%= primerRepartidor.getUnidad() != null
                                    && !primerRepartidor.getUnidad().isEmpty()
                                    ? primerRepartidor.getUnidad()
                                    : "Sin unidad" %>
                        </strong>
                    </div>

                    <div class="profile-row">
                        <span><i class="bi bi-person-vcard"></i> DNI</span>
                        <strong><%= primerRepartidor.getDni() %></strong>
                    </div>

                    <div class="profile-row">
                        <span><i class="bi bi-card-heading"></i> Licencia</span>
                        <strong><%= primerRepartidor.getLicencia() %></strong>
                    </div>

                    <div class="profile-row">
                        <span><i class="bi bi-telephone"></i> Teléfono</span>

                        <strong>
                            <%= primerRepartidor.getTelefono() != null
                                    && !primerRepartidor.getTelefono().isEmpty()
                                    ? primerRepartidor.getTelefono()
                                    : "No registrado" %>
                        </strong>
                    </div>

                </div>

                <a
                    class="profile-btn"
                    href="RepartidorServlet?accion=editar&id=<%= primerRepartidor.getIdRepartidor() %>">

                    <i class="bi bi-person-gear"></i>
                    Ver perfil
                </a>

                <%
                    } else {
                %>

                <div class="empty-profile">
                    <div class="profile-avatar">R</div>
                    <h3>Sin repartidores</h3>
                    <p>No existen registros disponibles.</p>
                </div>

                <%
                    }
                %>

            </aside>

        </section>

    </main>

</div>

<script>
    function filtrarRepartidores() {

        const entrada = document
                .getElementById("buscarRepartidor")
                .value
                .toLowerCase();

        const filas = document.querySelectorAll(
                "#tablaRepartidores tbody tr"
        );

        filas.forEach(function (fila) {

            const contenido = fila.textContent.toLowerCase();

            fila.style.display =
                    contenido.includes(entrada)
                    ? ""
                    : "none";
        });
    }

    document.addEventListener("keydown", function (event) {

        if ((event.ctrlKey || event.metaKey)
                && event.key.toLowerCase() === "k") {

            event.preventDefault();

            document
                    .getElementById("buscarRepartidor")
                    .focus();
        }
    });
</script>

</body>
</html>