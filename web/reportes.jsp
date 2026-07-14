<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="modelo.Pedido"%>
<%@page import="modelo.Repartidor"%>

<%
    Integer totalPedidos =
            (Integer) request.getAttribute("totalPedidos");

    Integer pedidosCompletados =
            (Integer) request.getAttribute("pedidosCompletados");

    Integer pedidosEnProgreso =
            (Integer) request.getAttribute("pedidosEnProgreso");

    Integer incidencias =
            (Integer) request.getAttribute("incidencias");

    Integer pedidosCancelados =
            (Integer) request.getAttribute("pedidosCancelados");

    Integer totalClientes =
            (Integer) request.getAttribute("totalClientes");

    Integer totalRepartidores =
            (Integer) request.getAttribute("totalRepartidores");

    Integer repartidoresEnRuta =
            (Integer) request.getAttribute("repartidoresEnRuta");

    Integer repartidoresDisponibles =
            (Integer) request.getAttribute("repartidoresDisponibles");

    Double porcentajeExito =
            (Double) request.getAttribute("porcentajeExito");

    ArrayList<Pedido> pedidos =
            (ArrayList<Pedido>) request.getAttribute("pedidos");

    ArrayList<Repartidor> repartidores =
            (ArrayList<Repartidor>) request.getAttribute("repartidores");

    int totalPedidosValor =
            totalPedidos != null ? totalPedidos : 0;

    int completadosValor =
            pedidosCompletados != null ? pedidosCompletados : 0;

    int progresoValor =
            pedidosEnProgreso != null ? pedidosEnProgreso : 0;

    int incidenciasValor =
            incidencias != null ? incidencias : 0;

    int canceladosValor =
            pedidosCancelados != null ? pedidosCancelados : 0;

    int clientesValor =
            totalClientes != null ? totalClientes : 0;

    int repartidoresValor =
            totalRepartidores != null ? totalRepartidores : 0;

    int enRutaValor =
            repartidoresEnRuta != null ? repartidoresEnRuta : 0;

    int disponiblesValor =
            repartidoresDisponibles != null ? repartidoresDisponibles : 0;

    double exitoValor =
            porcentajeExito != null ? porcentajeExito : 0.0;
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>MoviTrack Admin | Reportes</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Poppins:wght@600;700&display=swap"
        rel="stylesheet">

    <link
        rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link rel="stylesheet" href="css/reportes.css?v=14">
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

                <a class="menu-link" href="RepartidorServlet">
                    <i class="bi bi-person-badge"></i>
                    <span>Repartidores</span>
                </a>

                <a class="menu-link" href="ClienteServlet">
                    <i class="bi bi-people"></i>
                    <span>Clientes</span>
                </a>

                <a class="menu-link active" href="ReporteServlet">
                    <i class="bi bi-bar-chart-line"></i>
                    <span>Reportes</span>
                </a>

            </nav>

        </div>

    </aside>

    <main class="main">

        <header class="topbar">

            <div class="topbar-title">
                <span class="eyebrow">Inteligencia logística</span>
                <h1>Reportes Operativos</h1>

                <p>
                    Indicadores reales de pedidos, clientes,
                    repartidores e incidencias del sistema.
                </p>
            </div>

            <div class="top-actions">

                <a
                    class="secondary-action-btn"
                    href="PedidoServlet#formularioPedido">

                    <i class="bi bi-plus-circle"></i>
                    Nuevo Despacho
                </a>

                <button
                    type="button"
                    class="primary-btn"
                    onclick="window.print()">

                    <i class="bi bi-printer"></i>
                    Imprimir reporte
                </button>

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

        <section class="report-intro">

            <div class="report-intro-icon">
                <i class="bi bi-graph-up-arrow"></i>
            </div>

            <div>
                <h2>Centro de inteligencia logística</h2>

                <p>
                    Analice el estado actual de la operación
                    y filtre los pedidos registrados en MoviTrack.
                </p>
            </div>

            <div class="report-sync">
                <i class="bi bi-database-check"></i>

                <div>
                    <strong>Datos sincronizados</strong>
                    <span>Fuente: PostgreSQL</span>
                </div>
            </div>

        </section>

        <section class="filter-card">

            <div class="filter-title">
                <div>
                    <i class="bi bi-sliders"></i>

                    <span>
                        <strong>Filtros del reporte</strong>
                        <small>Refine la información mostrada</small>
                    </span>
                </div>
            </div>

            <div class="filter-grid">

                <div class="filter-group">

                    <label for="filtroEstado">
                        Estado del pedido
                    </label>

                    <div class="filter-control">
                        <i class="bi bi-activity"></i>

                        <select
                            id="filtroEstado"
                            onchange="filtrarTabla()">

                            <option value="">Todos los estados</option>
                            <option value="en progreso">En progreso</option>
                            <option value="completado">Completado</option>
                            <option value="cancelado">Cancelado</option>
                            <option value="incidencia">Incidencia</option>

                        </select>

                        <i class="bi bi-chevron-down filter-arrow"></i>
                    </div>

                </div>

                <div class="filter-group">

                    <label for="filtroRepartidor">
                        Repartidor
                    </label>

                    <div class="filter-control">
                        <i class="bi bi-person-badge"></i>

                        <select
                            id="filtroRepartidor"
                            onchange="filtrarTabla()">

                            <option value="">Todos los repartidores</option>

                            <%
                                if (repartidores != null) {

                                    for (Repartidor repartidor
                                            : repartidores) {
                            %>

                            <option
                                value="<%= repartidor.getNombres().toLowerCase() %>">

                                <%= repartidor.getNombres() %>
                            </option>

                            <%
                                    }
                                }
                            %>

                        </select>

                        <i class="bi bi-chevron-down filter-arrow"></i>
                    </div>

                </div>

                <div class="filter-group">

                    <label for="buscarReporte">
                        Buscar
                    </label>

                    <div class="filter-control">
                        <i class="bi bi-search"></i>

                        <input
                            type="text"
                            id="buscarReporte"
                            placeholder="Cliente, producto, lote..."
                            onkeyup="filtrarTabla()">
                    </div>

                </div>

            </div>

        </section>

        <section class="summary-grid">

            <article class="summary-card summary-blue">

                <div class="summary-icon">
                    <i class="bi bi-box-seam"></i>
                </div>

                <div>
                    <span>Pedidos totales</span>
                    <h3><%= totalPedidosValor %></h3>
                    <p>Registros almacenados</p>
                </div>

            </article>

            <article class="summary-card summary-green">

                <div class="summary-icon">
                    <i class="bi bi-check2-circle"></i>
                </div>

                <div>
                    <span>Pedidos completados</span>
                    <h3><%= completadosValor %></h3>
                    <p><%= String.format("%.1f", exitoValor) %>% de cumplimiento</p>
                </div>

            </article>

            <article class="summary-card summary-orange">

                <div class="summary-icon">
                    <i class="bi bi-truck"></i>
                </div>

                <div>
                    <span>En progreso</span>
                    <h3><%= progresoValor %></h3>
                    <p>Despachos activos</p>
                </div>

            </article>

            <article class="summary-card summary-red">

                <div class="summary-icon">
                    <i class="bi bi-exclamation-triangle"></i>
                </div>

                <div>
                    <span>Incidencias</span>
                    <h3><%= incidenciasValor %></h3>
                    <p>Requieren atención</p>
                </div>

            </article>

        </section>

        <section class="analytics-grid">

            <article class="chart-card chart-large">

                <div class="section-header">

                    <div class="section-title-area">
                        <div class="section-icon">
                            <i class="bi bi-bar-chart"></i>
                        </div>

                        <div>
                            <h2>Estado de pedidos</h2>
                            <p>Distribución actual de la operación.</p>
                        </div>
                    </div>

                    <span class="chart-badge">
                        <i class="bi bi-database-check"></i>
                        Datos reales
                    </span>

                </div>

                <div class="chart-container">
                    <canvas id="pedidosChart"></canvas>
                </div>

            </article>

            <article class="chart-card">

                <div class="section-header">

                    <div class="section-title-area">
                        <div class="section-icon purple">
                            <i class="bi bi-pie-chart"></i>
                        </div>

                        <div>
                            <h2>Cumplimiento</h2>
                            <p>Pedidos completados frente al total.</p>
                        </div>
                    </div>

                </div>

                <div class="donut-wrapper">
                    <canvas id="cumplimientoChart"></canvas>

                    <div class="donut-center">
                        <strong><%= String.format("%.1f", exitoValor) %>%</strong>
                        <span>Éxito</span>
                    </div>
                </div>

                <div class="chart-legend">

                    <div>
                        <span class="legend-dot success"></span>
                        <p>Completados</p>
                        <strong><%= completadosValor %></strong>
                    </div>

                    <div>
                        <span class="legend-dot neutral"></span>
                        <p>Otros estados</p>
                        <strong><%= totalPedidosValor - completadosValor %></strong>
                    </div>

                </div>

            </article>

        </section>

        <section class="analytics-grid secondary-grid">

            <article class="chart-card">

                <div class="section-header">

                    <div class="section-title-area">
                        <div class="section-icon green">
                            <i class="bi bi-people"></i>
                        </div>

                        <div>
                            <h2>Recursos registrados</h2>
                            <p>Clientes y repartidores del sistema.</p>
                        </div>
                    </div>

                </div>

                <div class="metric-list">

                    <div>
                        <span>
                            <i class="bi bi-building"></i>
                            Clientes
                        </span>

                        <strong><%= clientesValor %></strong>
                    </div>

                    <div>
                        <span>
                            <i class="bi bi-person-badge"></i>
                            Repartidores
                        </span>

                        <strong><%= repartidoresValor %></strong>
                    </div>

                    <div>
                        <span>
                            <i class="bi bi-truck"></i>
                            En ruta
                        </span>

                        <strong><%= enRutaValor %></strong>
                    </div>

                    <div>
                        <span>
                            <i class="bi bi-person-check"></i>
                            Disponibles
                        </span>

                        <strong><%= disponiblesValor %></strong>
                    </div>

                </div>

            </article>

            <article class="chart-card">

                <div class="section-header">

                    <div class="section-title-area">
                        <div class="section-icon orange">
                            <i class="bi bi-clipboard-data"></i>
                        </div>

                        <div>
                            <h2>Resumen operativo</h2>
                            <p>Lectura rápida de los estados críticos.</p>
                        </div>
                    </div>

                </div>

                <div class="metric-list">

                    <div>
                        <span>
                            <i class="bi bi-check2-circle"></i>
                            Completados
                        </span>

                        <strong><%= completadosValor %></strong>
                    </div>

                    <div>
                        <span>
                            <i class="bi bi-hourglass-split"></i>
                            En progreso
                        </span>

                        <strong><%= progresoValor %></strong>
                    </div>

                    <div>
                        <span>
                            <i class="bi bi-x-circle"></i>
                            Cancelados
                        </span>

                        <strong><%= canceladosValor %></strong>
                    </div>

                    <div>
                        <span>
                            <i class="bi bi-exclamation-triangle"></i>
                            Incidencias
                        </span>

                        <strong><%= incidenciasValor %></strong>
                    </div>

                </div>

            </article>

        </section>

        <section class="table-card">

            <div class="section-header">

                <div class="section-title-area">
                    <div class="section-icon">
                        <i class="bi bi-table"></i>
                    </div>

                    <div>
                        <h2>Detalle de pedidos</h2>
                        <p>Información actualizada del sistema.</p>
                    </div>
                </div>

                <span class="record-count">
                    <i class="bi bi-database-check"></i>
                    <%= pedidos != null ? pedidos.size() : 0 %> registros
                </span>

            </div>

            <div class="table-wrapper">

                <table id="tablaReportes">

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Cliente</th>
                            <th>Producto</th>
                            <th>Lote</th>
                            <th>Repartidor</th>
                            <th>Temperatura</th>
                            <th>Estado</th>
                        </tr>
                    </thead>

                    <tbody>

                    <%
                        if (pedidos != null
                                && !pedidos.isEmpty()) {

                            for (Pedido pedido : pedidos) {

                                String claseEstado = "progress";

                                if ("Completado".equalsIgnoreCase(
                                        pedido.getEstado())) {

                                    claseEstado = "done";

                                } else if ("Cancelado".equalsIgnoreCase(
                                        pedido.getEstado())) {

                                    claseEstado = "cancelled";

                                } else if ("Incidencia".equalsIgnoreCase(
                                        pedido.getEstado())) {

                                    claseEstado = "incident";
                                }
                    %>

                        <tr
                            data-estado="<%= pedido.getEstado() != null
                                    ? pedido.getEstado().toLowerCase()
                                    : "" %>"
                            data-repartidor="<%= pedido.getConductor() != null
                                    ? pedido.getConductor().toLowerCase()
                                    : "" %>">

                            <td>
                                <span class="order-id">
                                    #<%= pedido.getIdPedido() %>
                                </span>
                            </td>

                            <td>
                                <div class="table-primary">
                                    <i class="bi bi-building"></i>
                                    <%= pedido.getCliente() %>
                                </div>
                            </td>

                            <td>
                                <%= pedido.getProducto() %>
                            </td>

                            <td>
                                <span class="lot-badge">
                                    <%= pedido.getLote() %>
                                </span>
                            </td>

                            <td>
                                <div class="driver-cell">
                                    <span class="driver-avatar">
                                        <i class="bi bi-person"></i>
                                    </span>

                                    <%= pedido.getConductor() != null
                                            ? pedido.getConductor()
                                            : "Sin asignar" %>
                                </div>
                            </td>

                            <td>
                                <span class="temperature-range">
                                    <i class="bi bi-thermometer-half"></i>

                                    <%= pedido.getTemperaturaMin() %> °C
                                    -
                                    <%= pedido.getTemperaturaMax() %> °C
                                </span>
                            </td>

                            <td>
                                <span class="status <%= claseEstado %>">
                                    <span></span>
                                    <%= pedido.getEstado() %>
                                </span>
                            </td>

                        </tr>

                    <%
                            }

                        } else {
                    %>

                        <tr>
                            <td colspan="7">

                                <div class="empty-table">
                                    <i class="bi bi-inbox"></i>
                                    <strong>No existen pedidos registrados</strong>
                                    <span>Los registros aparecerán aquí.</span>
                                </div>

                            </td>
                        </tr>

                    <%
                        }
                    %>

                    </tbody>

                </table>

            </div>

        </section>

    </main>

</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>
    const pedidosChart = new Chart(
        document.getElementById("pedidosChart"),
        {
            type: "bar",

            data: {
                labels: [
                    "Completados",
                    "En progreso",
                    "Cancelados",
                    "Incidencias"
                ],

                datasets: [{
                    label: "Pedidos",
                    data: [
                        <%= completadosValor %>,
                        <%= progresoValor %>,
                        <%= canceladosValor %>,
                        <%= incidenciasValor %>
                    ],
                    backgroundColor: [
                        "rgba(63,138,99,.78)",
                        "rgba(57,121,184,.78)",
                        "rgba(170,118,64,.78)",
                        "rgba(184,90,90,.78)"
                    ],
                    borderRadius: 10,
                    borderSkipped: false
                }]
            },

            options: {
                responsive: true,
                maintainAspectRatio: false,

                plugins: {
                    legend: {
                        display: false
                    }
                },

                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            precision: 0
                        },
                        grid: {
                            color: "rgba(110,125,141,.10)"
                        }
                    },

                    x: {
                        grid: {
                            display: false
                        }
                    }
                }
            }
        }
    );

    const cumplimientoChart = new Chart(
        document.getElementById("cumplimientoChart"),
        {
            type: "doughnut",

            data: {
                labels: [
                    "Completados",
                    "Otros estados"
                ],

                datasets: [{
                    data: [
                        <%= completadosValor %>,
                        <%= Math.max(totalPedidosValor - completadosValor, 0) %>
                    ],
                    backgroundColor: [
                        "rgba(63,138,99,.88)",
                        "rgba(223,230,238,.95)"
                    ],
                    borderWidth: 0,
                    hoverOffset: 4
                }]
            },

            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: "72%",

                plugins: {
                    legend: {
                        display: false
                    }
                }
            }
        }
    );

    function actualizarGraficosDesdeTabla() {

        const filasVisibles = Array.from(
                document.querySelectorAll(
                        "#tablaReportes tbody tr[data-estado]"
                )
        ).filter(function (fila) {
            return fila.style.display !== "none";
        });

        const conteos = {
            completado: 0,
            "en progreso": 0,
            cancelado: 0,
            incidencia: 0
        };

        filasVisibles.forEach(function (fila) {
            const estadoFila = (fila.dataset.estado || "").trim();

            if (Object.prototype.hasOwnProperty.call(conteos, estadoFila)) {
                conteos[estadoFila]++;
            }
        });

        pedidosChart.data.datasets[0].data = [
            conteos.completado,
            conteos["en progreso"],
            conteos.cancelado,
            conteos.incidencia
        ];
        pedidosChart.update();

        const totalVisible = filasVisibles.length;
        const completadosVisibles = conteos.completado;
        const otrosVisibles = Math.max(totalVisible - completadosVisibles, 0);

        cumplimientoChart.data.datasets[0].data = [
            completadosVisibles,
            otrosVisibles
        ];
        cumplimientoChart.update();

        const porcentajeVisible = totalVisible > 0
                ? (completadosVisibles * 100) / totalVisible
                : 0;

        const centroDonut = document.querySelector(".donut-center strong");
        if (centroDonut) {
            centroDonut.textContent = porcentajeVisible.toFixed(1) + "%";
        }

        const leyendaValores = document.querySelectorAll(".chart-legend strong");
        if (leyendaValores.length >= 2) {
            leyendaValores[0].textContent = completadosVisibles;
            leyendaValores[1].textContent = otrosVisibles;
        }
    }

    function filtrarTabla() {

        const estado = document
                .getElementById("filtroEstado")
                .value
                .toLowerCase();

        const repartidor = document
                .getElementById("filtroRepartidor")
                .value
                .toLowerCase();

        const busqueda = document
                .getElementById("buscarReporte")
                .value
                .toLowerCase()
                .trim();

        const filas = document.querySelectorAll(
                "#tablaReportes tbody tr[data-estado]"
        );

        filas.forEach(function (fila) {
            const texto = fila.textContent.toLowerCase();
            const estadoFila = (fila.dataset.estado || "").toLowerCase();
            const repartidorFila = (fila.dataset.repartidor || "").toLowerCase();

            const coincideEstado = estado === "" || estadoFila === estado;
            const coincideRepartidor = repartidor === "" || repartidorFila === repartidor;
            const coincideBusqueda = busqueda === "" || texto.includes(busqueda);

            fila.style.display = coincideEstado
                    && coincideRepartidor
                    && coincideBusqueda
                    ? ""
                    : "none";
        });

        actualizarGraficosDesdeTabla();
    }

</script>

</body>
</html>