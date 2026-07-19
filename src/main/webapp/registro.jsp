<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registro - Palacio de Ensueño</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: url('https://images.unsplash.com/photo-1566073771259-6a8506099945')
                        no-repeat center center/cover;
            height: 100vh;
        }

        .box {
            background: rgba(0,0,0,0.7);
            color: white;
            padding: 30px;
            border-radius: 10px;
        }
    </style>
</head>
<body>

<div class="container d-flex justify-content-center align-items-center vh-100">

    <div class="box col-md-5">

        <h3 class="text-center mb-4">Crear Cuenta</h3>

        <!-- FORMULARIO -->
        <form action="RegistroServlet" method="post">

            <!-- NOMBRES -->
            <div class="mb-3">
                <label>Nombres</label>

                <input type="text"
                       name="nombre"
                       class="form-control"
                       required>
            </div>

            <!-- APELLIDOS -->
            <div class="mb-3">
                <label>Apellidos</label>

                <input type="text"
                       name="apellidos"
                       class="form-control"
                       required>
            </div>

            <!-- TELÉFONO -->
            <div class="mb-3">
                <label>Número de Teléfono</label>

                <input type="text"
                       name="telefono"
                       class="form-control"
                       placeholder=""
                       maxlength="9"
                       required>
            </div>

            <!-- CORREO -->
            <div class="mb-3">
                <label>Correo</label>

                <input type="email"
                       name="correo"
                       class="form-control"
                       required>
            </div>

            <!-- CONTRASEÑA -->
            <div class="mb-3">
                <label>Contraseña</label>

                <input type="password"
                       name="password"
                       class="form-control"
                       required>
            </div>

            <!-- BOTÓN -->
            <button class="btn btn-warning w-100">
                Registrarse
            </button>

        </form>

        <!-- MENSAJE -->
        <%
            String msg = (String) request.getAttribute("msg");

            if (msg != null) {
        %>

            <div class="alert alert-info mt-3">
                <%= msg %>
            </div>

        <%
            }
        %>

    </div>

</div>

</body>
</html>