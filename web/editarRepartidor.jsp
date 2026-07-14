<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Repartidor"%>

<%
    Repartidor repartidor =
            (Repartidor) request.getAttribute("repartidor");

    if (repartidor == null) {
        response.sendRedirect("RepartidorServlet");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>MoviTrack Admin | Editar Repartidor</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Poppins:wght@600;700&display=swap"
        rel="stylesheet">

    <link
        rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link rel="stylesheet" href="css/repartidores.css?v=13">
</head>

<body>

<div class="app">

    <!-- SIDEBAR -->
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

    <!-- CONTENIDO -->
    <main class="main">

        <!-- TOPBAR -->
        <header class="topbar">

            <div class="topbar-title">
                <span class="eyebrow">Gestión de conductores</span>
                <h1>Editar Repartidor</h1>

                <p>
                    Actualice la información personal, la unidad
                    y el estado operativo del conductor seleccionado.
                </p>
            </div>

            <div class="top-actions">

                <button
                    class="top-icon"
                    type="button"
                    aria-label="Notificaciones">

                    <i class="bi bi-bell"></i>
                    <span class="notification-dot">3</span>
                </button>

                <button
                    class="top-icon"
                    type="button"
                    aria-label="Configuración">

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

        <!-- INTRODUCCIÓN -->
        <section class="registration-intro">

            <div class="registration-intro-icon">
                <i class="bi bi-pencil-square"></i>
            </div>

            <div>
                <h2>Actualizar conductor</h2>

                <p>
                    Modifique únicamente los datos que necesiten ser
                    actualizados y verifique la información antes de guardar.
                </p>
            </div>

            <div class="registration-security">
                <i class="bi bi-shield-check"></i>

                <div>
                    <strong>Registro seleccionado</strong>
                    <span>ID #<%= repartidor.getIdRepartidor() %></span>
                </div>
            </div>

        </section>

        <!-- FORMULARIO -->
        <section class="registration-card">

            <div class="registration-card-header">

                <div class="registration-card-title">

                    <div class="section-icon">
                        <i class="bi bi-person-gear"></i>
                    </div>

                    <div>
                        <span>Edición de repartidor</span>
                        <h2>Datos personales y logísticos</h2>
                    </div>

                </div>

                <span class="required-note">
                    <i class="bi bi-asterisk"></i>
                    Campos obligatorios
                </span>

            </div>

            <form action="RepartidorServlet" method="post">

                <input
                    type="hidden"
                    name="accion"
                    value="actualizar">

                <input
                    type="hidden"
                    name="id"
                    value="<%= repartidor.getIdRepartidor() %>">

                <div class="registration-grid">

                    <div class="registration-group">

                        <label for="dni">
                            DNI
                            <span>*</span>
                        </label>

                        <div class="registration-control">
                            <i class="bi bi-person-vcard"></i>

                            <input
                                type="text"
                                id="dni"
                                name="dni"
                                value="<%= repartidor.getDni() %>"
                                maxlength="8"
                                pattern="[0-9]{8}"
                                title="Ingrese exactamente 8 dígitos"
                                inputmode="numeric"
                                required>
                        </div>

                        <small>
                            Documento nacional de identidad.
                        </small>

                    </div>

                    <div class="registration-group">

                        <label for="nombres">
                            Nombres completos
                            <span>*</span>
                        </label>

                        <div class="registration-control">
                            <i class="bi bi-person"></i>

                            <input
                                type="text"
                                id="nombres"
                                name="nombres"
                                value="<%= repartidor.getNombres() %>"
                                maxlength="100"
                                required>
                        </div>

                    </div>

                    <div class="registration-group">

                        <label for="licencia">
                            Licencia de conducir
                            <span>*</span>
                        </label>

                        <div class="registration-control">
                            <i class="bi bi-card-heading"></i>

                            <input
                                type="text"
                                id="licencia"
                                name="licencia"
                                value="<%= repartidor.getLicencia() %>"
                                maxlength="20"
                                required>
                        </div>

                    </div>

                    <div class="registration-group">

                        <label for="telefono">
                            Teléfono
                        </label>

                        <div class="registration-control">
                            <i class="bi bi-telephone"></i>

                            <input
                                type="text"
                                id="telefono"
                                name="telefono"
                                value="<%= repartidor.getTelefono() != null
                                        ? repartidor.getTelefono()
                                        : "" %>"
                                maxlength="15"
                                inputmode="tel">
                        </div>

                    </div>

                    <div class="registration-group">

                        <label for="unidad">
                            Unidad asignada
                        </label>

                        <div class="registration-control">
                            <i class="bi bi-truck-front"></i>

                            <input
                                type="text"
                                id="unidad"
                                name="unidad"
                                value="<%= repartidor.getUnidad() != null
                                        ? repartidor.getUnidad()
                                        : "" %>"
                                maxlength="20">
                        </div>

                    </div>

                    <div class="registration-group">

                        <label for="estado">
                            Estado operativo
                            <span>*</span>
                        </label>

                        <div class="registration-select">
                            <i class="bi bi-activity"></i>

                            <select
                                id="estado"
                                name="estado"
                                required>

                                <option value="Disponible"
                                    <%= "Disponible".equalsIgnoreCase(
                                            repartidor.getEstado())
                                            ? "selected"
                                            : "" %>>
                                    Disponible
                                </option>

                                <option value="En ruta"
                                    <%= "En ruta".equalsIgnoreCase(
                                            repartidor.getEstado())
                                            ? "selected"
                                            : "" %>>
                                    En ruta
                                </option>

                                <option value="En pausa"
                                    <%= "En pausa".equalsIgnoreCase(
                                            repartidor.getEstado())
                                            ? "selected"
                                            : "" %>>
                                    En pausa
                                </option>

                                <option value="Incidencia"
                                    <%= "Incidencia".equalsIgnoreCase(
                                            repartidor.getEstado())
                                            ? "selected"
                                            : "" %>>
                                    Incidencia
                                </option>

                                <option value="Inactivo"
                                    <%= "Inactivo".equalsIgnoreCase(
                                            repartidor.getEstado())
                                            ? "selected"
                                            : "" %>>
                                    Inactivo
                                </option>

                            </select>

                            <i class="bi bi-chevron-down registration-arrow"></i>
                        </div>

                    </div>

                </div>

                <div class="registration-help">

                    <i class="bi bi-info-circle"></i>

                    <p>
                        Los cambios realizados afectarán inmediatamente
                        el estado operativo mostrado en MoviTrack.
                    </p>

                </div>

                <div class="registration-actions">

                    <a
                        href="RepartidorServlet"
                        class="registration-cancel">

                        <i class="bi bi-x-lg"></i>
                        Cancelar
                    </a>

                    <button
                        type="submit"
                        class="registration-save">

                        <i class="bi bi-arrow-repeat"></i>
                        Actualizar repartidor
                    </button>

                </div>

            </form>

        </section>

    </main>

</div>

</body>
</html>