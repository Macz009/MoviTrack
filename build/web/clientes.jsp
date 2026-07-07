<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="modelo.Cliente"%>

<%
    ArrayList<Cliente> listaClientes =
            (ArrayList<Cliente>) request.getAttribute("clientes");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MoviTrack - Clientes</title>
    <link rel="stylesheet" href="css/clientes.css">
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
            <a class="active" href="ClienteServlet">Clientes</a>
            <a href="reportes.jsp">Reportes</a>
        </nav>

        <a class="new-button" href="registrarCliente.jsp">+ Nuevo Cliente</a>
    </aside>

    <main class="main">

        <header class="topbar">
            <div>
                <h1>Clientes</h1>
                <p>Gestión de clientes registrados en MoviTrack.</p>
            </div>

            <a class="primary-btn" href="registrarCliente.jsp">+ Registrar Cliente</a>
        </header>

        <section class="toolbar">
            <input type="text" placeholder="Buscar cliente por nombre, ID o correo...">
            <select>
                <option>Todos</option>
                <option>Activos</option>
                <option>Inactivos</option>
            </select>
        </section>

        <section class="table-card">
            <table>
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
                    if (listaClientes != null && !listaClientes.isEmpty()) {
                        for (Cliente c : listaClientes) {
                %>

                    <tr>
                        <td><%= c.getNombre() %></td>
                        <td><%= c.getIdCliente() %></td>
                        <td><%= c.getCorreo() %></td>
                        <td><%= c.getTelefono() %></td>
                        <td>
                            <span class="status <%= c.getEstado().equals("Activo") ? "active" : "inactive" %>">
                                <%= c.getEstado() %>
                            </span>
                        </td>
                        <td>
                            <a class="action" href="ClienteServlet?accion=editar&id=<%= c.getIdCliente() %>">
                                Editar
                            </a>

                            <a class="action delete"
                        href="ClienteServlet?accion=eliminar&id=<%= c.getIdCliente() %>"
                        onclick="return confirm('¿Desea eliminar este cliente?');">
                        Eliminar
                        </a>
                        </td>
                    </tr>

                <%
                        }
                    } else {
                %>

                    <tr>
                        <td colspan="6">No hay clientes registrados.</td>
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
