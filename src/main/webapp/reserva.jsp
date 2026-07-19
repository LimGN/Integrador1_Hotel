<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="config.Conexion"%>
<%@page import="java.sql.*"%>

<%
    if (session.getAttribute("rol") == null ||
        (int) session.getAttribute("rol") != 2) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String usuario = (String) session.getAttribute("usuario");
    String idHabitacion = request.getParameter("idHabitacion");
    
    // OBTENER FECHAS DE LA URL O DE LA SESIÓN
    String fechaIngreso = request.getParameter("fechaIngreso");
    String fechaSalida = request.getParameter("fechaSalida");
    
    // Si no vienen por parámetro, intentar de la sesión
    if (fechaIngreso == null || fechaIngreso.isEmpty()) {
        fechaIngreso = (String) session.getAttribute("fechaIngreso");
    }
    if (fechaSalida == null || fechaSalida.isEmpty()) {
        fechaSalida = (String) session.getAttribute("fechaSalida");
    }
    
    String precioPorNoche = "0";
    String tipoHabitacion = "";
    String numeroHabitacion = "";
    
    if (idHabitacion != null && !idHabitacion.isEmpty()) {
        try {
            Conexion cn = new Conexion();
            Connection con = cn.getConexion();
            String sql = "SELECT numero, tipo, precio FROM habitaciones WHERE id_habitacion = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(idHabitacion));
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                numeroHabitacion = rs.getString("numero");
                tipoHabitacion = rs.getString("tipo");
                precioPorNoche = rs.getString("precio");
            }
            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Reservar | Palacio de Ensueño</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        .sidebar {
            width: 250px;
            height: 100vh;
            position: fixed;
            background: #111827;
            color: white;
            padding-top: 20px;
        }
        .sidebar a {
            display: block;
            color: white;
            padding: 15px 25px;
            text-decoration: none;
            transition: 0.3s;
        }
        .sidebar a:hover { background: #f59e0b; color: black; }
        .content { margin-left: 250px; padding: 30px; }
        .form-box {
            max-width: 600px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        .resumen-box {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            border-left: 4px solid #f59e0b;
        }
        .precio-total {
            font-size: 28px;
            font-weight: bold;
            color: #f59e0b;
        }
        .fecha-info {
            background: #e8f0fe;
            padding: 10px 15px;
            border-radius: 8px;
            margin-bottom: 15px;
            border: 1px solid #d4e2f7;
        }
    </style>
</head>
<body>

<div class="sidebar">
    <h3 class="text-center">🏨 Palacio</h3>
    <a href="usuario.jsp"><i class="fa fa-home"></i> Inicio</a>
    <a href="index.jsp"><i class="fa fa-bed"></i> Buscar Habitaciones</a>
    <a href="MisReservasServlet"><i class="fa fa-calendar"></i> Mis Reservas</a>
    <a href="#"><i class="fa fa-user"></i> Mi Perfil</a>
    <a href="LogoutServlet"><i class="fa fa-right-from-bracket"></i> Cerrar Sesión</a>
</div>

<div class="content">
    <div class="form-box">
        <h3 class="text-center mb-4">📝 Confirmar Reserva</h3>
        <p class="text-center text-muted">Usuario: <strong><%= usuario %></strong></p>
        
        <!-- Fechas seleccionadas -->
        <div class="fecha-info">
            <div class="row">
                <div class="col-6">
                    <i class="fa fa-calendar-plus text-warning"></i>
                    <strong>Entrada:</strong> 
                    <span id="fechaIngresoDisplay"><%= fechaIngreso != null ? fechaIngreso : "No seleccionada" %></span>
                </div>
                <div class="col-6">
                    <i class="fa fa-calendar-minus text-warning"></i>
                    <strong>Salida:</strong> 
                    <span id="fechaSalidaDisplay"><%= fechaSalida != null ? fechaSalida : "No seleccionada" %></span>
                </div>
            </div>
        </div>
        
        <!-- Habitación seleccionada -->
        <div class="resumen-box mb-4">
            <h5><i class="fa fa-bed"></i> Habitación Seleccionada</h5>
            <p><strong>Número:</strong> <%= numeroHabitacion %></p>
            <p><strong>Tipo:</strong> <%= tipoHabitacion %></p>
            <p><strong>Precio por noche:</strong> S/. <%= precioPorNoche %></p>
        </div>

        <form id="formReserva" action="ReservaServlet" method="post">
            <input type="hidden" name="idHabitacion" value="<%= idHabitacion %>">
            <input type="hidden" name="precioPorNoche" id="precioPorNoche" value="<%= precioPorNoche %>">
            <input type="hidden" name="precioTotal" id="precioTotal" value="">

            <!-- Fechas pre-cargadas -->
            <div class="mb-3">
                <label class="form-label">📅 Fecha de Ingreso</label>
                <input type="date" name="fechaIngreso" id="fechaIngreso" 
                       class="form-control" required 
                       value="<%= fechaIngreso != null ? fechaIngreso : "" %>"
                       onchange="calcularPrecio()">
            </div>

            <div class="mb-3">
                <label class="form-label">📅 Fecha de Salida</label>
                <input type="date" name="fechaSalida" id="fechaSalida" 
                       class="form-control" required 
                       value="<%= fechaSalida != null ? fechaSalida : "" %>"
                       onchange="calcularPrecio()">
            </div>

            <!-- Resumen precio -->
            <div class="resumen-box mb-3">
                <div class="row">
                    <div class="col-6">
                        <p class="mb-0">Noches:</p>
                        <p class="mb-0">Precio por noche:</p>
                        <p class="mb-0">IGV (18%):</p>
                        <h5 class="mt-2">Total a pagar:</h5>
                    </div>
                    <div class="col-6 text-end">
                        <p class="mb-0" id="diasReserva">0</p>
                        <p class="mb-0">S/. <span id="precioNoche"><%= precioPorNoche %></span></p>
                        <p class="mb-0">S/. <span id="igv">0.00</span></p>
                        <h5 class="mt-2 precio-total">S/. <span id="totalPagar">0.00</span></h5>
                    </div>
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label">💳 Método de Pago</label>
                <select name="metodoPago" class="form-select" required>
                    <option value="">Seleccionar</option>
                    <option value="Tarjeta Crédito">💳 Tarjeta Crédito</option>
                    <option value="Tarjeta Débito">💳 Tarjeta Débito</option>
                    <option value="Yape">📱 Yape</option>
                    <option value="Plin">📱 Plin</option>
                    <option value="Efectivo">💵 Efectivo</option>
                    <option value="Transferencia">🏦 Transferencia Bancaria</option>
                </select>
            </div>

            <button type="submit" class="btn btn-warning w-100">
                <i class="fa fa-check"></i> Confirmar Reserva
            </button>
        </form>

        <%
            String error = (String) request.getAttribute("error");
            if (error != null) {
        %>
            <div class="alert alert-danger mt-3"><%= error %></div>
        <%
            }
        %>

        <div class="text-center mt-3">
            <a href="index.jsp" class="text-decoration-none">← Volver a buscar</a>
        </div>
    </div>
</div>

<script>
    // Calcular precio automáticamente al cargar la página
    document.addEventListener('DOMContentLoaded', function() {
        calcularPrecio();
    });

    function calcularPrecio() {
        const fechaIngreso = document.getElementById('fechaIngreso').value;
        const fechaSalida = document.getElementById('fechaSalida').value;
        const precioNoche = parseFloat(document.getElementById('precioPorNoche').value);
        
        if (fechaIngreso && fechaSalida && precioNoche > 0) {
            const ingreso = new Date(fechaIngreso);
            const salida = new Date(fechaSalida);
            
            if (salida > ingreso) {
                const diffTime = Math.abs(salida - ingreso);
                const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));
                
                const subtotal = diffDays * precioNoche;
                const igv = subtotal * 0.18;
                const total = subtotal + igv;
                
                document.getElementById('diasReserva').textContent = diffDays;
                document.getElementById('igv').textContent = igv.toFixed(2);
                document.getElementById('totalPagar').textContent = total.toFixed(2);
                document.getElementById('precioTotal').value = total.toFixed(2);
            }
        }
    }
</script>

</body>
</html>