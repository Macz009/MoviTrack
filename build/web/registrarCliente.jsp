<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MoviTrack - Registrar Cliente</title>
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
            <a href="#">Pedidos</a>
            <a href="#">Mapa en Vivo</a>
            <a href="#">Repartidores</a>
            <a class="active" href="ClienteServlet">Clientes</a>
            <a href="#">Reportes</a>
        </nav>

        <a class="new-button" href="registrarCliente.jsp">+ Nuevo Cliente</a>
    </aside>

    <main class="main">

        <header class="topbar">
            <div>
                <h1>Registrar Cliente</h1>
                <p>Complete los datos del nuevo cliente.</p>
            </div>

            <a class="secondary-link" href="ClienteServlet">← Volver</a>
        </header>

        <section class="form-card">

            <form action="ClienteServlet" method="post">

                <input type="hidden" name="accion" value="registrar">

                <div class="form-group">
                    <label>Nombre del Cliente</label>
                    <input type="text" name="nombre" placeholder="Ejemplo: Clínica San Gabriel" required>
                </div>

                <div class="form-group">
                    <label>Correo Electrónico</label>
                    <input type="email" name="correo" placeholder="contacto@cliente.com" required>
                </div>

                <div class="form-group">
                    <label>Teléfono</label>
                    <input type="text" name="telefono" placeholder="987654321" required>
                </div>

                <div class="form-group">
                    <label>Estado</label>
                    <select name="estado" required>
                        <option value="Activo">Activo</option>
                        <option value="Inactivo">Inactivo</option>
                    </select>
                </div>

                <button type="submit" class="primary-btn">
                    Guardar Cliente
                </button>

            </form>

        </section>

    </main>

</div>

</body>
</html>
