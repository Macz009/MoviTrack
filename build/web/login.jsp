<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MoviTrack - Login</title>
    <link rel="stylesheet" href="css/login.css?v=20">
</head>

<body>

<div class="login-page">

    <section class="login-image">
        <div class="image-overlay"></div>

        <div class="image-text">
            <h2>MoviTrack</h2>
            <p>Precisión en cada etapa. Trazabilidad en tiempo real para la logística empresarial.</p>
        </div>
    </section>

    <section class="login-panel">

        <div class="login-card">

            <div class="brand">
                <div class="brand-icon">🚚</div>
                <h1>MOVITRACK</h1>
            </div>

            <h2>Iniciar Sesión</h2>
            <p class="subtitle">Acceda a su panel de monitoreo logístico en tiempo real.</p>
            <%
                String error = request.getParameter("error");
                if ("1".equals(error)) {
            %>

            <div class="error-login">
                <strong>⚠ Acceso denegado</strong>
                <span>Correo electrónico o contraseña incorrectos.</span>
            </div>

            <%
                }
            %>
            <form action="LoginServlet" method="post">

                <label>Correo Electrónico</label>
                <input type="email" name="correo" placeholder="operador@movitrack.com">

                <div class="label-row">
                    <label>Contraseña</label>
                    <a href="#">¿Olvidó su contraseña?</a>
                </div>

                <input type="password" name="clave" placeholder="••••••••••">

                <div class="remember">
                    <input type="checkbox" id="recordar">
                    <label for="recordar">Mantener sesión iniciada</label>
                </div>

                <button type="submit">
                    Ingresar al Sistema →
                </button>

            </form>

            <div class="register">
                ¿No tienes una cuenta? <a href="#">Regístrate aquí</a>
            </div>

            <p class="footer-text">© Cumplimiento BPDT Garantizado</p>

        </div>

    </section>

</div>

</body>
</html>
