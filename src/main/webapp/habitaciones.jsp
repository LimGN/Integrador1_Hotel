<%@page import="java.util.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    HttpSession sesion = request.getSession(false);
    String usuario = null;
    if(sesion != null){
        usuario = (String) sesion.getAttribute("usuario");
    }
    
    // Obtener fechas de la sesión o del request
    String fechaIngreso = (String) request.getAttribute("fechaIngreso");
    String fechaSalida = (String) request.getAttribute("fechaSalida");
    
    if (fechaIngreso == null) {
        fechaIngreso = (String) session.getAttribute("fechaIngreso");
    }
    if (fechaSalida == null) {
        fechaSalida = (String) session.getAttribute("fechaSalida");
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Habitaciones | Palacio de Ensueño</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        body { background: #f5f5f5; }
        .banner {
            background: linear-gradient(rgba(0,0,0,.6), rgba(0,0,0,.6)),
                        url('https://images.unsplash.com/photo-1566073771259-6a8506099945') no-repeat center center/cover;
            height: 300px;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
        }
        .card {
            border: none;
            border-radius: 15px;
            overflow: hidden;
            transition: .3s;
            box-shadow: 0 5px 15px rgba(0,0,0,.1);
        }
        .card:hover { transform: translateY(-5px); }
        .card img { height: 230px; object-fit: cover; }
        .precio { font-size: 22px; font-weight: bold; color: #d4a017; }
        .promo { background: #198754; color: white; padding: 5px 10px; border-radius: 8px; font-size: 12px; }
        .navbar-nav .nav-link { font-weight: 500; }
        .navbar-nav .nav-link:hover { color: #f59e0b !important; }
        .filtros-info {
            background: #f8f9fa;
            padding: 15px 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            border-left: 4px solid #f59e0b;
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
                <li class="nav-item"><a class="nav-link active" href="habitaciones.jsp"><i class="fa fa-bed"></i> Habitaciones</a></li>
                <li class="nav-item"><a class="nav-link" href="index.jsp#reservas"><i class="fa fa-calendar-check"></i> Reservas</a></li>
                <li class="nav-item"><a class="nav-link" href="index.jsp#servicios"><i class="fa fa-concierge-bell"></i> Servicios</a></li>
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
        <h1 class="display-4 fw-bold"><i class="fa fa-bed"></i> Habitaciones Disponibles</h1>
        <p class="lead">Descubre lujo, comodidad y promociones exclusivas</p>
    </div>
</section>

<div class="container mt-5">

    <!-- Mostrar fechas de búsqueda -->
    <div class="filtros-info">
        <div class="row">
            <div class="col-md-4">
                <i class="fa fa-calendar-plus text-warning"></i>
                <strong>Entrada:</strong> 
                <%= fechaIngreso != null ? fechaIngreso : "No seleccionada" %>
            </div>
            <div class="col-md-4">
                <i class="fa fa-calendar-minus text-warning"></i>
                <strong>Salida:</strong> 
                <%= fechaSalida != null ? fechaSalida : "No seleccionada" %>
            </div>
            <div class="col-md-4 text-end">
                <a href="index.jsp" class="btn btn-sm btn-outline-dark">
                    <i class="fa fa-search"></i> Nueva búsqueda
                </a>
            </div>
        </div>
    </div>

    <!-- RESULTADOS -->
    <div class="row">
        <%
            List<Map<String, String>> habitaciones =
                (List<Map<String, String>>) request.getAttribute("habitaciones");

            if (habitaciones != null && !habitaciones.isEmpty()) {
                for (Map<String, String> h : habitaciones) {
        %>
        <div class="col-md-4 mb-4">
            <div class="card h-100">
                <img src="https://images.unsplash.com/photo-1611892440504-42a792e24d32" class="card-img-top">
                <div class="card-body">
                    <div class="d-flex justify-content-between">
                        <h4 class="fw-bold"><i class="fa fa-door-open"></i> <%= h.get("tipo") %></h4>
                        <span class="promo"><i class="fa fa-check-circle"></i> Disponible</span>
                    </div>
                    <p class="mt-3"><%= h.get("descripcion") != null ? h.get("descripcion") : "Habitación moderna con aire acondicionado, TV Smart, minibar y vista panorámica." %></p>
                    <ul class="list-group list-group-flush mb-3">
                        <li class="list-group-item"><i class="fa fa-hashtag"></i> Número: <strong><%= h.get("numero") %></strong></li>
                        <li class="list-group-item"><i class="fa fa-users"></i> Capacidad: <strong><%= h.get("capacidad") %> personas</strong></li>
                        <li class="list-group-item"><i class="fa fa-wifi"></i> WiFi + Desayuno incluido</li>
                    </ul>
                    <div class="d-flex justify-content-between align-items-center">
                        <span class="precio"><i class="fa fa-tag"></i> S/. <%= h.get("precio") %></span>
                        <%
                            if(usuario != null){
                                // Pasar también las fechas al hacer clic en Reservar
                        %>
                            <a href="reserva.jsp?idHabitacion=<%= h.get("id") %>&fechaIngreso=<%= fechaIngreso %>&fechaSalida=<%= fechaSalida %>"
                               class="btn btn-warning">
                                <i class="fa fa-check"></i> Reservar
                            </a>
                        <%
                            } else {
                        %>
                            <a href="login.jsp" class="btn btn-warning">
                                <i class="fa fa-sign-in-alt"></i> Iniciar sesión
                            </a>
                        <%
                            }
                        %>
                    </div>
                </div>
            </div>
        </div>
        <%
                }
            } else {
        %>
        <!-- HABITACIONES POR DEFECTO SI NO HAY BÚSQUEDA -->
        <div class="col-md-4 mb-4">
            <div class="card h-100">
                <img src="https://images.unsplash.com/photo-1611892440504-42a792e24d32" class="card-img-top">
                <div class="card-body">
                    <div class="d-flex justify-content-between">
                        <h4 class="fw-bold"><i class="fa fa-door-open"></i> Suite Premium</h4>
                        <span class="promo"><i class="fa fa-check-circle"></i> Disponible</span>
                    </div>
                    <p class="mt-3">Suite de lujo con jacuzzi, vista panorámica y servicio VIP.</p>
                    <ul class="list-group list-group-flush mb-3">
                        <li class="list-group-item"><i class="fa fa-hashtag"></i> Número: <strong>101</strong></li>
                        <li class="list-group-item"><i class="fa fa-users"></i> Capacidad: <strong>2 personas</strong></li>
                        <li class="list-group-item"><i class="fa fa-wifi"></i> WiFi + Desayuno incluido</li>
                    </ul>
                    <div class="d-flex justify-content-between align-items-center">
                        <span class="precio"><i class="fa fa-tag"></i> S/. 450</span>
                        <a href="login.jsp" class="btn btn-warning"><i class="fa fa-check"></i> Reservar</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card h-100">
                <img src="https://images.unsplash.com/photo-1566665797739-1674de7a421a" class="card-img-top">
                <div class="card-body">
                    <div class="d-flex justify-content-between">
                        <h4 class="fw-bold"><i class="fa fa-door-open"></i> Habitación Deluxe</h4>
                        <span class="promo"><i class="fa fa-check-circle"></i> Disponible</span>
                    </div>
                    <p class="mt-3">Habitación espaciosa con TV Smart, minibar y área de trabajo.</p>
                    <ul class="list-group list-group-flush mb-3">
                        <li class="list-group-item"><i class="fa fa-hashtag"></i> Número: <strong>201</strong></li>
                        <li class="list-group-item"><i class="fa fa-users"></i> Capacidad: <strong>2 personas</strong></li>
                        <li class="list-group-item"><i class="fa fa-wifi"></i> WiFi + Desayuno incluido</li>
                    </ul>
                    <div class="d-flex justify-content-between align-items-center">
                        <span class="precio"><i class="fa fa-tag"></i> S/. 300</span>
                        <a href="login.jsp" class="btn btn-warning"><i class="fa fa-check"></i> Reservar</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card h-100">
                <img src="https://images.unsplash.com/photo-1590490360182-c33d57733427" class="card-img-top">
                <div class="card-body">
                    <div class="d-flex justify-content-between">
                        <h4 class="fw-bold"><i class="fa fa-door-open"></i> Habitación Estándar</h4>
                        <span class="promo"><i class="fa fa-check-circle"></i> Disponible</span>
                    </div>
                    <p class="mt-3">Habitación confortable con aire acondicionado y baño privado.</p>
                    <ul class="list-group list-group-flush mb-3">
                        <li class="list-group-item"><i class="fa fa-hashtag"></i> Número: <strong>301</strong></li>
                        <li class="list-group-item"><i class="fa fa-users"></i> Capacidad: <strong>2 personas</strong></li>
                        <li class="list-group-item"><i class="fa fa-wifi"></i> WiFi + Desayuno incluido</li>
                    </ul>
                    <div class="d-flex justify-content-between align-items-center">
                        <span class="precio"><i class="fa fa-tag"></i> S/. 180</span>
                        <a href="login.jsp" class="btn btn-warning"><i class="fa fa-check"></i> Reservar</a>
                    </div>
                </div>
            </div>
        </div>
        <%
            }
        %>
    </div>

    <!-- PROMOCIONES -->
    <h2 class="text-center mt-5 mb-4 fw-bold"><i class="fa fa-star" style="color: #f59e0b;"></i> Promociones Exclusivas</h2>
    <div class="row">
        <div class="col-md-4 mb-4">
            <div class="card h-100">
                <img src="https://images.unsplash.com/photo-1505693416388-ac5ce068fe85">
                <div class="card-body">
                    <span class="promo"><i class="fa fa-tag"></i> 20% OFF</span>
                    <h4 class="mt-3 fw-bold"><i class="fa fa-crown"></i> Suite Ejecutiva</h4>
                    <p>Ideal para viajes de negocios con escritorio, jacuzzi y acceso VIP.</p>
                    <ul class="list-group list-group-flush mb-3">
                        <li class="list-group-item"><i class="fa fa-wifi"></i> WiFi Premium</li>
                        <li class="list-group-item"><i class="fa fa-utensils"></i> Desayuno buffet</li>
                        <li class="list-group-item"><i class="fa fa-parking"></i> Estacionamiento gratis</li>
                    </ul>
                    <div class="d-flex justify-content-between align-items-center">
                        <span class="precio"><i class="fa fa-tag"></i> S/. 520</span>
                        <a href="login.jsp" class="btn btn-dark"><i class="fa fa-eye"></i> Ver Oferta</a>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-4 mb-4">
            <div class="card h-100">
                <img src="https://images.unsplash.com/photo-1522708323590-d24dbb6b0267">
                <div class="card-body">
                    <span class="promo"><i class="fa fa-heart"></i> Parejas</span>
                    <h4 class="mt-3 fw-bold"><i class="fa fa-heart"></i> Habitación Romántica</h4>
                    <p>Decoración especial, vino de cortesía y vista a la ciudad.</p>
                    <ul class="list-group list-group-flush mb-3">
                        <li class="list-group-item"><i class="fa fa-wine-glass"></i> Vino incluido</li>
                        <li class="list-group-item"><i class="fa fa-flower"></i> Decoración romántica</li>
                        <li class="list-group-item"><i class="fa fa-hot-tub"></i> Jacuzzi privado</li>
                    </ul>
                    <div class="d-flex justify-content-between align-items-center">
                        <span class="precio"><i class="fa fa-tag"></i> S/. 480</span>
                        <a href="login.jsp" class="btn btn-dark"><i class="fa fa-check"></i> Reservar</a>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-4 mb-4">
            <div class="card h-100">
                <img src="https://images.unsplash.com/photo-1578683010236-d716f9a3f461">
                <div class="card-body">
                    <span class="promo"><i class="fa fa-users"></i> Familiar</span>
                    <h4 class="mt-3 fw-bold"><i class="fa fa-users"></i> Suite Familiar</h4>
                    <p>Amplios espacios para toda la familia con entretenimiento incluido.</p>
                    <ul class="list-group list-group-flush mb-3">
                        <li class="list-group-item"><i class="fa fa-gamepad"></i> Zona gamer</li>
                        <li class="list-group-item"><i class="fa fa-concierge-bell"></i> Room service 24h</li>
                        <li class="list-group-item"><i class="fa fa-swimmer"></i> Acceso a piscina</li>
                    </ul>
                    <div class="d-flex justify-content-between align-items-center">
                        <span class="precio"><i class="fa fa-tag"></i> S/. 650</span>
                        <a href="login.jsp" class="btn btn-dark"><i class="fa fa-eye"></i> Ver Más</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- BOTÓN VOLVER -->
    <div class="text-center mt-4 mb-5">
        <a href="index.jsp" class="btn btn-outline-dark btn-lg">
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