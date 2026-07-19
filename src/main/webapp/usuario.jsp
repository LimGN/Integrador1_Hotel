<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("rol") == null ||
        (int) session.getAttribute("rol") != 2) {
        response.sendRedirect("login.jsp");
        return;
    }
    String usuario = (String) session.getAttribute("usuario");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Panel Cliente | Palacio de Ensueño</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        body { background: #f4f6f9; font-family: Arial, sans-serif; }
        .sidebar {
            width: 250px;
            height: 100vh;
            position: fixed;
            background: #111827;
            color: white;
            padding-top: 20px;
        }
        .sidebar h3 { text-align: center; margin-bottom: 30px; font-weight: bold; }
        .sidebar a {
            display: block;
            color: white;
            padding: 15px 25px;
            text-decoration: none;
            transition: 0.3s;
        }
        .sidebar a:hover { background: #f59e0b; color: black; }
        .content { margin-left: 250px; padding: 30px; }
        .card-dashboard {
            border: none;
            border-radius: 15px;
            transition: 0.3s;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        .card-dashboard:hover { transform: translateY(-5px); }
        .icon { font-size: 45px; margin-bottom: 15px; color: #f59e0b; }
        .welcome {
            background: linear-gradient(to right, #111827, #1f2937);
            color: white;
            border-radius: 15px;
            padding: 30px;
        }
    </style>
</head>
<body>

<div class="sidebar">
    <h3>🏨 Palacio</h3>
    <a href="usuario.jsp"><i class="fa fa-home"></i> Inicio</a>
    <a href="index.jsp"><i class="fa fa-bed"></i> Buscar Habitaciones</a>
    <a href="MisReservasServlet"><i class="fa fa-history"></i> Historial</a>
    <a href="PerfilServlet"><i class="fa fa-user"></i> Mi Perfil</a>
    <a href="LogoutServlet"><i class="fa fa-right-from-bracket"></i> Cerrar Sesión</a>
</div>

<div class="content">
    <div class="welcome mb-4">
        <h2>Bienvenido, <%= usuario %> 👋</h2>
        <p class="mb-0">Gracias por elegir Hotel Palacio de Ensueño. Aquí podrás gestionar tus reservas y explorar nuestras habitaciones.</p>
    </div>

    <div class="row">
        <!-- BUSCAR -->
        <div class="col-md-4 mb-4">
            <div class="card card-dashboard p-4 text-center">
                <div class="icon"><i class="fa fa-magnifying-glass"></i></div>
                <h4>Buscar Habitaciones</h4>
                <p>Encuentra habitaciones disponibles según tus fechas.</p>
                <a href="index.jsp" class="btn btn-warning">Buscar</a>
            </div>
        </div>

        <!-- HISTORIAL -->
        <div class="col-md-4 mb-4">
            <div class="card card-dashboard p-4 text-center">
                <div class="icon"><i class="fa fa-history"></i></div>
                <h4>Historial de Reservas</h4>
                <p>Revisa el historial de todas tus reservas realizadas.</p>
                <a href="MisReservasServlet" class="btn btn-dark">Ver Historial</a>
            </div>
        </div>

        <!-- PERFIL -->
        <div class="col-md-4 mb-4">
            <div class="card card-dashboard p-4 text-center">
                <div class="icon"><i class="fa fa-user"></i></div>
                <h4>Mi Perfil</h4>
                <p>Visualiza y actualiza tu información personal.</p>
                <a href="PerfilServlet" class="btn btn-secondary">Ver Perfil</a>
            </div>
        </div>
    </div>
</div>

</body>
</html>