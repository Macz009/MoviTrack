<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>MoviTrack | Iniciar Sesión</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Poppins:wght@600;700&display=swap"
        rel="stylesheet">

    <link
        rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link rel="stylesheet" href="css/login.css?v=21">
</head>

<body>

<div class="login-page">

    <!-- PANEL VISUAL -->
    <section class="login-visual">

        <div class="visual-overlay"></div>

        <div class="visual-top">

            <div class="visual-brand-icon">
                <i class="bi bi-box-seam-fill"></i>
                <span>+</span>
            </div>

            <div>
                <strong>MoviTrack</strong>
                <small>Logística Farmacéutica</small>
            </div>

        </div>

        <div class="visual-content">

            <span class="visual-eyebrow">
                Plataforma de monitoreo logístico
            </span>

            <h1>
                Precisión, trazabilidad y control en cada despacho.
            </h1>

            <p>
                Supervise pedidos, repartidores, rutas y cadena de frío
                desde una sola plataforma.
            </p>

            <div class="visual-features">

                <div>
                    <i class="bi bi-geo-alt"></i>

                    <span>
                        <strong>Seguimiento en vivo</strong>
                        <small>Rutas y entregas en tiempo real</small>
                    </span>
                </div>

                <div>
                    <i class="bi bi-thermometer-half"></i>

                    <span>
                        <strong>Control BPDT</strong>
                        <small>Supervisión de la cadena de frío</small>
                    </span>
                </div>

                <div>
                    <i class="bi bi-shield-check"></i>

                    <span>
                        <strong>Operación segura</strong>
                        <small>Acceso administrativo protegido</small>
                    </span>
                </div>

            </div>

        </div>

        <div class="visual-footer">

            <span class="live-dot"></span>

            <p>
                Sistema operativo disponible
            </p>

        </div>

    </section>

    <!-- PANEL DE ACCESO -->
    <section class="login-panel">

        <div class="login-card">

            <div class="mobile-brand">

                <div class="mobile-brand-icon">
                    <i class="bi bi-box-seam-fill"></i>
                    <span>+</span>
                </div>

                <div>
                    <strong>MoviTrack Admin</strong>
                    <small>Logística Farmacéutica</small>
                </div>

            </div>

            <div class="login-heading">

                <span>Acceso administrativo</span>

                <h2>Bienvenido</h2>

                <p>
                    Ingrese sus credenciales para acceder al centro
                    de monitoreo logístico.
                </p>

            </div>

            <%
                String error = request.getParameter("error");

                if ("1".equals(error)) {
            %>

            <div class="error-login">

                <div class="error-icon">
                    <i class="bi bi-exclamation-triangle-fill"></i>
                </div>

                <div>
                    <strong>Acceso denegado</strong>

                    <span>
                        El correo electrónico o la contraseña son incorrectos.
                    </span>
                </div>

            </div>

            <%
                }
            %>

            <form action="LoginServlet" method="post">

                <div class="form-group">

                    <label for="correo">
                        Correo electrónico
                    </label>

                    <div class="input-control">

                        <i class="bi bi-envelope"></i>

                        <input
                            type="email"
                            id="correo"
                            name="correo"
                            placeholder="operador@movitrack.com"
                            autocomplete="email"
                            required>

                    </div>

                </div>

                <div class="form-group">

                    <div class="label-row">

                        <label for="clave">
                            Contraseña
                        </label>

                        <a href="#">
                            ¿Olvidó su contraseña?
                        </a>

                    </div>

                    <div class="input-control password-control">

                        <i class="bi bi-lock"></i>

                        <input
                            type="password"
                            id="clave"
                            name="clave"
                            placeholder="Ingrese su contraseña"
                            autocomplete="current-password"
                            required>

                        <button
                            type="button"
                            class="toggle-password"
                            id="togglePassword"
                            aria-label="Mostrar contraseña">

                            <i class="bi bi-eye"></i>
                        </button>

                    </div>

                </div>

                <div class="remember">

                    <input
                        type="checkbox"
                        id="recordar"
                        name="recordar">

                    <label for="recordar">
                        Mantener sesión iniciada
                    </label>

                </div>

                <button
                    type="submit"
                    class="login-button">

                    <span>Ingresar al sistema</span>
                    <i class="bi bi-arrow-right"></i>
                </button>

            </form>

            <div class="login-separator">
                <span>Acceso exclusivo para personal autorizado</span>
            </div>

            <div class="security-card">

                <i class="bi bi-shield-lock"></i>

                <div>
                    <strong>Conexión segura</strong>
                    <span>Cumplimiento BPDT garantizado</span>
                </div>

            </div>

            <p class="footer-text">
                © 2026 MoviTrack. Todos los derechos reservados.
            </p>

        </div>

    </section>

</div>

<script>
    const togglePassword = document.getElementById("togglePassword");
    const passwordInput = document.getElementById("clave");

    togglePassword.addEventListener("click", function () {

        const oculto = passwordInput.type === "password";

        passwordInput.type = oculto
                ? "text"
                : "password";

        const icono = this.querySelector("i");

        icono.className = oculto
                ? "bi bi-eye-slash"
                : "bi bi-eye";

        this.setAttribute(
                "aria-label",
                oculto
                ? "Ocultar contraseña"
                : "Mostrar contraseña"
        );
    });
</script>

</body>
</html>