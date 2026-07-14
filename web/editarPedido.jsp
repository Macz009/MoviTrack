<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="modelo.Pedido"%>
<%@page import="modelo.Repartidor"%>

<%
    Pedido pedido =
            (Pedido) request.getAttribute("pedido");

    ArrayList<Repartidor> repartidores =
            (ArrayList<Repartidor>) request.getAttribute("repartidores");

    if (pedido == null) {
        response.sendRedirect("PedidoServlet");
        return;
    }

    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>MoviTrack Admin | Editar Pedido</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Poppins:wght@600;700&display=swap"
        rel="stylesheet">

    <link
        rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link rel="stylesheet" href="css/pedidos.css?v=14">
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

                <a class="menu-link active" href="PedidoServlet">
                    <i class="bi bi-clipboard2-check"></i>
                    <span>Pedidos</span>
                </a>

                <a class="menu-link" href="MapaServlet">
                    <i class="bi bi-geo-alt"></i>
                    <span>Mapa en Vivo</span>
                </a>

                <a class="menu-link" href="RepartidorServlet">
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

        <%
            if ("repartidorOcupado".equals(error)) {
        %>

        <div class="alert-message alert-error">

            <i class="bi bi-exclamation-triangle-fill"></i>

            <div>
                <strong>Conflicto de asignación</strong>

                <span>
                    El repartidor seleccionado ya tiene otro despacho
                    en progreso. Seleccione un conductor diferente.
                </span>
            </div>

        </div>

        <%
            }
        %>

        <header class="topbar">

            <div class="topbar-title">
                <span class="eyebrow">Gestión de pedidos</span>
                <h1>Editar Pedido</h1>

                <p>
                    Actualice los datos comerciales, farmacéuticos
                    y logísticos del despacho seleccionado.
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

        <section class="page-intro">

            <div class="page-intro-icon">
                <i class="bi bi-pencil-square"></i>
            </div>

            <div>
                <h2>Actualizar despacho farmacéutico</h2>

                <p>
                    Modifique únicamente la información necesaria
                    y verifique los datos antes de guardar los cambios.
                </p>
            </div>

            <div class="compliance-badge">
                <i class="bi bi-box-seam"></i>

                <div>
                    <strong>Pedido seleccionado</strong>
                    <span>#<%= pedido.getIdPedido() %></span>
                </div>
            </div>

        </section>

        <form
            class="dispatch-form"
            action="PedidoServlet"
            method="post">

            <input
                type="hidden"
                name="accion"
                value="actualizar">

            <input
                type="hidden"
                name="id"
                value="<%= pedido.getIdPedido() %>">

            <div class="form-layout">

                <section class="form-card">

                    <div class="card-heading">

                        <div class="card-heading-icon blue">
                            <i class="bi bi-building"></i>
                        </div>

                        <div>
                            <span>Paso 01</span>
                            <h3>Cliente y destino</h3>
                        </div>

                    </div>

                    <div class="form-grid">

                        <div class="form-group">

                            <label for="cliente">
                                Cliente / Hospital
                            </label>

                            <div class="input-control">
                                <i class="bi bi-hospital"></i>

                                <input
                                    type="text"
                                    id="cliente"
                                    name="cliente"
                                    value="<%= pedido.getCliente() %>"
                                    maxlength="100"
                                    required>
                            </div>

                        </div>

                        <div class="form-group">

                            <label for="direccion">
                                Dirección de entrega
                            </label>

                            <div class="input-control">
                                <i class="bi bi-geo-alt"></i>

                                <input
                                    type="text"
                                    id="direccion"
                                    name="direccion"
                                    value="<%= pedido.getDireccionEntrega() %>"
                                    maxlength="150"
                                    required>
                            </div>

                        </div>

                    </div>

                </section>

                <section class="form-card">

                    <div class="card-heading">

                        <div class="card-heading-icon purple">
                            <i class="bi bi-capsule"></i>
                        </div>

                        <div>
                            <span>Paso 02</span>
                            <h3>Detalles farmacéuticos</h3>
                        </div>

                    </div>

                    <div class="form-grid">

                        <div class="form-group">

                            <label for="producto">
                                Producto farmacéutico
                            </label>

                            <div class="input-control">
                                <i class="bi bi-box2-heart"></i>

                                <input
                                    type="text"
                                    id="producto"
                                    name="producto"
                                    value="<%= pedido.getProducto() %>"
                                    maxlength="100"
                                    required>
                            </div>

                        </div>

                        <div class="form-group">

                            <label for="lote">
                                Número de lote
                            </label>

                            <div class="input-control">
                                <i class="bi bi-upc-scan"></i>

                                <input
                                    type="text"
                                    id="lote"
                                    name="lote"
                                    value="<%= pedido.getLote() %>"
                                    maxlength="50"
                                    required>
                            </div>

                        </div>

                    </div>

                    <div class="temperature-box">

                        <div class="temperature-heading">

                            <div>
                                <i class="bi bi-thermometer-half"></i>
                                <span>Cadena de frío</span>
                            </div>

                            <small>Estándar BPDT</small>

                        </div>

                        <div class="temp-grid">

                            <div class="form-group">

                                <label for="tempMin">
                                    Temperatura mínima (°C)
                                </label>

                                <div class="input-control temperature-input">
                                    <i class="bi bi-snow"></i>

                                    <input
                                        type="number"
                                        id="tempMin"
                                        name="tempMin"
                                        step="0.01"
                                        value="<%= pedido.getTemperaturaMin() %>"
                                        required>
                                </div>

                            </div>

                            <div class="form-group">

                                <label for="tempMax">
                                    Temperatura máxima (°C)
                                </label>

                                <div class="input-control temperature-input">
                                    <i class="bi bi-thermometer-sun"></i>

                                    <input
                                        type="number"
                                        id="tempMax"
                                        name="tempMax"
                                        step="0.01"
                                        value="<%= pedido.getTemperaturaMax() %>"
                                        required>
                                </div>

                            </div>

                        </div>

                    </div>

                </section>

                <section class="form-card assignment-card">

                    <div class="card-heading">

                        <div class="card-heading-icon green">
                            <i class="bi bi-truck"></i>
                        </div>

                        <div>
                            <span>Paso 03</span>
                            <h3>Asignación logística</h3>
                        </div>

                    </div>

                    <div class="form-grid">

                        <div class="form-group">

                            <label for="idRepartidor">
                                Repartidor asignado
                            </label>

                            <div class="select-control">
                                <i class="bi bi-person-badge"></i>

                                <select
                                    id="idRepartidor"
                                    name="idRepartidor"
                                    required>

                                    <%
                                        if (repartidores != null
                                                && !repartidores.isEmpty()) {

                                            for (Repartidor repartidor
                                                    : repartidores) {
                                    %>

                                    <option
                                        value="<%= repartidor.getIdRepartidor() %>"
                                        <%= repartidor.getIdRepartidor()
                                                == pedido.getIdRepartidor()
                                                ? "selected"
                                                : "" %>>

                                        <%= repartidor.getNombres() %>
                                        - <%= repartidor.getEstado() %>
                                        - <%= repartidor.getUnidad() != null
                                                && !repartidor.getUnidad().isEmpty()
                                                ? repartidor.getUnidad()
                                                : "Sin unidad" %>

                                    </option>

                                    <%
                                            }

                                        } else {
                                    %>

                                    <option value="" disabled>
                                        No hay repartidores registrados
                                    </option>

                                    <%
                                        }
                                    %>

                                </select>

                                <i class="bi bi-chevron-down select-arrow"></i>
                            </div>

                            <small class="field-help">
                                Verifique la disponibilidad del conductor.
                            </small>

                        </div>

                        <div class="form-group">

                            <label for="estado">
                                Estado del pedido
                            </label>

                            <div class="select-control">
                                <i class="bi bi-activity"></i>

                                <select
                                    id="estado"
                                    name="estado"
                                    required>

                                    <option
                                        value="En progreso"
                                        <%= "En progreso".equalsIgnoreCase(
                                                pedido.getEstado())
                                                ? "selected"
                                                : "" %>>
                                        En progreso
                                    </option>

                                    <option
                                        value="Completado"
                                        <%= "Completado".equalsIgnoreCase(
                                                pedido.getEstado())
                                                ? "selected"
                                                : "" %>>
                                        Completado
                                    </option>

                                    <option
                                        value="Cancelado"
                                        <%= "Cancelado".equalsIgnoreCase(
                                                pedido.getEstado())
                                                ? "selected"
                                                : "" %>>
                                        Cancelado
                                    </option>

                                    <option
                                        value="Incidencia"
                                        <%= "Incidencia".equalsIgnoreCase(
                                                pedido.getEstado())
                                                ? "selected"
                                                : "" %>>
                                        Incidencia
                                    </option>

                                </select>

                                <i class="bi bi-chevron-down select-arrow"></i>
                            </div>

                            <small class="field-help">
                                El cambio se reflejará en el seguimiento operativo.
                            </small>

                        </div>

                    </div>

                </section>

            </div>

            <div class="edit-order-help">

                <i class="bi bi-info-circle"></i>

                <p>
                    Los cambios realizados se actualizarán inmediatamente
                    en Pedidos, Repartidores y Mapa en Vivo.
                </p>

            </div>

            <div class="form-actions">

                <a
                    href="PedidoServlet"
                    class="cancel-btn">

                    <i class="bi bi-x-lg"></i>
                    Cancelar
                </a>

                <button
                    type="submit"
                    class="save-btn">

                    <i class="bi bi-arrow-repeat"></i>
                    Actualizar despacho
                </button>

            </div>

        </form>

    </main>

</div>

</body>
</html>