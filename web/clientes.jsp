<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="modelo.Cliente"%>

<%
    ArrayList<Cliente> listaClientes =
            (ArrayList<Cliente>) request.getAttribute("clientes");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>MoviTrack Admin | Clientes</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Poppins:wght@600;700&display=swap"
        rel="stylesheet">

    <link
        rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link rel="stylesheet" href="css/clientes.css?v=12">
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

                <a class="menu-link" href="MapaServlet">
                    <i class="bi bi-geo-alt"></i>
                    <span>Mapa en Vivo</span>
                </a>

                <a class="menu-link" href="RepartidorServlet">
                    <i class="bi bi-person-badge"></i>
                    <span>Repartidores</span>
                </a>

                <a class="menu-link active" href="ClienteServlet">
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
                <span class="eyebrow">Gestión comercial</span>
                <h1>Clientes</h1>
                <p>Administre los clientes registrados en MoviTrack.</p>
            </div>

            <div class="top-actions">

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

        <!-- RESUMEN -->
        <section class="client-summary">

            <div class="summary-main">

                <div class="summary-icon">
                    <i class="bi bi-people"></i>
                </div>

                <div>
                    <span>Clientes registrados</span>

                    <strong>
                        <%= listaClientes != null
                                ? listaClientes.size()
                                : 0 %>
                    </strong>

                    <small>
                        Información sincronizada con PostgreSQL
                    </small>
                </div>

            </div>

            <a class="primary-btn" href="registrarCliente.jsp">
                <i class="bi bi-person-plus"></i>
                Registrar cliente
            </a>

        </section>

        <!-- FILTROS -->
        <section class="toolbar">

            <div class="search-box">

                <i class="bi bi-search"></i>

                <input
                    type="text"
                    id="buscarCliente"
                    placeholder="Buscar por nombre, ID, correo o teléfono..."
                    aria-label="Buscar cliente"
                    onkeyup="filtrarClientes()">

                <span class="search-shortcut">Ctrl K</span>

            </div>

            <div class="filter-box">

                <i class="bi bi-funnel"></i>

                <select
                    id="filtroEstado"
                    aria-label="Filtrar por estado"
                    onchange="filtrarClientes()">

                    <option value="todos">Todos los estados</option>
                    <option value="activo">Activos</option>
                    <option value="inactivo">Inactivos</option>

                </select>

                <i class="bi bi-chevron-down filter-arrow"></i>

            </div>

        </section>

        <!-- TABLA -->
        <section class="table-card">

            <div class="section-header">

                <div class="section-title-area">

                    <div class="section-icon">
                        <i class="bi bi-person-lines-fill"></i>
                    </div>

                    <div>
                        <h2>Directorio de clientes</h2>
                        <p>Información de contacto y estado de cada cliente.</p>
                    </div>

                </div>

                <span class="record-count">
                    <i class="bi bi-database-check"></i>

                    <%= listaClientes != null
                            ? listaClientes.size()
                            : 0 %>
                    registros
                </span>

            </div>

            <div class="table-wrapper">

                <table id="tablaClientes">

                    <thead>
                        <tr>
                            <th>Cliente</th>
                            <th>ID Cliente</th>
                            <th>Correo</th>
                            <th>Teléfono</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>

                    <tbody>

                    <%
                        if (listaClientes != null
                                && !listaClientes.isEmpty()) {

                            for (Cliente c : listaClientes) {
                    %>

                        <tr data-estado="<%= c.getEstado().toLowerCase() %>">

                            <td>

                                <div class="client-cell">

                                    <div class="client-avatar">
                                        <i class="bi bi-building"></i>
                                    </div>

                                    <div>
                                        <strong>
                                            <%= c.getNombre() %>
                                        </strong>

                                        <span>
                                            Cliente MoviTrack
                                        </span>
                                    </div>

                                </div>

                            </td>

                            <td>
                                <span class="client-id">
                                    #<%= c.getIdCliente() %>
                                </span>
                            </td>

                            <td>

                                <a
                                    class="contact-link"
                                    href="mailto:<%= c.getCorreo() %>">

                                    <i class="bi bi-envelope"></i>
                                    <%= c.getCorreo() %>
                                </a>

                            </td>

                            <td>

                                <span class="contact-data">
                                    <i class="bi bi-telephone"></i>
                                    <%= c.getTelefono() %>
                                </span>

                            </td>

                            <td>

                                <span class="status <%= c.getEstado().equalsIgnoreCase("Activo")
                                        ? "active"
                                        : "inactive" %>">

                                    <span></span>
                                    <%= c.getEstado() %>
                                </span>

                            </td>

                            <td>

                                <div class="table-actions">

                                    <a
                                        class="action edit"
                                        href="ClienteServlet?accion=editar&id=<%= c.getIdCliente() %>"
                                        title="Editar cliente">

                                        <i class="bi bi-pencil-square"></i>
                                        <span>Editar</span>
                                    </a>

                                    <a
                                        class="action delete"
                                        href="ClienteServlet?accion=eliminar&id=<%= c.getIdCliente() %>"
                                        title="Eliminar cliente"
                                        onclick="return confirm('¿Desea eliminar este cliente?');">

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
                            <td colspan="6">

                                <div class="empty-table">

                                    <i class="bi bi-people"></i>

                                    <strong>
                                        No hay clientes registrados
                                    </strong>

                                    <span>
                                        Los nuevos clientes aparecerán aquí.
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
    function filtrarClientes() {

        const texto = document
                .getElementById("buscarCliente")
                .value
                .toLowerCase()
                .trim();

        const estado = document
                .getElementById("filtroEstado")
                .value
                .toLowerCase();

        const filas = document.querySelectorAll(
                "#tablaClientes tbody tr[data-estado]"
        );

        filas.forEach(function (fila) {

            const contenido = fila.textContent.toLowerCase();
            const estadoFila = fila.dataset.estado;

            const coincideTexto =
                    contenido.includes(texto);

            const coincideEstado =
                    estado === "todos"
                    || estadoFila === estado;

            fila.style.display =
                    coincideTexto && coincideEstado
                    ? ""
                    : "none";
        });
    }

    document.addEventListener("keydown", function (event) {

        if ((event.ctrlKey || event.metaKey)
                && event.key.toLowerCase() === "k") {

            event.preventDefault();

            document
                    .getElementById("buscarCliente")
                    .focus();
        }
    });
</script>

</body>
</html>