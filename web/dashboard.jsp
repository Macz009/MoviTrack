<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="modelo.Pedido"%>

<%
    Integer pedidosEnProgreso =
            (Integer) request.getAttribute("pedidosEnProgreso");

    Integer pedidosCompletados =
            (Integer) request.getAttribute("pedidosCompletados");

    Integer totalClientes =
            (Integer) request.getAttribute("totalClientes");

    Integer incidencias =
            (Integer) request.getAttribute("incidencias");

    Integer repartidoresEnRuta =
            (Integer) request.getAttribute("repartidoresEnRuta");

    ArrayList<Pedido> pedidosActivos =
            (ArrayList<Pedido>) request.getAttribute("pedidosActivos");
%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">

    <meta
        name="viewport"
        content="width=device-width, initial-scale=1.0">

    <title>MoviTrack Admin | Dashboard</title>

    <!-- Tipografías -->
    <link
        rel="preconnect"
        href="https://fonts.googleapis.com">

    <link
        rel="preconnect"
        href="https://fonts.gstatic.com"
        crossorigin>

    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Poppins:wght@600;700&display=swap"
        rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link
        rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <!-- CSS principal -->
    <link
        rel="stylesheet"
        href="css/dashboard.css?v=16">
</head>

<body>

<div class="app">

    <!-- =====================================================
         SIDEBAR
    ====================================================== -->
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

                <a
                    class="menu-link active"
                    href="DashboardServlet">

                    <i class="bi bi-grid-fill"></i>
                    <span>Dashboard</span>
                </a>

                <a
                    class="menu-link"
                    href="PedidoServlet">

                    <i class="bi bi-clipboard2-check"></i>
                    <span>Pedidos</span>
                </a>

                <a
                    class="menu-link"
                    href="MapaServlet">

                    <i class="bi bi-geo-alt"></i>
                    <span>Mapa en Vivo</span>
                </a>

                <a
                    class="menu-link"
                    href="RepartidorServlet">

                    <i class="bi bi-person-badge"></i>
                    <span>Repartidores</span>
                </a>

                <a
                    class="menu-link"
                    href="ClienteServlet">

                    <i class="bi bi-people"></i>
                    <span>Clientes</span>
                </a>

                <a
                    class="menu-link"
                    href="ReporteServlet">

                    <i class="bi bi-bar-chart-line"></i>
                    <span>Reportes</span>
                </a>

            </nav>

        </div>

        <div class="sidebar-footer">

            <div class="sidebar-decoration"></div>

            <a
                class="new-button"
                href="PedidoServlet#formularioPedido">

                <i class="bi bi-plus-lg"></i>
                <span>Nuevo Despacho</span>
            </a>

        </div>

    </aside>

    <!-- =====================================================
         CONTENIDO PRINCIPAL
    ====================================================== -->
    <main class="main">

        <!-- TOPBAR -->
        <header class="topbar">

            <div class="topbar-title">

                <span class="eyebrow">
                    Panel de control
                </span>

                <h1>Dashboard</h1>

            </div>

            <div class="top-actions">

                <div class="search-box">

                    <i class="bi bi-search"></i>

                    <input
                        type="text"
                        placeholder="Buscar pedido o unidad..."
                        aria-label="Buscar pedido o unidad">

                    <span class="search-shortcut">
                        Ctrl K
                    </span>

                </div>

                <button
                    class="top-icon notification-button"
                    type="button"
                    aria-label="Notificaciones">

                    <i class="bi bi-bell"></i>

                    <span class="notification-dot">
                        3
                    </span>
                </button>

                <button
                    class="top-icon"
                    type="button"
                    aria-label="Configuración">

                    <i class="bi bi-gear"></i>
                </button>

                <a href="LogoutServlet" class="profile logout-profile">

    <div class="avatar">A</div>

    <div class="profile-info">
        <strong>Administrador</strong>
        <span>Cerrar sesión</span>
    </div>

    <i class="bi bi-box-arrow-right"></i>

</a>

            </div>

        </header>

        <!-- =====================================================
             INDICADORES PRINCIPALES
        ====================================================== -->
        <section class="stats">

            <!-- PEDIDOS EN PROGRESO -->
            <article class="stat-card stat-blue">

                <div class="stat-top">

                    <div class="stat-icon">
                        <i class="bi bi-clipboard2-pulse"></i>
                    </div>

                    <span class="stat-status">
                        En movimiento
                    </span>

                </div>

                <div class="stat-content">

                    <span class="stat-label">
                        Pedidos en Progreso
                    </span>

                    <div class="stat-number-row">

                        <h3>
                            <%= pedidosEnProgreso != null
                                    ? pedidosEnProgreso
                                    : 0 %>
                        </h3>

                        <span class="trend neutral">
                            Actual
                        </span>

                    </div>

                    <p>
                        Datos actualizados desde PostgreSQL
                    </p>

                </div>

                <div class="stat-progress">
                    <span></span>
                </div>

            </article>

            <!-- ENTREGAS COMPLETADAS -->
            <article class="stat-card stat-green">

                <div class="stat-top">

                    <div class="stat-icon">
                        <i class="bi bi-check-circle"></i>
                    </div>

                    <span class="stat-status">
                        Completado
                    </span>

                </div>

                <div class="stat-content">

                    <span class="stat-label">
                        Entregas Completadas
                    </span>

                    <div class="stat-number-row">

                        <h3>
                            <%= pedidosCompletados != null
                                    ? pedidosCompletados
                                    : 0 %>
                        </h3>

                        <span class="trend positive">
                            <i class="bi bi-arrow-up"></i>
                            18%
                        </span>

                    </div>

                    <p>
                        Pedidos finalizados correctamente
                    </p>

                </div>

                <div class="stat-progress">
                    <span></span>
                </div>

            </article>

            <!-- CLIENTES REGISTRADOS -->
            <article class="stat-card stat-purple">

                <div class="stat-top">

                    <div class="stat-icon">
                        <i class="bi bi-people"></i>
                    </div>

                    <span class="stat-status">
                        Registrados
                    </span>

                </div>

                <div class="stat-content">

                    <span class="stat-label">
                        Clientes Registrados
                    </span>

                    <div class="stat-number-row">

                        <h3>
                            <%= totalClientes != null
                                    ? totalClientes
                                    : 0 %>
                        </h3>

                        <span class="trend positive">
                            <i class="bi bi-arrow-up"></i>
                            8%
                        </span>

                    </div>

                    <p>
                        Clientes almacenados en el sistema
                    </p>

                </div>

                <div class="stat-progress">
                    <span></span>
                </div>

            </article>

            <!-- INCIDENTES ACTIVOS -->
            <article class="stat-card stat-red">

                <div class="stat-top">

                    <div class="stat-icon">
                        <i class="bi bi-exclamation-triangle"></i>
                    </div>

                    <span class="stat-status alert">
                        Atención
                    </span>

                </div>

                <div class="stat-content">

                    <span class="stat-label">
                        Incidentes Activos
                    </span>

                    <div class="stat-number-row">

                        <h3>
                            <%= incidencias != null
                                    ? incidencias
                                    : 0 %>
                        </h3>

                        <span class="trend negative">
                            Prioridad alta
                        </span>

                    </div>

                    <p>
                        Requieren atención inmediata
                    </p>

                </div>

                <div class="stat-progress">
                    <span></span>
                </div>

            </article>

            <!-- REPARTIDORES EN RUTA -->
            <article class="stat-card stat-orange">

                <div class="stat-top">

                    <div class="stat-icon">
                        <i class="bi bi-truck"></i>
                    </div>

                    <span class="stat-status">
                        En ruta
                    </span>

                </div>

                <div class="stat-content">

                    <span class="stat-label">
                        Repartidores en Ruta
                    </span>

                    <div class="stat-number-row">

                        <h3>
                            <%= repartidoresEnRuta != null
                                    ? repartidoresEnRuta
                                    : 0 %>
                        </h3>

                        <span class="trend neutral">
                            Activos
                        </span>

                    </div>

                    <p>
                        Conductores con despacho activo
                    </p>

                </div>

                <div class="stat-progress">
                    <span></span>
                </div>

            </article>

        </section>

        <!-- =====================================================
             MAPA Y DESPACHOS EN VIVO
        ====================================================== -->
        <section class="content-grid">

            <!-- MAPA OPERATIVO -->
            <article class="map-card dashboard-panel">

                <div class="section-header">

                    <div class="section-title-area">

                        <div class="section-icon blue">
                            <i class="bi bi-bezier2"></i>
                        </div>

                        <div>
                            <h2>Mapa Operativo</h2>

                            <p>
                                Seguimiento de despachos farmacéuticos activos
                            </p>
                        </div>

                    </div>

                    <a
                        class="section-link"
                        href="MapaServlet">

                        Ver mapa completo
                        <i class="bi bi-box-arrow-up-right"></i>
                    </a>

                </div>

                <div class="map-placeholder">

                    <div class="map-grid"></div>
                    <div class="map-radar radar-one"></div>
                    <div class="map-radar radar-two"></div>

                    <!-- LEYENDA -->
                    <div class="map-legend">

                        <strong>Leyenda</strong>

                        <div class="legend-item">
                            <span class="legend-dot blue"></span>
                            En ruta
                        </div>

                        <div class="legend-item">
                            <span class="legend-dot green"></span>
                            Entregado
                        </div>

                        <div class="legend-item">
                            <span class="legend-dot orange"></span>
                            En espera
                        </div>

                        <div class="legend-item">
                            <span class="legend-dot red"></span>
                            Incidente
                        </div>

                    </div>

                    <!-- RUTA DECORATIVA -->
                    <div class="route route-one"></div>
                    <div class="route route-two"></div>
                    <div class="route route-three"></div>

                    <!-- MARCADORES -->
                    <div class="map-marker marker-blue">
                        <i class="bi bi-truck"></i>
                    </div>

                    <div class="map-marker marker-green">
                        <i class="bi bi-check-lg"></i>
                    </div>

                    <div class="map-marker marker-orange">
                        <i class="bi bi-box-seam"></i>
                    </div>

                    <div class="map-marker marker-red">
                        <i class="bi bi-exclamation-lg"></i>
                    </div>

                    <div class="map-center">

                        <div class="center-pin">
                            <i class="bi bi-geo-alt-fill"></i>
                        </div>

                        <div class="map-summary">

                            <strong>
                                <%= pedidosEnProgreso != null
                                        ? pedidosEnProgreso
                                        : 0 %>
                            </strong>

                            <div>
                                <span>Despachos Activos</span>
                                <small>En movimiento</small>
                            </div>

                        </div>

                    </div>

                    <!-- CONTROLES VISUALES -->
                    <div class="map-controls">

                        <button type="button">
                            <i class="bi bi-plus-lg"></i>
                        </button>

                        <button type="button">
                            <i class="bi bi-dash-lg"></i>
                        </button>

                        <button type="button">
                            <i class="bi bi-crosshair"></i>
                        </button>

                    </div>

                    <!-- RESUMEN INFERIOR -->
                    <div class="map-status-bar">

                        <div>
                            <span class="status-dot blue"></span>

                            <strong>
                                <%= repartidoresEnRuta != null
                                        ? repartidoresEnRuta
                                        : 0 %>
                            </strong>

                            <small>En ruta</small>
                        </div>

                        <div>
                            <span class="status-dot orange"></span>
                            <strong>0</strong>
                            <small>En espera</small>
                        </div>

                        <div>
                            <span class="status-dot red"></span>

                            <strong>
                                <%= incidencias != null
                                        ? incidencias
                                        : 0 %>
                            </strong>

                            <small>Incidentes</small>
                        </div>

                    </div>

                </div>

            </article>

            <!-- DESPACHOS EN VIVO -->
            <article class="dispatch-card dashboard-panel">

                <div class="section-header dispatch-header">

                    <div class="section-title-area">

                        <div class="section-icon pulse">
                            <i class="bi bi-activity"></i>
                        </div>

                        <div>
                            <h2>Despachos en Vivo</h2>

                            <p>
                                Pedidos actualmente en progreso
                            </p>
                        </div>

                    </div>

                    <span class="live-badge">
                        <span></span>
                        En vivo
                    </span>

                </div>

                <div class="dispatch-list">

                    <%
                        if (pedidosActivos != null
                                && !pedidosActivos.isEmpty()) {

                            for (Pedido pedido : pedidosActivos) {
                    %>

                    <div class="dispatch-item stable">

                        <div class="dispatch-item-header">

                            <div>
                                <strong class="dispatch-number">
                                    Pedido #<%= pedido.getIdPedido() %>
                                </strong>

                                <span class="dispatch-product">
                                    <%= pedido.getProducto() %>
                                    - Lote <%= pedido.getLote() %>
                                </span>
                            </div>

                            <span class="route-badge">
                                En ruta
                            </span>

                        </div>

                        <div class="dispatch-information">

                            <div class="dispatch-data">

                                <i class="bi bi-building"></i>

                                <small>
                                    Cliente:
                                    <strong>
                                        <%= pedido.getCliente() %>
                                    </strong>
                                </small>

                            </div>

                            <div class="dispatch-data">

                                <i class="bi bi-person"></i>

                                <small>
                                    Repartidor:
                                    <strong>
                                        <%= pedido.getConductor() != null
                                                ? pedido.getConductor()
                                                : "Sin asignar" %>
                                    </strong>
                                </small>

                            </div>

                            <div class="dispatch-data temperature-data">

                                <i class="bi bi-thermometer-half"></i>

                                <small>
                                    Temperatura:
                                </small>

                                <span class="temperature-badge">
                                    <%= pedido.getTemperaturaMin() %> °C
                                    -
                                    <%= pedido.getTemperaturaMax() %> °C
                                </span>

                            </div>

                        </div>

                        <div class="dispatch-package">
                            <i class="bi bi-box-seam-fill"></i>
                            <span>+</span>
                        </div>

                    </div>

                    <%
                            }

                        } else {
                    %>

                    <div class="dispatch-empty">

                        <div class="empty-icon">
                            <i class="bi bi-inbox"></i>
                        </div>

                        <strong>Sin despachos activos</strong>

                        <span>
                            No existen pedidos en progreso.
                        </span>

                    </div>

                    <%
                        }
                    %>

                </div>

                <a
                    class="view-all"
                    href="PedidoServlet">

                    Ver todos los despachos
                    <i class="bi bi-arrow-right"></i>
                </a>

            </article>

        </section>

    </main>

</div>

</body>
</html>