<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    HttpSession sesion = request.getSession(false);
    String usuario = null;
    if(sesion != null){
        usuario = (String) sesion.getAttribute("usuario");
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Servicios | Palacio de Ensueño</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        .banner {
            background: linear-gradient(rgba(0,0,0,.6), rgba(0,0,0,.6)),
                        url('https://images.unsplash.com/photo-1566073771259-6a8506099945')
                        no-repeat center center/cover;
            height: 300px;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
        }
        .servicio-icon {
            font-size: 4rem;
            color: #f59e0b;
            margin-bottom: 20px;
        }
        .servicio-card {
            transition: transform 0.3s;
            border: none;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            height: 100%;
        }
        .servicio-card:hover {
            transform: translateY(-10px);
        }
    </style>
</head>
<body>

<!-- MENÚ -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.jsp">
            <img src="<%= request.getContextPath() %>/img/logo.png" style="height: 55px;">
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#menu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="menu">
            <ul class="navbar-nav mx-auto">
                <li class="nav-item"><a class="nav-link" href="index.jsp"><i class="fa fa-home"></i> Inicio</a></li>
                <li class="nav-item"><a class="nav-link" href="habitaciones.jsp"><i class="fa fa-bed"></i> Habitaciones</a></li>
                <li class="nav-item"><a class="nav-link active" href="servicios.jsp"><i class="fa fa-concierge-bell"></i> Servicios</a></li>
                <li class="nav-item"><a class="nav-link" href="index.jsp#contacto"><i class="fa fa-envelope"></i> Contacto</a></li>
                <%
                    if(usuario != null){
                %>
                    <li class="nav-item"><span class="nav-link text-warning"><i class="fa fa-user"></i> <strong><%= usuario %></strong></span></li>
                    <li class="nav-item"><a class="btn btn-danger btn-sm ms-2" href="LogoutServlet"><i class="fa fa-sign-out-alt"></i> Cerrar Sesión</a></li>
                <%
                    } else {
                %>
                    <li class="nav-item"><a class="btn btn-warning btn-sm ms-2" href="login.jsp"><i class="fa fa-sign-in-alt"></i> Login</a></li>
                <%
                    }
                %>
            </ul>
        </div>
    </div>
</nav>

<!-- BANNER -->
<section class="banner">
    <div>
        <h1 class="display-4 fw-bold"><i class="fa fa-concierge-bell"></i> Nuestros Servicios</h1>
        <p class="lead">Disfruta de una experiencia única y de primer nivel</p>
    </div>
</section>

<!-- SERVICIOS -->
<div class="container my-5">
    <div class="row">
        
        <!-- WiFi -->
        <div class="col-md-4 mb-4">
            <div class="card servicio-card text-center p-4">
                <div class="servicio-icon"><i class="fa fa-wifi"></i></div>
                <h3>WiFi Gratis</h3>
                <p class="text-muted">Conexión a internet de alta velocidad en todas las áreas del hotel, incluyendo habitaciones y áreas comunes.</p>
                <span class="badge bg-success fs-6 py-2">Incluido</span>
            </div>
        </div>

        <!-- Piscina -->
        <div class="col-md-4 mb-4">
            <div class="card servicio-card text-center p-4">
                <div class="servicio-icon"><i class="fa fa-swimmer"></i></div>
                <h3>Piscina</h3>
                <p class="text-muted">Piscina climatizada con área de hidromasaje, tumbonas exclusivas y servicio de bar en la piscina.</p>
                <span class="badge bg-success fs-6 py-2">Incluido</span>
            </div>
        </div>

        <!-- Spa -->
        <div class="col-md-4 mb-4">
            <div class="card servicio-card text-center p-4">
                <div class="servicio-icon"><i class="fa fa-spa"></i></div>
                <h3>Spa</h3>
                <p class="text-muted">Tratamientos de spa, masajes relajantes, sauna y jacuzzi con profesionales altamente capacitados.</p>
                <span class="badge bg-warning text-dark fs-6 py-2">Bajo pedido</span>
            </div>
        </div>

        <!-- Restaurante -->
        <div class="col-md-4 mb-4">
            <div class="card servicio-card text-center p-4">
                <div class="servicio-icon"><i class="fa fa-utensils"></i></div>
                <h3>Restaurante</h3>
                <p class="text-muted">Gastronomía internacional y peruana con ingredientes de primera calidad y menú ejecutivo diario.</p>
                <span class="badge bg-warning text-dark fs-6 py-2">Bajo pedido</span>
            </div>
        </div>

        <!-- Gimnasio -->
        <div class="col-md-4 mb-4">
            <div class="card servicio-card text-center p-4">
                <div class="servicio-icon"><i class="fa fa-dumbbell"></i></div>
                <h3>Gimnasio</h3>
                <p class="text-muted">Equipamiento moderno, pesas libres, máquinas cardiovasculares y entrenador personal disponible.</p>
                <span class="badge bg-success fs-6 py-2">Incluido</span>
            </div>
        </div>

        <!-- Estacionamiento -->
        <div class="col-md-4 mb-4">
            <div class="card servicio-card text-center p-4">
                <div class="servicio-icon"><i class="fa fa-parking"></i></div>
                <h3>Estacionamiento</h3>
                <p class="text-muted">Estacionamiento seguro y vigilado 24/7 para nuestros huéspedes, con amplio espacio.</p>
                <span class="badge bg-success fs-6 py-2">Incluido</span>
            </div>
        </div>

        <!-- Room Service -->
        <div class="col-md-4 mb-4">
            <div class="card servicio-card text-center p-4">
                <div class="servicio-icon"><i class="fa fa-hotel"></i></div>
                <h3>Room Service</h3>
                <p class="text-muted">Servicio a la habitación 24 horas con menú variado que incluye platos fríos y calientes.</p>
                <span class="badge bg-warning text-dark fs-6 py-2">Bajo pedido</span>
            </div>
        </div>

        <!-- Lavandería -->
        <div class="col-md-4 mb-4">
            <div class="card servicio-card text-center p-4">
                <div class="servicio-icon"><i class="fa fa-tshirt"></i></div>
                <h3>Lavandería</h3>
                <p class="text-muted">Servicio de lavandería y planchado de ropa con entrega el mismo día antes de las 6 PM.</p>
                <span class="badge bg-warning text-dark fs-6 py-2">Bajo pedido</span>
            </div>
        </div>

        <!-- Eventos -->
        <div class="col-md-4 mb-4">
            <div class="card servicio-card text-center p-4">
                <div class="servicio-icon"><i class="fa fa-calendar-alt"></i></div>
                <h3>Eventos</h3>
                <p class="text-muted">Salones para eventos, bodas, conferencias y reuniones con capacidad para 200 personas.</p>
                <span class="badge bg-warning text-dark fs-6 py-2">Bajo pedido</span>
            </div>
        </div>

    </div>

    <!-- BOTÓN VOLVER -->
    <div class="text-center mt-4">
        <a href="index.jsp" class="btn btn-dark btn-lg">
            <i class="fa fa-arrow-left"></i> Volver al Inicio
        </a>
    </div>
</div>

<!-- FOOTER -->
<footer class="bg-dark text-white text-center py-3">
    <p class="mb-0">© 2026 Hotel Palacio de Ensueño | Todos los derechos reservados</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>