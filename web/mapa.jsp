<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MoviTrack - Mapa en Vivo</title>

    <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css"/>
    <link rel="stylesheet" href="https://unpkg.com/leaflet-routing-machine/dist/leaflet-routing-machine.css"/>
    <link rel="stylesheet" href="css/mapa.css">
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
            <a href="DashboardServlet">Dashboard</a>
            <a href="PedidoServlet">Pedidos</a>
            <a class="active" href="mapa.jsp">Mapa en Vivo</a>
            <a href="repartidores.jsp">Repartidores</a>
            <a href="ClienteServlet">Clientes</a>
            <a href="reportes.jsp">Reportes</a>
        </nav>

        <a class="new-button" href="pedidos.jsp">+ Nuevo Despacho</a>
    </aside>

    <main class="main">

        <header class="topbar">
            <div>
                <h1>Monitoreo</h1>
                <p>Monitoreo en tiempo real de rutas, conductores, entregas y alertas.</p>
            </div>

            <div class="top-actions">
                <input type="text" placeholder="Buscar pedido, conductor o unidad...">
                <span>🔔</span>
                <span>⚙️</span>
                <div class="avatar">A</div>
            </div>
        </header>

        <section class="dispatch-layout">

            <aside class="drivers-panel">
                <h2>Conductores</h2>

                <div class="driver-card active-driver">
                    <div class="driver-avatar">A</div>
                    <div>
                        <h3>Andrew</h3>
                        <p>En ruta</p>
                        <small>Actualizado 9:34 AM</small>
                    </div>
                </div>

                <div class="driver-card">
                    <div class="driver-avatar green">S</div>
                    <div>
                        <h3>Samantha</h3>
                        <p>En parada</p>
                        <small>Actualizado 9:21 AM</small>
                    </div>
                </div>

                <div class="driver-card alert-driver">
                    <div class="driver-avatar red">T</div>
                    <div>
                        <h3>Tom</h3>
                        <p>Retrasado</p>
                        <small>Actualizado 8:44 AM</small>
                    </div>
                </div>
            </aside>

            <section class="map-section">

                <div class="map-toolbar">
                    <button class="tab active-tab">Ruta 1</button>
                    <button class="tab">Ruta 2</button>
                    <button class="tab">Incidentes</button>
                </div>

                <div id="liveMap"></div>

                <div class="route-table">
                    <table>
                        <thead>
                            <tr>
                                <th>Ruta</th>
                                <th>Conductor</th>
                                <th>Estado</th>
                                <th>ETA</th>
                                <th>Resultado</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>ORD-8829-X</td>
                                <td>Andrew</td>
                                <td><span class="status ok">En ruta</span></td>
                                <td>10:00 AM</td>
                                <td><span class="badge done">Completado</span></td>
                            </tr>
                            <tr>
                                <td>ORD-8840-Y</td>
                                <td>Samantha</td>
                                <td><span class="status stop">En parada</span></td>
                                <td>10:25 AM</td>
                                <td><span class="badge pending">Pendiente</span></td>
                            </tr>
                            <tr>
                                <td>ORD-9022-A</td>
                                <td>Tom</td>
                                <td><span class="status fail">Retrasado</span></td>
                                <td>Retrasado</td>
                                <td><span class="badge failed">Fallido</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>

            </section>

        </section>

    </main>

</div>

<script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
<script src="https://unpkg.com/leaflet-routing-machine/dist/leaflet-routing-machine.js"></script>

<script>

var map = L.map('liveMap').setView([-12.0464, -77.0428], 13);

L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
    attribution: 'MoviTrack Logistics'
}).addTo(map);

/* ========= RUTA 1 ========= */

L.Routing.control({
    waypoints: [
        L.latLng(-12.055, -77.060),
        L.latLng(-12.050, -77.050),
        L.latLng(-12.046, -77.042),
        L.latLng(-12.040, -77.035)
    ],

    routeWhileDragging: false,
    addWaypoints: false,
    draggableWaypoints: false,

    lineOptions: {
        styles: [{
            color: '#1565c0',
            opacity: 0.9,
            weight: 6
        }]
    },

    createMarker: function(i, wp) {

        if(i === 0){
            return L.marker(wp.latLng)
            .bindPopup("Andrew - Inicio de Ruta");
        }

        if(i === 3){
            return L.marker(wp.latLng)
            .bindPopup("Hospital San Gabriel");
        }

        return L.marker(wp.latLng)
        .bindPopup("Punto de Control");
    }

}).addTo(map);

/* ========= RUTA 2 ========= */

L.Routing.control({
    waypoints: [
        L.latLng(-12.060, -77.030),
        L.latLng(-12.052, -77.025),
        L.latLng(-12.044, -77.020),
        L.latLng(-12.038, -77.018)
    ],

    routeWhileDragging: false,
    addWaypoints: false,
    draggableWaypoints: false,

    lineOptions: {
        styles: [{
            color: '#dc2626',
            opacity: 0.9,
            weight: 6
        }]
    },

    createMarker: function(i, wp) {

        if(i === 0){
            return L.marker(wp.latLng)
            .bindPopup("Tom - Ruta Crítica");
        }

        if(i === 3){
            return L.marker(wp.latLng)
            .bindPopup("Destino con Alerta");
        }

        return L.marker(wp.latLng)
        .bindPopup("Control");
    }

}).addTo(map);

</script>

</body>
</html>