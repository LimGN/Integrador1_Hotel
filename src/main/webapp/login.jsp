<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Login - Palacio de Ensueño</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: url('https://images.unsplash.com/photo-1582719478250-c89cae4dc85b') no-repeat center center/cover;
            height: 100vh;
        }
        .login-box {
            background: rgba(0,0,0,0.7);
            color: white;
            padding: 30px;
            border-radius: 10px;
        }
    </style>
</head>
<body>

    
<div class="container d-flex justify-content-center align-items-center vh-100">
    <div class="login-box col-md-4">

        <h3 class="text-center mb-4">Iniciar Sesión</h3>

        <!-- FORMULARIO -->
        <form action="LoginServlet" method="post">

            <div class="mb-3">
                <label>Correo</label>
                <input type="email" name="correo" class="form-control" required>
            </div>

            <div class="mb-3">
                <label>Contraseña</label>
                <input type="password" name="password" class="form-control" required>
            </div>

            <button class="btn btn-warning w-100">Ingresar</button>

        </form>

        <!-- 🔗 ENLACE A REGISTRO -->
        <p class="text-center mt-3">
            ¿No tienes cuenta? 
            <a href="registro.jsp" class="text-warning fw-bold">Regístrate aquí</a>
        </p>

        <!-- MENSAJE DE ERROR -->
        <%
            String error = (String) request.getAttribute("error");
            if (error != null) {
        %>
            <div class="alert alert-danger mt-3"><%= error %></div>
        <%
            }
        %>

    </div>
</div>

</body>
</html>