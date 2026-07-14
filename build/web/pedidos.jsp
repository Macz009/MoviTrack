<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="modelo.Pedido"%>
<%@page import="modelo.Repartidor"%>

<%
    ArrayList<Pedido> listaPedidos =
            (ArrayList<Pedido>) request.getAttribute("pedidos");

    ArrayList<Repartidor> listaRepartidores =
            (ArrayList<Repartidor>) request.getAttribute("repartidores");

    String error = request.getParameter("error");
    String mensaje = request.getParameter("mensaje");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>MoviTrack Admin | Pedidos</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Poppins:wght@600;700&display=swap"
        rel="stylesheet">

    <link
        rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link rel="stylesheet" href="css/pedidos.css?v=13">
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

    <!-- CONTENIDO PRINCIPAL -->
    <main class="main">

        <!-- MENSAJES -->
        <%
            if ("repartidorOcupado".equals(error)) {
        %>

        <div class="alert-message alert-error">
            <i class="bi bi-exclamation-circle-fill"></i>

            <div>
                <strong>Repartidor no disponible</strong>
                <span>
                    El repartidor seleccionado ya tiene un despacho en progreso.
                </span>
            </div>
        </div>

        <%
            } else if ("registro".equals(error)) {
        %>

        <div class="alert-message alert-error">
            <i class="bi bi-x-circle-fill"></i>

            <div>
                <strong>No se pudo registrar</strong>
                <span>
                    Verifique los datos ingresados e inténtelo nuevamente.
                </span>
            </div>
        </div>

        <%
            } else if ("registrado".equals(mensaje)) {
        %>

        <div class="alert-message alert-success">
            <i class="bi bi-check-circle-fill"></i>

            <div>
                <strong>Pedido registrado correctamente</strong>
                <span>
                    El nuevo despacho ya se encuentra disponible en el sistema.
                </span>
            </div>
        </div>

        <%
            }
        %>

        <!-- TOPBAR -->
        <header class="topbar">

            <div class="topbar-title">
                <span class="eyebrow">Operaciones logísticas</span>
                <h1>Gestión de Pedidos</h1>
            </div>

            <div class="top-actions">

                <div class="search-box">
                    <i class="bi bi-search"></i>

                    <input
                        type="text"
                        id="buscarPedido"
                        placeholder="Buscar pedido o conductor..."
                        aria-label="Buscar pedido o conductor"
                        onkeyup="filtrarPedidos()">

                    <span class="search-shortcut">Ctrl K</span>
                </div>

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

        <!-- INTRODUCCIÓN -->
        <section class="page-intro">

            <div class="page-intro-icon">
                <i class="bi bi-truck"></i>
            </div>

            <div>
                <h2>Registrar nuevo despacho</h2>

                <p>
                    Complete los datos del pedido, defina el rango térmico
                    requerido y asigne un repartidor disponible.
                </p>
            </div>

            <div class="compliance-badge">
                <i class="bi bi-shield-check"></i>

                <div>
                    <strong>Control BPDT</strong>
                    <span>Cadena de frío supervisada</span>
                </div>
            </div>

        </section>

        <!-- FORMULARIO -->
        <form
            id="formularioPedido"
            class="dispatch-form"
            action="PedidoServlet"
            method="post">

            <div class="form-layout">

                <!-- CLIENTE -->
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
                                    placeholder="Ej. Hospital Central Norte"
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
                                    placeholder="Ej. Av. Salud 450, Ciudad"
                                    maxlength="150"
                                    required>
                            </div>
                        </div>

                    </div>

                </section>

                <!-- PRODUCTO -->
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
                                    placeholder="Ej. Vacuna V-19 Bivalente"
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
                                    placeholder="Ej. L-99824X"
                                    maxlength="50"
                                    required>
                            </div>
                        </div>

                    </div>

                    <div class="temperature-box">

                        <div class="temperature-heading">

                            <div>
                                <i class="bi bi-thermometer-half"></i>

                                <span>
                                    Rango de temperatura requerido
                                </span>
                            </div>

                            <small>
                                Estándar BPDT
                            </small>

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
                                        placeholder="2"
                                        step="0.1"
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
                                        placeholder="8"
                                        step="0.1"
                                        required>
                                </div>
                            </div>

                        </div>

                    </div>

                </section>

                <!-- REPARTIDOR -->
                <section class="form-card assignment-card">

                    <div class="card-heading">

                        <div class="card-heading-icon green">
                            <i class="bi bi-person-check"></i>
                        </div>

                        <div>
                            <span>Paso 03</span>
                            <h3>Asignación logística</h3>
                        </div>

                    </div>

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

                                <option value="">
                                    Seleccione un repartidor
                                </option>

                                <%
                                    if (listaRepartidores != null
                                            && !listaRepartidores.isEmpty()) {

                                        for (Repartidor repartidor
                                                : listaRepartidores) {
                                %>

                                <option value="<%= repartidor.getIdRepartidor() %>">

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
                            Solo se recomienda asignar repartidores disponibles.
                        </small>

                    </div>

                </section>

            </div>

            <div class="form-actions">

                <a href="DashboardServlet" class="cancel-btn">
                    <i class="bi bi-x-lg"></i>
                    Cancelar
                </a>

                <button type="submit" class="save-btn">
                    <i class="bi bi-check2-circle"></i>
                    Guardar pedido
                </button>

            </div>

        </form>

        <!-- TABLA -->
        <section class="table-card">

            <div class="section-header">

                <div class="section-title-area">

                    <div class="section-icon">
                        <i class="bi bi-list-check"></i>
                    </div>

                    <div>
                        <h2>Pedidos registrados</h2>

                        <p>
                            Información sincronizada con PostgreSQL
                        </p>
                    </div>

                </div>

                <span class="record-count">
                    <i class="bi bi-database-check"></i>

                    <%= listaPedidos != null
                            ? listaPedidos.size()
                            : 0 %>
                    registros
                </span>

            </div>

            <div class="table-wrapper">

                <table id="tablaPedidos">

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Cliente</th>
                            <th>Producto</th>
                            <th>Lote</th>
                            <th>Conductor</th>
                            <th>Temperatura</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>

                    <tbody>

                    <%
                        if (listaPedidos != null
                                && !listaPedidos.isEmpty()) {

                            for (Pedido pedido : listaPedidos) {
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

                                    <span>
                                        <%= pedido.getCliente() %>
                                    </span>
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
                                            && !pedido.getConductor().isEmpty()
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
                                <span class="status active">
                                    <span></span>
                                    <%= pedido.getEstado() %>
                                </span>
                            </td>

                            <td>

                                <div class="table-actions">

                                    <a
                                        class="action edit"
                                        href="PedidoServlet?accion=editar&id=<%= pedido.getIdPedido() %>"
                                        title="Editar pedido">

                                        <i class="bi bi-pencil-square"></i>
                                        <span>Editar</span>
                                    </a>

                                    <a
                                        class="action delete"
                                        href="PedidoServlet?accion=eliminar&id=<%= pedido.getIdPedido() %>"
                                        title="Eliminar pedido"
                                        onclick="return confirm('¿Desea eliminar este pedido?');">

                                        <i class="bi bi-trash3"></i>
                                        <span>Eliminar</span>
                                    </a>

                                </div>

                            </td>

                        </tr>

                    <%
                            }

                        } else {
                    %>

                        <tr>
                            <td colspan="8">

                                <div class="empty-table">
                                    <i class="bi bi-inbox"></i>

                                    <strong>
                                        No hay pedidos registrados
                                    </strong>

                                    <span>
                                        Los nuevos despachos aparecerán aquí.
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

        </section>

    </main>

</div>

<script>
    function filtrarPedidos() {

        const texto = document
                .getElementById("buscarPedido")
                .value
                .toLowerCase();

        const filas = document.querySelectorAll(
                "#tablaPedidos tbody tr"
        );

        filas.forEach(function (fila) {

            const contenido = fila.textContent.toLowerCase();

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
                    .getElementById("buscarPedido")
                    .focus();
        }
    });
</script>

</body>
</html>