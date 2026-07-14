<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>MoviTrack Admin | Registrar Cliente</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Poppins:wght@600;700&display=swap"
        rel="stylesheet">

    <link
        rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link rel="stylesheet" href="css/clientes.css?v=13">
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
                <h1>Registrar Cliente</h1>

                <p>
                    Complete la información de contacto y el estado
                    operativo del nuevo cliente.
                </p>
            </div>

            <div class="top-actions">

                <button
                    class="top-icon"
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
        <section class="client-form-intro">

            <div class="client-form-intro-icon">
                <i class="bi bi-person-plus"></i>
            </div>

            <div>
                <h2>Nuevo cliente</h2>

                <p>
                    Registre una clínica, hospital, farmacia o institución
                    que recibirá pedidos mediante MoviTrack.
                </p>
            </div>

            <div class="client-form-security">
                <i class="bi bi-shield-check"></i>

                <div>
                    <strong>Datos verificados</strong>
                    <span>Correo y teléfono requeridos</span>
                </div>
            </div>

        </section>

        <!-- FORMULARIO -->
        <section class="client-form-card">

            <div class="client-form-header">

                <div class="client-form-title">

                    <div class="section-icon">
                        <i class="bi bi-building-add"></i>
                    </div>

                    <div>
                        <span>Información del cliente</span>
                        <h2>Datos comerciales y de contacto</h2>
                    </div>

                </div>

                <span class="required-note">
                    <i class="bi bi-asterisk"></i>
                    Campos obligatorios
                </span>

            </div>

            <form action="ClienteServlet" method="post">

                <input type="hidden" name="accion" value="registrar">

                <div class="client-form-grid">

                    <div class="client-form-group full-width">

                        <label for="nombre">
                            Nombre del cliente
                            <span>*</span>
                        </label>

                        <div class="client-form-control">
                            <i class="bi bi-building"></i>

                            <input
                                type="text"
                                id="nombre"
                                name="nombre"
                                placeholder="Ej. Clínica San Gabriel"
                                maxlength="120"
                                required>
                        </div>

                        <small>
                            Razón social o nombre comercial de la institución.
                        </small>

                    </div>

                    <div class="client-form-group">

                        <label for="correo">
                            Correo electrónico
                            <span>*</span>
                        </label>

                        <div class="client-form-control">
                            <i class="bi bi-envelope"></i>

                            <input
                                type="email"
                                id="correo"
                                name="correo"
                                placeholder="contacto@cliente.com"
                                maxlength="120"
                                autocomplete="email"
                                required>
                        </div>

                    </div>

                    <div class="client-form-group">

                        <label for="telefono">
                            Teléfono
                            <span>*</span>
                        </label>

                        <div class="client-form-control">
                            <i class="bi bi-telephone"></i>

                            <input
                                type="text"
                                id="telefono"
                                name="telefono"
                                placeholder="Ej. 987654321"
                                maxlength="15"
                                inputmode="tel"
                                required>
                        </div>

                    </div>

                    <div class="client-form-group full-width">

                        <label for="estado">
                            Estado del cliente
                            <span>*</span>
                        </label>

                        <div class="client-form-select">
                            <i class="bi bi-activity"></i>

                            <select
                                id="estado"
                                name="estado"
                                required>

                                <option value="Activo">
                                    Activo
                                </option>

                                <option value="Inactivo">
                                    Inactivo
                                </option>

                            </select>

                            <i class="bi bi-chevron-down client-form-arrow"></i>
                        </div>

                        <small>
                            Los clientes activos podrán ser seleccionados en los pedidos.
                        </small>

                    </div>

                </div>

                <div class="client-form-help">

                    <i class="bi bi-info-circle"></i>

                    <p>
                        Revise que el correo y el teléfono estén correctamente
                        registrados antes de guardar la información.
                    </p>

                </div>

                <div class="client-form-actions">

                    <a
                        href="ClienteServlet"
                        class="client-form-cancel">

                        <i class="bi bi-x-lg"></i>
                        Cancelar
                    </a>

                    <button
                        type="submit"
                        class="client-form-save">

                        <i class="bi bi-check2-circle"></i>
                        Guardar cliente
                    </button>

                </div>

            </form>

        </section>

    </main>

</div>

</body>
</html>