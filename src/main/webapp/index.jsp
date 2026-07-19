<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // OBTENER SESIÓN
    HttpSession sesion = request.getSession(false);
    String usuario = null;
    Integer rol = null;
    if(sesion != null){
        usuario = (String) sesion.getAttribute("usuario");
        rol = (Integer) sesion.getAttribute("rol");
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Hotel Palacio de Ensueño</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        .hero {
            background: url('https://images.unsplash.com/photo-1566073771259-6a8506099945')
                        no-repeat center center/cover;
            height: 90vh;
            color: white;
            display: flex;
            align-items: center;
        }

        .overlay {
            background: rgba(0,0,0,0.5);
            padding: 40px;
            border-radius: 10px;
        }

        .card img{
            height: 250px;
            object-fit: cover;
        }

        .logo{
            height: 55px;
        }
        
        .servicio-icon {
            font-size: 3rem;
            color: #f59e0b;
            margin-bottom: 15px;
        }
        
        .servicio-card {
            transition: transform 0.3s;
            border: none;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        
        .servicio-card:hover {
            transform: translateY(-10px);
        }
        
        .navbar-nav .nav-link {
            font-weight: 500;
            transition: color 0.3s;
        }
        
        .navbar-nav .nav-link:hover {
            color: #f59e0b !important;
        }
        
        .dropdown-menu {
            background: #1a1a2e;
            border: none;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        }
        
        .dropdown-menu .dropdown-item {
            color: white;
            padding: 10px 20px;
            transition: 0.3s;
        }
        
        .dropdown-menu .dropdown-item:hover {
            background: #f59e0b;
            color: black;
        }
        
        .dropdown-menu .dropdown-item i {
            width: 20px;
            margin-right: 10px;
        }
        
        .dropdown-divider {
            border-color: rgba(255,255,255,0.1);
        }
        
        .user-avatar {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            background: #f59e0b;
            color: #1a1a2e;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 14px;
            margin-right: 8px;
        }
    </style>
</head>
<body>

<!-- ===================================== -->
<!-- HEADER / MENÚ DE NAVEGACIÓN COMPLETO  -->
<!-- ===================================== -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

    <div class="container-fluid">

        <!-- LOGO -->
        <a class="navbar-brand" href="index.jsp">
            <img src="<%= request.getContextPath() %>/img/logo.png"
                 alt="Hotel Palacio de Ensueño"
                 class="logo">
        </a>

        <!-- BOTÓN RESPONSIVE -->
        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#menu">

            <span class="navbar-toggler-icon"></span>

        </button>

        <!-- MENÚ PRINCIPAL -->
        <div class="collapse navbar-collapse" id="menu">

            <ul class="navbar-nav mx-auto">

                <!-- INICIO -->
                <li class="nav-item">
                    <a class="nav-link active" href="index.jsp">
                        <i class="fa fa-home"></i> Inicio
                    </a>
                </li>

                <!-- HABITACIONES -->
                <li class="nav-item">
                    <a class="nav-link" href="#habitaciones">
                        <i class="fa fa-bed"></i> Habitaciones
                    </a>
                </li>

                <!-- RESERVAS -->
                <li class="nav-item">
                    <a class="nav-link" href="#reservas">
                        <i class="fa fa-calendar-check"></i> Reservas
                    </a>
                </li>

                <!-- SERVICIOS -->
                <li class="nav-item">
                    <a class="nav-link" href="#servicios">
                        <i class="fa fa-concierge-bell"></i> Servicios
                    </a>
                </li>

                <!-- CONTACTO -->
                <li class="nav-item">
                    <a class="nav-link" href="#contacto">
                        <i class="fa fa-envelope"></i> Contacto
                    </a>
                </li>

                <!-- ========================================== -->
                <!-- SI EL USUARIO ESTÁ LOGUEADO                -->
                <!-- ========================================== -->
                <%
                    if(usuario != null){
                %>
                    <!-- Menú desplegable para usuario -->
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" 
                           href="#" 
                           role="button" 
                           data-bs-toggle="dropdown" 
                           aria-expanded="false">
                            <span class="user-avatar"><%= usuario.substring(0, 1).toUpperCase() %></span>
                            <%= usuario %>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end">
                            
                            <!-- Mi Perfil -->
                            <li>
                                <a class="dropdown-item" href="PerfilServlet">
                                    <i class="fa fa-user"></i> Mi Perfil
                                </a>
                            </li>
                            
                            <!-- Historial de Reservas -->
                            <li>
                                <a class="dropdown-item" href="MisReservasServlet">
                                    <i class="fa fa-history"></i> Historial de Reservas
                                </a>
                            </li>
                            
                            <!-- Pagos Realizados -->
                            <li>
                                <a class="dropdown-item" href="MisReservasServlet#pagos">
                                    <i class="fa fa-credit-card"></i> Mis Pagos
                                </a>
                            </li>
                            
                            <li><hr class="dropdown-divider"></li>
                            
                            <!-- Cerrar Sesión -->
                            <li>
                                <a class="dropdown-item text-danger" href="LogoutServlet">
                                    <i class="fa fa-sign-out-alt"></i> Cerrar Sesión
                                </a>
                            </li>
                        </ul>
                    </li>
                <%
                    } else {
                %>
                    <!-- LOGIN -->
                    <li class="nav-item">
                        <a class="btn btn-warning btn-sm ms-2" href="login.jsp">
                            <i class="fa fa-sign-in-alt"></i> Login
                        </a>
                    </li>
                <%
                    }
                %>

            </ul>

        </div>

    </div>

</nav>

<!-- ===================================== -->
<!-- HERO -->
<!-- ===================================== -->

<section class="hero">

    <div class="container text-center">

        <div class="overlay">

            <h1 class="display-4">
                Vive una experiencia única
            </h1>

            <p class="lead">
                Lujo, confort y exclusividad en un solo lugar
            </p>

            <!-- FORMULARIO DE BÚSQUEDA -->
            <form action="BuscarHabitacionServlet"
                  method="post"
                  class="row g-2 mt-4 justify-content-center">

                <!-- ENTRADA -->
                <div class="col-md-3 text-start">

                    <label class="text-white">
                        <i class="fa fa-calendar-plus"></i> Entrada
                    </label>

                    <input type="date"
                           name="fechaIngreso"
                           class="form-control"
                           required>

                </div>

                <!-- SALIDA -->
                <div class="col-md-3 text-start">

                    <label class="text-white">
                        <i class="fa fa-calendar-minus"></i> Salida
                    </label>

                    <input type="date"
                           name="fechaSalida"
                           class="form-control"
                           required>

                </div>

                <!-- TIPO -->
                <div class="col-md-3 text-start">

                    <label class="text-white">
                        <i class="fa fa-door-open"></i> Tipo de habitación
                    </label>

                    <select name="tipo"
                            class="form-select">

                        <option value="">
                            Todas
                        </option>

                        <option value="Suite">
                            Suite
                        </option>

                        <option value="Deluxe">
                            Deluxe
                        </option>

                        <option value="Estandar">
                            Estándar
                        </option>

                    </select>

                </div>

                <!-- BOTÓN -->
                <div class="col-md-3 d-flex align-items-end">

                    <button class="btn btn-warning w-100">
                        <i class="fa fa-search"></i> Buscar
                    </button>

                </div>

            </form>

        </div>

    </div>

</section>

<!-- ===================================== -->
<!-- HABITACIONES -->
<!-- ===================================== -->

<section id="habitaciones" class="container my-5">

    <h2 class="text-center mb-4">
        <i class="fa fa-bed" style="color: #f59e0b;"></i> Habitaciones Destacadas
    </h2>

    <div class="row">

        <!-- SUITE -->
        <div class="col-md-4 mb-4">

            <div class="card shadow">

                <img src="https://images.unsplash.com/photo-1611892440504-42a792e24d32"
                     class="card-img-top">

                <div class="card-body">

                    <h5 class="card-title">
                        Suite Premium
                    </h5>

                    <p class="text-muted">
                        <i class="fa fa-tag"></i> S/. 450 por noche
                    </p>
                    
                    <p>
                        <i class="fa fa-check-circle text-success"></i> Jacuzzi
                        <br>
                        <i class="fa fa-check-circle text-success"></i> Vista panorámica
                        <br>
                        <i class="fa fa-check-circle text-success"></i> Desayuno incluido
                    </p>

                    <a href="habitaciones.jsp"
                       class="btn btn-dark w-100">

                        <i class="fa fa-eye"></i> Ver más

                    </a>

                </div>

            </div>

        </div>

        <!-- DELUXE -->
        <div class="col-md-4 mb-4">

            <div class="card shadow">

                <img src="https://images.unsplash.com/photo-1566665797739-1674de7a421a"
                     class="card-img-top">

                <div class="card-body">

                    <h5 class="card-title">
                        Habitación Deluxe
                    </h5>

                    <p class="text-muted">
                        <i class="fa fa-tag"></i> S/. 300 por noche
                    </p>
                    
                    <p>
                        <i class="fa fa-check-circle text-success"></i> TV Smart
                        <br>
                        <i class="fa fa-check-circle text-success"></i> Minibar
                        <br>
                        <i class="fa fa-check-circle text-success"></i> WiFi Premium
                    </p>

                    <a href="habitaciones.jsp"
                       class="btn btn-dark w-100">

                        <i class="fa fa-eye"></i> Ver más

                    </a>

                </div>

            </div>

        </div>

        <!-- ESTÁNDAR -->
        <div class="col-md-4 mb-4">

            <div class="card shadow">

                <img src="https://images.unsplash.com/photo-1590490360182-c33d57733427"
                     class="card-img-top">

                <div class="card-body">

                    <h5 class="card-title">
                        Habitación Estándar
                    </h5>

                    <p class="text-muted">
                        <i class="fa fa-tag"></i> S/. 180 por noche
                    </p>
                    
                    <p>
                        <i class="fa fa-check-circle text-success"></i> Aire acondicionado
                        <br>
                        <i class="fa fa-check-circle text-success"></i> Baño privado
                        <br>
                        <i class="fa fa-check-circle text-success"></i> WiFi gratis
                    </p>

                    <a href="habitaciones.jsp"
                       class="btn btn-dark w-100">

                        <i class="fa fa-eye"></i> Ver más

                    </a>

                </div>

            </div>

        </div>

    </div>

    <div class="text-center mt-4">
        <a href="habitaciones.jsp" class="btn btn-warning btn-lg">
            <i class="fa fa-bed"></i> Ver todas las habitaciones
        </a>
    </div>

</section>

<!-- ===================================== -->
<!-- SERVICIOS -->
<!-- ===================================== -->

<section id="servicios" class="bg-light py-5">

    <div class="container">

        <h2 class="text-center mb-4">
            <i class="fa fa-concierge-bell" style="color: #f59e0b;"></i> Nuestros Servicios
        </h2>
        
        <p class="text-center text-muted mb-5">
            Disfruta de una experiencia única con nuestros servicios de primer nivel
        </p>

        <div class="row">

            <!-- WiFi -->
            <div class="col-md-3 mb-4">

                <div class="card servicio-card text-center p-4 h-100">

                    <div class="servicio-icon">
                        <i class="fa fa-wifi"></i>
                    </div>

                    <h4>WiFi Gratis</h4>

                    <p class="text-muted">
                        Conexión a internet de alta velocidad en todas las áreas del hotel.
                    </p>
                    
                    <span class="badge bg-success">Incluido</span>

                </div>

            </div>

            <!-- Piscina -->
            <div class="col-md-3 mb-4">

                <div class="card servicio-card text-center p-4 h-100">

                    <div class="servicio-icon">
                        <i class="fa fa-swimmer"></i>
                    </div>

                    <h4>Piscina</h4>

                    <p class="text-muted">
                        Piscina climatizada con área de hidromasaje y tumbonas exclusivas.
                    </p>
                    
                    <span class="badge bg-success">Incluido</span>

                </div>

            </div>

            <!-- Spa -->
            <div class="col-md-3 mb-4">

                <div class="card servicio-card text-center p-4 h-100">

                    <div class="servicio-icon">
                        <i class="fa fa-spa"></i>
                    </div>

                    <h4>Spa</h4>

                    <p class="text-muted">
                        Relájate con nuestros tratamientos de spa, masajes y sauna.
                    </p>
                    
                    <span class="badge bg-warning text-dark">Bajo pedido</span>

                </div>

            </div>

            <!-- Restaurante -->
            <div class="col-md-3 mb-4">

                <div class="card servicio-card text-center p-4 h-100">

                    <div class="servicio-icon">
                        <i class="fa fa-utensils"></i>
                    </div>

                    <h4>Restaurante</h4>

                    <p class="text-muted">
                        Gastronomía internacional y peruana con ingredientes de primera calidad.
                    </p>
                    
                    <span class="badge bg-warning text-dark">Bajo pedido</span>

                </div>

            </div>

        </div>

        <!-- Más servicios -->
        <div class="row mt-4">

            <!-- Gimnasio -->
            <div class="col-md-3 mb-4">

                <div class="card servicio-card text-center p-4 h-100">

                    <div class="servicio-icon">
                        <i class="fa fa-dumbbell"></i>
                    </div>

                    <h4>Gimnasio</h4>

                    <p class="text-muted">
                        Equipamiento moderno y entrenador personal disponible.
                    </p>
                    
                    <span class="badge bg-success">Incluido</span>

                </div>

            </div>

            <!-- Estacionamiento -->
            <div class="col-md-3 mb-4">

                <div class="card servicio-card text-center p-4 h-100">

                    <div class="servicio-icon">
                        <i class="fa fa-parking"></i>
                    </div>

                    <h4>Estacionamiento</h4>

                    <p class="text-muted">
                        Estacionamiento seguro y vigilado 24/7 para nuestros huéspedes.
                    </p>
                    
                    <span class="badge bg-success">Incluido</span>

                </div>

            </div>

            <!-- Room Service -->
            <div class="col-md-3 mb-4">

                <div class="card servicio-card text-center p-4 h-100">

                    <div class="servicio-icon">
                        <i class="fa fa-hotel"></i>
                    </div>

                    <h4>Room Service</h4>

                    <p class="text-muted">
                        Servicio a la habitación 24 horas con menú variado.
                    </p>
                    
                    <span class="badge bg-warning text-dark">Bajo pedido</span>

                </div>

            </div>

            <!-- Lavandería -->
            <div class="col-md-3 mb-4">

                <div class="card servicio-card text-center p-4 h-100">

                    <div class="servicio-icon">
                        <i class="fa fa-tshirt"></i>
                    </div>

                    <h4>Lavandería</h4>

                    <p class="text-muted">
                        Servicio de lavandería y planchado de ropa.
                    </p>
                    
                    <span class="badge bg-warning text-dark">Bajo pedido</span>

                </div>

            </div>

        </div>

    </div>

</section>

<!-- ===================================== -->
<!-- RESERVAS -->
<!-- ===================================== -->

<section id="reservas" class="container my-5">

    <div class="row">

        <div class="col-md-6">

            <h2 class="mb-4">
                <i class="fa fa-calendar-check" style="color: #f59e0b;"></i> Reservas
            </h2>

            <p>
                Realiza tu reserva de forma rápida y sencilla. 
                Disfruta de los mejores precios y promociones exclusivas.
            </p>

            <ul class="list-unstyled">

                <li class="mb-2">
                    <i class="fa fa-check-circle text-success"></i>
                    Reserva sin comisiones
                </li>

                <li class="mb-2">
                    <i class="fa fa-check-circle text-success"></i>
                    Cancelación gratuita hasta 24h antes
                </li>

                <li class="mb-2">
                    <i class="fa fa-check-circle text-success"></i>
                    Mejor precio garantizado
                </li>

            </ul>

            <%
                if(usuario != null){
            %>
                <a href="index.jsp#habitaciones" class="btn btn-warning btn-lg mt-3">
                    <i class="fa fa-bed"></i> Reservar ahora
                </a>
            <%
                } else {
            %>
                <a href="login.jsp" class="btn btn-warning btn-lg mt-3">
                    <i class="fa fa-sign-in-alt"></i> Iniciar sesión para reservar
                </a>
            <%
                }
            %>

        </div>

        <div class="col-md-6">

            <img src="https://images.unsplash.com/photo-1582719478250-c89cae4dc85b"
                 class="img-fluid rounded shadow"
                 alt="Reservas">

        </div>

    </div>

</section>

<!-- ===================================== -->
<!-- CONTACTO -->
<!-- ===================================== -->

<section id="contacto" class="bg-light py-5">

    <div class="container">

        <h2 class="text-center mb-4">
            <i class="fa fa-envelope" style="color: #f59e0b;"></i> Contáctanos
        </h2>

        <div class="row">

            <div class="col-md-4 mb-4">

                <div class="text-center">

                    <i class="fa fa-map-marker-alt" style="font-size: 3rem; color: #f59e0b;"></i>

                    <h5 class="mt-3">Dirección</h5>

                    <p class="text-muted">
                        Av. Principal 123<br>
                        Miraflores, Lima - Perú
                    </p>

                </div>

            </div>

            <div class="col-md-4 mb-4">

                <div class="text-center">

                    <i class="fa fa-phone" style="font-size: 3rem; color: #f59e0b;"></i>

                    <h5 class="mt-3">Teléfono</h5>

                    <p class="text-muted">
                        (01) 555-1234<br>
                        +51 987 654 321
                    </p>

                </div>

            </div>

            <div class="col-md-4 mb-4">

                <div class="text-center">

                    <i class="fa fa-envelope" style="font-size: 3rem; color: #f59e0b;"></i>

                    <h5 class="mt-3">Email</h5>

                    <p class="text-muted">
                        reservas@palacioensueno.com<br>
                        info@palacioensueno.com
                    </p>

                </div>

            </div>

        </div>

        <!-- Redes Sociales -->
        <div class="text-center mt-4">

            <a href="#" class="btn btn-outline-dark mx-2">
                <i class="fab fa-facebook"></i>
            </a>

            <a href="#" class="btn btn-outline-dark mx-2">
                <i class="fab fa-instagram"></i>
            </a>

            <a href="#" class="btn btn-outline-dark mx-2">
                <i class="fab fa-twitter"></i>
            </a>

            <a href="#" class="btn btn-outline-dark mx-2">
                <i class="fab fa-youtube"></i>
            </a>

        </div>

    </div>

</section>

<!-- ===================================== -->
<!-- FOOTER -->
<!-- ===================================== -->

<footer class="bg-dark text-white text-center py-4">

    <div class="container">

        <p class="mb-0">
            © 2026 Hotel Palacio de Ensueño | 
            Todos los derechos reservados
        </p>
        
        <p class="mt-2">
            <a href="#habitaciones" class="text-warning text-decoration-none">Habitaciones</a> |
            <a href="#servicios" class="text-warning text-decoration-none">Servicios</a> |
            <a href="#contacto" class="text-warning text-decoration-none">Contacto</a>
        </p>

    </div>

</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Smooth scroll para los enlaces del menú
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                target.scrollIntoView({
                    behavior: 'smooth',
                    block: 'start'
                });
            }
        });
    });
</script>

</body>
</html>