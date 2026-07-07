<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MoviTrack - Reportes</title>
    <link rel="stylesheet" href="css/reportes.css">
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
            <a href="repartidores.jsp">Repartidores</a>
            <a href="ClienteServlet">Clientes</a>
            <a class="active" href="reportes.jsp">Reportes</a>
        </nav>

        <a class="new-button" href="pedidos.jsp">+ Nuevo Despacho</a>
    </aside>

    <main class="main">

        <header class="topbar">
            <div>
                <h1>Reportes</h1>
                <p>Indicadores operativos de entregas, incidencias y control de temperatura.</p>
            </div>

            <button class="primary-btn">Exportar Reporte</button>
        </header>

        <section class="filter-card">
            <div class="filter-group">
                <label>Periodo</label>
                <select>
                    <option>Últimos 7 días</option>
                    <option>Últimos 30 días</option>
                    <option>Este mes</option>
                    <option>Este año</option>
                </select>
            </div>

            <div class="filter-group">
                <label>Tipo de Reporte</label>
                <select>
                    <option>Operativo</option>
                    <option>Temperatura</option>
                    <option>Incidencias</option>
                    <option>Repartidores</option>
                </select>
            </div>

            <div class="filter-group">
                <label>Estado</label>
                <select>
                    <option>Todos</option>
                    <option>Completados</option>
                    <option>Pendientes</option>
                    <option>Con incidencia</option>
                </select>
            </div>
        </section>

        <section class="summary-grid">
            <div class="summary-card">
                <span>Entregas Totales</span>
                <h3>128</h3>
                <p class="success">+12% respecto al periodo anterior</p>
            </div>

            <div class="summary-card">
                <span>Entregas Exitosas</span>
                <h3>116</h3>
                <p class="success">90.6% de cumplimiento</p>
            </div>

            <div class="summary-card">
                <span>Alertas BPDT</span>
                <h3 class="danger">8</h3>
                <p class="danger-text">Temperatura fuera de rango</p>
            </div>

            <div class="summary-card">
                <span>Tiempo Promedio</span>
                <h3>42m</h3>
                <p class="warning">Promedio por despacho</p>
            </div>
        </section>

        <section class="content-grid">

            <div class="chart-card">
                <div class="section-header">
                    <h2>Rendimiento de Entregas</h2>
                    <span>Semana actual</span>
                </div>

                <div class="bar-chart">
                    <div class="bar-item">
                        <span>Lun</span>
                        <div class="bar"><div style="height:75%"></div></div>
                    </div>
                    <div class="bar-item">
                        <span>Mar</span>
                        <div class="bar"><div style="height:60%"></div></div>
                    </div>
                    <div class="bar-item">
                        <span>Mié</span>
                        <div class="bar"><div style="height:85%"></div></div>
                    </div>
                    <div class="bar-item">
                        <span>Jue</span>
                        <div class="bar"><div style="height:70%"></div></div>
                    </div>
                    <div class="bar-item">
                        <span>Vie</span>
                        <div class="bar"><div style="height:95%"></div></div>
                    </div>
                    <div class="bar-item">
                        <span>Sáb</span>
                        <div class="bar"><div style="height:50%"></div></div>
                    </div>
                    <div class="bar-item">
                        <span>Dom</span>
                        <div class="bar"><div style="height:40%"></div></div>
                    </div>
                </div>
            </div>

            <div class="chart-card">
                <div class="section-header">
                    <h2>Estado Operativo</h2>
                    <span>Resumen</span>
                </div>

                <div class="donut">
                    <div class="donut-center">
                        <strong>90%</strong>
                        <span>Éxito</span>
                    </div>
                </div>

                <div class="legend">
                    <div><span class="dot green"></span> Exitosas</div>
                    <div><span class="dot yellow"></span> Pendientes</div>
                    <div><span class="dot red"></span> Incidencias</div>
                </div>
            </div>

        </section>

        <section class="table-card">
            <div class="section-header">
                <h2>Últimos Reportes Generados</h2>
                <span>Historial</span>
            </div>

            <table>
                <thead>
                    <tr>
                        <th>Reporte</th>
                        <th>Periodo</th>
                        <th>Tipo</th>
                        <th>Generado por</th>
                        <th>Estado</th>
                    </tr>
                </thead>

                <tbody>
                    <tr>
                        <td>Reporte de Entregas Semanal</td>
                        <td>01/06 - 07/06</td>
                        <td>Operativo</td>
                        <td>Administrador</td>
                        <td><span class="status done">Disponible</span></td>
                    </tr>

                    <tr>
                        <td>Reporte de Temperatura BPDT</td>
                        <td>Mayo 2026</td>
                        <td>Temperatura</td>
                        <td>Supervisor Logístico</td>
                        <td><span class="status done">Disponible</span></td>
                    </tr>

                    <tr>
                        <td>Reporte de Incidencias</td>
                        <td>Últimos 30 días</td>
                        <td>Incidencias</td>
                        <td>Administrador</td>
                        <td><span class="status pending">En revisión</span></td>
                    </tr>
                </tbody>
            </table>
        </section>

    </main>

</div>

</body>
</html>
