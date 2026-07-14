<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="modelo.Pedido"%>

<%
    ArrayList<Pedido> pedidosActivos =
            (ArrayList<Pedido>) request.getAttribute("pedidosActivos");

    int totalActivos =
            pedidosActivos != null
            ? pedidosActivos.size()
            : 0;
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>MoviTrack Admin | Mapa en Vivo</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Poppins:wght@600;700&display=swap"
        rel="stylesheet">

    <link
        rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link
        rel="stylesheet"
        href="https://unpkg.com/leaflet/dist/leaflet.css">

    <link
        rel="stylesheet"
        href="https://unpkg.com/leaflet-routing-machine/dist/leaflet-routing-machine.css">

    <link rel="stylesheet" href="css/mapa.css?v=14">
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

                <a class="menu-link active" href="MapaServlet">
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

    <!-- CONTENIDO -->
    <main class="main">

        <!-- TOPBAR -->
        <header class="topbar">

            <div class="topbar-title">
                <span class="eyebrow">Centro de monitoreo</span>
                <h1>Mapa en Vivo</h1>

                <p>
                    Seguimiento operativo de pedidos, conductores
                    y entregas en progreso.
                </p>
            </div>

            <div class="top-actions">

                <div class="search-box">
                    <i class="bi bi-search"></i>

                    <input
                        type="text"
                        id="buscarRuta"
                        placeholder="Buscar pedido, conductor o cliente..."
                        aria-label="Buscar ruta"
                        onkeyup="filtrarRutas()">

                    <span class="search-shortcut">Ctrl K</span>
                </div>

                <a
                    class="primary-btn"
                    href="PedidoServlet#formularioPedido">

                    <i class="bi bi-plus-circle"></i>
                    <span>Nuevo Despacho</span>
                </a>

                <button
                    class="top-icon notification-button"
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

        <!-- INDICADORES -->
        <section class="monitor-summary">

            <article class="monitor-card">

                <div class="monitor-icon blue">
                    <i class="bi bi-truck"></i>
                </div>

                <div>
                    <span>Despachos activos</span>
                    <strong><%= totalActivos %></strong>
                    <small>En seguimiento</small>
                </div>

            </article>

            <article class="monitor-card">

                <div class="monitor-icon green">
                    <i class="bi bi-broadcast-pin"></i>
                </div>

                <div>
                    <span>Sistema GPS</span>
                    <strong>Online</strong>
                    <small>Monitoreo disponible</small>
                </div>

            </article>

            <article class="monitor-card">

                <div class="monitor-icon purple">
                    <i class="bi bi-thermometer-half"></i>
                </div>

                <div>
                    <span>Cadena de frío</span>
                    <strong>BPDT</strong>
                    <small>Control supervisado</small>
                </div>

            </article>

        </section>

        <!-- MAPA Y PANEL -->
        <section class="dispatch-layout">

            <!-- CONDUCTORES -->
            <aside class="drivers-panel">

                <div class="panel-heading">

                    <div>
                        <span>Operación actual</span>
                        <h2>Conductores en ruta</h2>
                    </div>

                    <span class="live-badge">
                        <span></span>
                        En vivo
                    </span>

                </div>

                <div class="driver-list">

                    <%
                        if (pedidosActivos != null
                                && !pedidosActivos.isEmpty()) {

                            for (Pedido pedido : pedidosActivos) {

                                String nombre =
                                        pedido.getConductor() != null
                                        && !pedido.getConductor().isEmpty()
                                        ? pedido.getConductor()
                                        : "Sin asignar";

                                String inicial =
                                        !"Sin asignar".equals(nombre)
                                        ? nombre.substring(0, 1).toUpperCase()
                                        : "R";
                    %>

                    <article class="driver-card">

                        <div class="driver-avatar">
                            <%= inicial %>
                        </div>

                        <div class="driver-details">

                            <div class="driver-title">

                                <h3><%= nombre %></h3>

                                <span class="driver-status">
                                    <span></span>
                                    En ruta
                                </span>

                            </div>

                            <p>
                                Pedido #<%= pedido.getIdPedido() %>
                            </p>

                            <small>
                                <i class="bi bi-building"></i>
                                <%= pedido.getCliente() %>
                            </small>

                            <small>
                                <i class="bi bi-thermometer-half"></i>

                                <%= pedido.getTemperaturaMin() %> °C
                                -
                                <%= pedido.getTemperaturaMax() %> °C
                            </small>

                        </div>

                    </article>

                    <%
                            }

                        } else {
                    %>

                    <div class="empty-drivers">

                        <div class="empty-icon">
                            <i class="bi bi-truck"></i>
                        </div>

                        <strong>Sin conductores activos</strong>

                        <span>
                            No existen pedidos en progreso.
                        </span>

                    </div>

                    <%
                        }
                    %>

                </div>

            </aside>

            <!-- MAPA -->
            <section class="map-section">

                <div class="map-heading">

                    <div class="map-title">

                        <div class="section-icon">
                            <i class="bi bi-map"></i>
                        </div>

                        <div>
                            <h2>Mapa operativo</h2>

                            <p>
                                Rutas activas desde el centro de distribución.
                            </p>
                        </div>

                    </div>

                    <div class="map-tabs">

                        <button
                            type="button"
                            class="tab active-tab">

                            <i class="bi bi-geo-alt-fill"></i>
                            Pedidos activos
                        </button>

                        <span class="route-count">
                            <%= totalActivos %> rutas
                        </span>

                    </div>

                </div>

                <div class="map-wrapper">

                    <div id="liveMap"></div>

                    <div class="map-overlay">

                        <div>
                            <span class="overlay-dot blue"></span>
                            <small>Centro logístico</small>
                        </div>

                        <div>
                            <span class="overlay-dot green"></span>
                            <small>Destino activo</small>
                        </div>

                        <div>
                            <span class="overlay-dot orange"></span>
                            <small>Ruta en progreso</small>
                        </div>

                    </div>

                </div>

                <!-- TABLA DE RUTAS -->
                <div class="route-table">

                    <div class="route-table-header">

                        <div>
                            <h3>Detalle de rutas</h3>
                            <p>Pedidos activos mostrados en el mapa.</p>
                        </div>

                        <span>
                            <i class="bi bi-arrow-repeat"></i>
                            Datos sincronizados
                        </span>

                    </div>

                    <div class="table-wrapper">

                        <table id="tablaRutas">

                            <thead>
                                <tr>
                                    <th>Pedido</th>
                                    <th>Cliente</th>
                                    <th>Conductor</th>
                                    <th>Destino</th>
                                    <th>Temperatura</th>
                                    <th>Estado</th>
                                </tr>
                            </thead>

                            <tbody>

                            <%
                                if (pedidosActivos != null
                                        && !pedidosActivos.isEmpty()) {

                                    for (Pedido pedido : pedidosActivos) {
                            %>

                                <tr>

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
                                        <div class="driver-table-cell">
                                            <span class="driver-mini-avatar">
                                                <i class="bi bi-person"></i>
                                            </span>

                                            <%= pedido.getConductor() != null
                                                    ? pedido.getConductor()
                                                    : "Sin asignar" %>
                                        </div>
                                    </td>

                                    <td>
                                        <span class="destination-cell">
                                            <i class="bi bi-geo-alt"></i>
                                            <%= pedido.getDireccionEntrega() %>
                                        </span>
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
                                        <span class="status ok">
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
                                    <td colspan="6">

                                        <div class="empty-table">
                                            <i class="bi bi-map"></i>

                                            <strong>
                                                No existen pedidos activos
                                            </strong>

                                            <span>
                                                Las rutas en progreso aparecerán aquí.
                                            </span>
                                        </div>

                                    </td>
                                </tr>

                            <%
                                }
                            %>

                            </tbody>

                        </table>

                    </div>

                </div>

            </section>

        </section>

    </main>

</div>

<script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>

<script
    src="https://unpkg.com/leaflet-routing-machine/dist/leaflet-routing-machine.js">
</script>

<script>

    const map = L.map("liveMap", {
        zoomControl: false
    }).setView(
        [-12.0464, -77.0428],
        12
    );

    L.control.zoom({
        position: "bottomright"
    }).addTo(map);

    L.tileLayer(
        "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
        {
            attribution:
                "© OpenStreetMap | MoviTrack Logistics"
        }
    ).addTo(map);

    const puntoOrigen = L.latLng(
        -12.0464,
        -77.0428
    );

    const colores = [
        "#3979b8",
        "#3f8a63",
        "#8a67aa",
        "#aa7640",
        "#b85a5a"
    ];

    const desplazamientos = [
        [0.020, 0.030],
        [-0.018, 0.025],
        [0.025, -0.025],
        [-0.022, -0.030],
        [0.010, -0.040]
    ];

    <%
        if (pedidosActivos != null
                && !pedidosActivos.isEmpty()) {

            int indiceMapa = 0;

            for (Pedido pedido : pedidosActivos) {

                String clienteSeguro =
                        pedido.getCliente() != null
                        ? pedido.getCliente()
                            .replace("\\", "\\\\")
                            .replace("\"", "\\\"")
                            .replace("\n", " ")
                            .replace("\r", " ")
                        : "Sin cliente";

                String conductorSeguro =
                        pedido.getConductor() != null
                        ? pedido.getConductor()
                            .replace("\\", "\\\\")
                            .replace("\"", "\\\"")
                            .replace("\n", " ")
                            .replace("\r", " ")
                        : "Sin asignar";

                String direccionSegura =
                        pedido.getDireccionEntrega() != null
                        ? pedido.getDireccionEntrega()
                            .replace("\\", "\\\\")
                            .replace("\"", "\\\"")
                            .replace("\n", " ")
                            .replace("\r", " ")
                        : "Sin dirección";
    %>

    (function () {

        const indice = <%= indiceMapa %>;

        const desplazamiento =
                desplazamientos[
                    indice % desplazamientos.length
                ];

        const destino = L.latLng(
            puntoOrigen.lat + desplazamiento[0],
            puntoOrigen.lng + desplazamiento[1]
        );

        const color =
                colores[indice % colores.length];

        L.Routing.control({

            waypoints: [
                puntoOrigen,
                destino
            ],

            routeWhileDragging: false,
            addWaypoints: false,
            draggableWaypoints: false,
            showAlternatives: false,
            fitSelectedRoutes: false,

            lineOptions: {
                styles: [
                    {
                        color: color,
                        opacity: 0.78,
                        weight: 5
                    }
                ]
            },

            createMarker: function (i, waypoint) {

                if (i === 0) {

                    return L.marker(
                        waypoint.latLng
                    ).bindPopup(
                        "<strong>Centro de distribución</strong>"
                    );
                }

                return L.marker(
                    waypoint.latLng
                ).bindPopup(
                    "<strong>Pedido #<%= pedido.getIdPedido() %></strong>"
                    + "<br>Cliente: <%= clienteSeguro %>"
                    + "<br>Conductor: <%= conductorSeguro %>"
                    + "<br>Destino: <%= direccionSegura %>"
                    + "<br>Estado: En progreso"
                );
            }

        }).addTo(map);

    })();

    <%
                indiceMapa++;
            }
        }
    %>

    function filtrarRutas() {

        const texto = document
                .getElementById("buscarRuta")
                .value
                .toLowerCase()
                .trim();

        const filas = document.querySelectorAll(
                "#tablaRutas tbody tr"
        );

        filas.forEach(function (fila) {

            const contenido =
                    fila.textContent.toLowerCase();

            fila.style.display =
                    contenido.includes(texto)
                    ? ""
                    : "none";
        });
    }

    document.addEventListener("keydown", function (event) {

        if ((event.ctrlKey || event.metaKey)
                && event.key.toLowerCase() === "k") {

            event.preventDefault();

            document
                    .getElementById("buscarRuta")
                    .focus();
        }
    });

</script>

</body>
</html>