<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MoviTrack - Repartidores</title>
    <link rel="stylesheet" href="css/repartidores.css">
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
            <a href="mapa.jsp">Mapa en Vivo</a>
            <a class="active" href="repartidores.jsp">Repartidores</a>
            <a href="ClienteServlet">Clientes</a>
            <a href="reportes.jsp">Reportes</a>
        </nav>

        <a class="new-button" href="#">+ Nuevo Repartidor</a>
    </aside>

    <main class="main">

        <header class="topbar">
            <div>
                <h1>Repartidores</h1>
                <p>Supervisión de conductores, unidades asignadas y estado operativo.</p>
            </div>

            <button class="primary-btn">+ Registrar Repartidor</button>
        </header>

        <section class="summary-grid">
            <div class="summary-card">
                <span>Total Repartidores</span>
                <h3>18</h3>
                <p class="success">12 activos hoy</p>
            </div>

            <div class="summary-card">
                <span>En Ruta</span>
                <h3>7</h3>
                <p class="success">Operando dentro de horario</p>
            </div>

            <div class="summary-card">
                <span>En Pausa</span>
                <h3>3</h3>
                <p class="warning">Esperando asignación</p>
            </div>

            <div class="summary-card">
                <span>Incidencias</span>
                <h3 class="danger">2</h3>
                <p class="danger-text">Requieren supervisión</p>
            </div>
        </section>

        <section class="content-grid">

            <div class="drivers-card">

                <div class="section-header">
                    <h2>Conductores Asignados</h2>
                    <input type="text" placeholder="Buscar repartidor...">
                </div>

                <table>
                    <thead>
                        <tr>
                            <th>Repartidor</th>
                            <th>Unidad</th>
                            <th>Ruta Actual</th>
                            <th>Estado</th>
                            <th>Última Actualización</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>

                    <tbody>
                        <tr>
                            <td>
                                <div class="driver-info">
                                    <div class="avatar-mini">A</div>
                                    <div>
                                        <strong>Andrew Parker</strong>
                                        <span>Lic. A-IIb</span>
                                    </div>
                                </div>
                            </td>
                            <td>UNI-204</td>
                            <td>ORD-8829-X</td>
                            <td><span class="status active">En ruta</span></td>
                            <td>09:34 AM</td>
                            <td>
                                <button class="action">Ver</button>
                                <button class="action assign">Asignar</button>
                            </td>
                        </tr>

                        <tr>
                            <td>
                                <div class="driver-info">
                                    <div class="avatar-mini green">S</div>
                                    <div>
                                        <strong>Samantha Lee</strong>
                                        <span>Lic. A-IIa</span>
                                    </div>
                                </div>
                            </td>
                            <td>UNI-118</td>
                            <td>ORD-8840-Y</td>
                            <td><span class="status pause">En parada</span></td>
                            <td>09:21 AM</td>
                            <td>
                                <button class="action">Ver</button>
                                <button class="action assign">Asignar</button>
                            </td>
                        </tr>

                        <tr>
                            <td>
                                <div class="driver-info">
                                    <div class="avatar-mini red">T</div>
                                    <div>
                                        <strong>Tom Rivera</strong>
                                        <span>Lic. A-IIIc</span>
                                    </div>
                                </div>
                            </td>
                            <td>UNI-310</td>
                            <td>ORD-9022-A</td>
                            <td><span class="status critical">Incidencia</span></td>
                            <td>08:44 AM</td>
                            <td>
                                <button class="action">Ver</button>
                                <button class="action assign">Asignar</button>
                            </td>
                        </tr>
                    </tbody>
                </table>

            </div>

            <aside class="profile-card">
                <h2>Perfil Operativo</h2>
                <div class="profile-avatar">A</div>
                <h3>Andrew Parker</h3>
                <p>Repartidor activo</p>

                <div class="profile-row">
                    <span>Unidad</span>
                    <strong>UNI-204</strong>
                </div>

                <div class="profile-row">
                    <span>Pedidos asignados</span>
                    <strong>4</strong>
                </div>

                <div class="profile-row">
                    <span>Cumplimiento</span>
                    <strong>96%</strong>
                </div>

                <div class="profile-row">
                    <span>Temperatura promedio</span>
                    <strong>4.5 °C</strong>
                </div>

                <button class="profile-btn">Ver historial</button>
            </aside>

        </section>

    </main>

</div>

</body>
</html>
