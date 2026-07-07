<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Pedido"%>

<%
    Pedido pedido = (Pedido) request.getAttribute("pedido");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MoviTrack - Editar Pedido</title>
    <link rel="stylesheet" href="css/pedidos.css">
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
            <a class="active" href="PedidoServlet">Pedidos</a>
            <a href="mapa.jsp">Mapa en Vivo</a>
            <a href="repartidores.jsp">Repartidores</a>
            <a href="ClienteServlet">Clientes</a>
            <a href="reportes.jsp">Reportes</a>
        </nav>

        <a class="new-button" href="PedidoServlet">+ Nuevo Despacho</a>
    </aside>

    <main class="main">

        <header class="topbar">
            <h1>Editar Pedido</h1>
            <a class="cancel-btn" href="PedidoServlet">← Volver</a>
        </header>

        <form class="dispatch-form" action="PedidoServlet" method="post">

            <input type="hidden" name="accion" value="actualizar">
            <input type="hidden" name="id" value="<%= pedido.getIdPedido() %>">

            <div class="form-card">
                <h3>👥 Cliente y Destino</h3>

                <div class="form-grid">
                    <div class="form-group">
                        <label>Cliente / Hospital</label>
                        <input type="text" name="cliente" value="<%= pedido.getCliente() %>" required>
                    </div>

                    <div class="form-group">
                        <label>Dirección de Entrega</label>
                        <input type="text" name="direccion" value="<%= pedido.getDireccionEntrega() %>" required>
                    </div>
                </div>
            </div>

            <div class="form-card">
                <h3>🧪 Detalles Farmacéuticos</h3>

                <div class="form-grid">
                    <div class="form-group">
                        <label>Producto Farmacéutico</label>
                        <input type="text" name="producto" value="<%= pedido.getProducto() %>" required>
                    </div>

                    <div class="form-group small">
                        <label>Número de Lote</label>
                        <input type="text" name="lote" value="<%= pedido.getLote() %>" required>
                    </div>
                </div>

                <div class="temperature-box">
                    <h4>🌡 Rango de Temperatura Requerido (BPDT)</h4>

                    <div class="temp-grid">
                        <div class="form-group">
                            <label>Mínima (°C)</label>
                            <input type="number" step="0.01" name="tempMin" value="<%= pedido.getTemperaturaMin() %>" required>
                        </div>

                        <div class="form-group">
                            <label>Máxima (°C)</label>
                            <input type="number" step="0.01" name="tempMax" value="<%= pedido.getTemperaturaMax() %>" required>
                        </div>
                    </div>
                </div>
            </div>

            <div class="form-card">
                <h3>🚛 Asignación Logística</h3>

                <div class="form-grid">
                    <div class="form-group">
                        <label>Conductor Asignado</label>
                        <input type="text" name="conductor" value="<%= pedido.getConductor() %>" required>
                    </div>

                    <div class="form-group">
                        <label>Estado</label>
                        <select name="estado" required>
                            <option value="En progreso" <%= pedido.getEstado().equals("En progreso") ? "selected" : "" %>>En progreso</option>
                            <option value="Completado" <%= pedido.getEstado().equals("Completado") ? "selected" : "" %>>Completado</option>
                            <option value="Incidencia" <%= pedido.getEstado().equals("Incidencia") ? "selected" : "" %>>Incidencia</option>
                        </select>
                    </div>
                </div>
            </div>

            <div class="form-actions">
                <a href="PedidoServlet" class="cancel-btn">Cancelar</a>
                <button type="submit" class="save-btn">Actualizar Pedido</button>
            </div>

        </form>

    </main>

</div>

</body>
</html>
