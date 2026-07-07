<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="modelo.Pedido"%>

<%
    ArrayList<Pedido> listaPedidos =
            (ArrayList<Pedido>) request.getAttribute("pedidos");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MoviTrack - Nuevo Despacho</title>
    <link rel="stylesheet" href="css/pedidos.css?v=10">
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
            <a class="active" href="pedidos.jsp">Pedidos</a>
            <a href="mapa.jsp">Mapa en Vivo</a>
            <a href="repartidores.jsp">Repartidores</a>
            <a href="ClienteServlet">Clientes</a>
            <a href="reportes.jsp">Reportes</a>
        </nav>

        <a class="new-button" href="pedidos.jsp">+ Nuevo Despacho</a>
    </aside>

    <main class="main">

        <header class="topbar">
            <h1>Nuevo Despacho</h1>

            <div class="top-actions">
                <input type="text" placeholder="Buscar pedido o unidad...">
                <span>🔔</span>
                <span>⚙️</span>
                <div class="avatar">A</div>
            </div>
        </header>

        <section class="page-title">
            <h2>Registrar Despacho</h2>
            <p>
                Complete los detalles a continuación para iniciar una nueva secuencia de transporte farmacéutico.
                Todas las pautas de temperatura deben cumplir con los estándares BPDT.
            </p>
        </section>

        <form class="dispatch-form" action="PedidoServlet" method="post">

            <div class="form-card">
                <h3>👥 Cliente y Destino</h3>

                <div class="form-grid">
                    <div class="form-group">
                        <label>Cliente / Hospital</label>
                        <input type="text" name="cliente" placeholder="Ej. Hospital Central Norte">
                    </div>

                    <div class="form-group">
                        <label>Dirección de Entrega</label>
                        <input type="text" name="direccion" placeholder="Ej. Av. Salud 450, Ciudad">
                    </div>
                </div>
            </div>

            <div class="form-card">
                <h3>🧪 Detalles Farmacéuticos</h3>

                <div class="form-grid">
                    <div class="form-group">
                        <label>Producto Farmacéutico</label>
                        <input type="text" name="producto" placeholder="Ej. Vacuna V-19 Bivalente">
                    </div>

                    <div class="form-group small">
                        <label>Número de Lote</label>
                        <input type="text" name="lote" placeholder="Ej. L-99824X">
                    </div>
                </div>

                <div class="temperature-box">
                    <h4>🌡 Rango de Temperatura Requerido (BPDT)</h4>

                    <div class="temp-grid">
                        <div class="form-group">
                            <label>Mínima (°C)</label>
                            <input type="number" name="tempMin" placeholder="2">
                        </div>

                        <div class="form-group">
                            <label>Máxima (°C)</label>
                            <input type="number" name="tempMax" placeholder="8">
                        </div>
                    </div>
                </div>
            </div>

            <div class="form-card">
                <h3>🚛 Asignación Logística</h3>

                <div class="form-group">
                    <label>Conductor Asignado</label>
                    <input type="text" name="conductor" placeholder="Ej. Andrew Parker">
                    
                </div>
            </div>

            <div class="form-actions">
                <a href="dashboard.jsp" class="cancel-btn">Cancelar</a>
                <button type="submit" class="save-btn">💾 Guardar Pedido</button>
            </div>

        </form>

   <section class="table-card">

    <div class="section-header">
        <h2>Pedidos Registrados</h2>
        <span>Datos desde PostgreSQL</span>
    </div>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Cliente</th>
                <th>Producto</th>
                <th>Lote</th>
                <th>Conductor</th>
                <th>Temp.</th>
                <th>Estado</th>
                <th>Acciones</th>
            </tr>
        </thead>

        <tbody>
        <%
            if (listaPedidos != null && !listaPedidos.isEmpty()) {
                for (Pedido p : listaPedidos) {
        %>

            <tr>
                <td><%= p.getIdPedido() %></td>
                <td><%= p.getCliente() %></td>
                <td><%= p.getProducto() %></td>
                <td><%= p.getLote() %></td>
                <td><%= p.getConductor() %></td>
                <td><%= p.getTemperaturaMin() %>°C - <%= p.getTemperaturaMax() %>°C</td>
                <td><span class="status active"><%= p.getEstado() %></span></td>
                <td>
                    <a class="action"
                        href="PedidoServlet?accion=editar&id=<%= p.getIdPedido() %>">
                        Editar
                    </a>
                        
                    <a class="action delete"
                        href="PedidoServlet?accion=eliminar&id=<%= p.getIdPedido() %>"
                        onclick="return confirm('¿Desea eliminar este pedido?');">
                        Eliminar
                    </a>
                </td>
            </tr>

        <%
                }
            } else {
        %>

            <tr>
                <td colspan="7">No hay pedidos registrados.</td>
            </tr>

        <%
            }
        %>
        </tbody>
    </table>

</section>     
    </main>

</div>

</body>
</html>
