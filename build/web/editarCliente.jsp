<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Cliente"%>

<%
    Cliente cliente = (Cliente) request.getAttribute("cliente");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Editar Cliente</title>
    <link rel="stylesheet" href="css/clientes.css">
</head>

<body>

<div class="app">

    <main class="main">

        <h1>Editar Cliente</h1>

        <div class="form-card">

            <form action="ClienteServlet" method="post">

                <input type="hidden" name="accion" value="actualizar">

                <input type="hidden"
                       name="id"
                       value="<%= cliente.getIdCliente() %>">

                <div class="form-group">
                    <label>Nombre</label>

                    <input type="text"
                           name="nombre"
                           value="<%= cliente.getNombre() %>">
                </div>

                <div class="form-group">
                    <label>Correo</label>

                    <input type="email"
                           name="correo"
                           value="<%= cliente.getCorreo() %>">
                </div>

                <div class="form-group">
                    <label>Teléfono</label>

                    <input type="text"
                           name="telefono"
                           value="<%= cliente.getTelefono() %>">
                </div>

                <div class="form-group">
                    <label>Estado</label>

                    <select name="estado">

                        <option value="Activo"
                            <%= cliente.getEstado().equals("Activo")
                            ? "selected" : "" %>>
                            Activo
                        </option>

                        <option value="Inactivo"
                            <%= cliente.getEstado().equals("Inactivo")
                            ? "selected" : "" %>>
                            Inactivo
                        </option>

                    </select>

                </div>

                <button class="primary-btn">
                    Actualizar Cliente
                </button>

            </form>

        </div>

    </main>

</div>

</body>
</html>
