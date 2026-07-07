<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MoviTrack - Dashboard</title>
    <link rel="stylesheet" href="css/dashboard.css">
</head>

<body>

<div class="app">

    <aside class="sidebar">

        <div class="brand">
            <div class="brand-icon">🚚</div>
            <div>
                <h2>MoviTrack Admin</h2>
                <span>LOGÍSTICA FARMACÉUTICA</span>
            </div>
        </div>

        <nav class="menu">
            <a class="active" href="DashboardServlet">Dashboard</a>
            <a href="PedidoServlet">Pedidos</a>
            <a href="mapa.jsp">Mapa en Vivo</a>
            <a href="repartidores.jsp">Repartidores</a>
            <a href="ClienteServlet">Clientes</a>
            <a href="reportes.jsp">Reportes</a>
        </nav>

        <a class="new-button" href="#">+ Nuevo Despacho</a>

    </aside>

    <main class="main">

        <header class="topbar">
            <h1>Dashboard</h1>

            <div class="top-actions">
                <input type="text" placeholder="Buscar pedido o unidad...">
                <span>🔔</span>
                <span>⚙️</span>
                <div class="avatar">A</div>
            </div>
        </header>

<section class="stats">

    <div class="stat-card">
        <span>Pedidos en Progreso</span>
        <h3><%= request.getAttribute("pedidosEnProgreso") %></h3>
        <p class="success">↗ +4.2% vs ayer</p>
    </div>

    <div class="stat-card">
        <span>Entregas Completadas</span>
        <h3><%= request.getAttribute("pedidosCompletados") %></h3>
        <p class="success">↗ 98.6% tasa de éxito</p>
    </div>

    <div class="stat-card">
        <span>Clientes Registrados</span>
        <h3><%= request.getAttribute("totalClientes") %></h3>
        <p class="success">Datos actualizados desde PostgreSQL</p>
    </div>

    <div class="stat-card">
        <span>Incidentes Activos</span>
        <h3 class="danger">
            <%= request.getAttribute("incidencias") %>
        </h3>
        <p class="danger-text">⚠ Requiere atención inmediata</p>
    </div>

</section>

        <section class="content-grid">

            <div class="map-card">
                <div class="section-header">
                    <div>
                        <h2>Mapa de Calor de Entregas</h2>
                        <p>Densidad operativa regional en tiempo real</p>
                    </div>
                    <div class="tabs">
                        <button>Global</button>
                        <button>Urbano</button>
                    </div>
                </div>

                <div class="map-placeholder">
                    MAPA OPERATIVO
                </div>
            </div>

            <div class="dispatch-card">
                <h2>Despachos en Vivo</h2>
                <p>Monitoreo de cadena de frío</p>

                <div class="dispatch-item stable">
                    <strong>ORD-8829-X</strong>
                    <span>Vacunas ARN - Lote A-1</span>
                    <small>Estado: ESTABLE</small>
                </div>

                <div class="dispatch-item alert">
                    <strong>ORD-8840-Y</strong>
                    <span>Insulina Glargina</span>
                    <small>Estado: ALERTA</small>
                </div>

                <div class="dispatch-item critical">
                    <strong>ORD-9022-A</strong>
                    <span>Reactivos PCR</span>
                    <small>Estado: CRÍTICO</small>
                </div>

            </div>

        </section>

    </main>

</div>

</html>
</body>
