<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="config.Conexion"%>
<%@page import="java.sql.*"%>

<%
    // ==========================================
    // 1. VALIDAR SESIÓN
    // ==========================================
    if (session.getAttribute("rol") == null ||
        (int) session.getAttribute("rol") != 2) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // ==========================================
    // 2. OBTENER Y VALIDAR ID DE RESERVA
    // ==========================================
    String idReserva = request.getParameter("idReserva");
    String error = request.getParameter("error");
    
    // LIMPIAR EL ID - eliminar espacios y caracteres extraños
    if (idReserva != null) {
        idReserva = idReserva.trim().replaceAll("[^0-9]", "");
    }
    
    // VERIFICAR QUE TENGA UN ID VÁLIDO
    if (idReserva == null || idReserva.isEmpty()) {
        response.sendRedirect("mis_reservas.jsp?error=No se encontró la reserva");
        return;
    }
    
    // ==========================================
    // 3. DECLARAR VARIABLES
    // ==========================================
    String cliente = "";
    String habitacion = "";
    String fechaIngreso = "";
    String fechaSalida = "";
    String precioTotal = "";
    String metodoPago = "";
    String estado = "";
    String numeroHabitacion = "";
    String tipoHabitacion = "";
    boolean encontrado = false;
    
    // ==========================================
    // 4. CONSULTAR DATOS DE LA RESERVA
    // ==========================================
    try {
        Conexion cn = new Conexion();
        Connection con = cn.getConexion();
        
        String sql = "SELECT r.*, u.nombres, u.apellidos, h.numero, h.tipo " +
                    "FROM reservas r " +
                    "JOIN usuarios u ON r.id_usuario = u.id_usuario " +
                    "JOIN habitaciones h ON r.id_habitacion = h.id_habitacion " +
                    "WHERE r.id_reserva = ?";
        
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, Integer.parseInt(idReserva));
        ResultSet rs = ps.executeQuery();
        
        if (rs.next()) {
            encontrado = true;
            cliente = rs.getString("nombres") + " " + rs.getString("apellidos");
            numeroHabitacion = rs.getString("numero");
            tipoHabitacion = rs.getString("tipo");
            habitacion = numeroHabitacion + " - " + tipoHabitacion;
            fechaIngreso = rs.getString("fecha_ingreso");
            fechaSalida = rs.getString("fecha_salida");
            precioTotal = rs.getString("precio_total");
            metodoPago = rs.getString("metodo_pago");
            estado = rs.getString("estado_reserva");
        }
        
        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("mis_reservas.jsp?error=Error al cargar los datos de la reserva");
        return;
    }
    
    // Si no se encontró la reserva
    if (!encontrado) {
        response.sendRedirect("mis_reservas.jsp?error=Reserva no encontrada");
        return;
    }
    
    // Si la reserva ya está confirmada, redirigir a mis reservas
    if ("CONFIRMADA".equals(estado) || "COMPLETADA".equals(estado)) {
        response.sendRedirect("mis_reservas.jsp?msg=Esta reserva ya ha sido pagada");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Pagar Reserva | Palacio de Ensueño</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        body { 
            background: #f5f5f5; 
        }
        .pago-container {
            max-width: 700px;
            margin: 40px auto;
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        .header-pago {
            text-align: center;
            border-bottom: 3px solid #f59e0b;
            padding-bottom: 20px;
            margin-bottom: 25px;
        }
        .header-pago h2 { 
            color: #1a1a2e; 
        }
        .header-pago .reserva-id { 
            font-size: 14px; 
            color: #6b7280; 
        }
        .resumen-pago {
            background: #f8fafc;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            border-left: 4px solid #f59e0b;
        }
        .total-final {
            font-size: 28px;
            font-weight: bold;
            color: #f59e0b;
        }
        .tarjeta-box {
            background: #f8fafc;
            padding: 20px;
            border-radius: 10px;
            border: 1px solid #dee2e6;
        }
        .tarjeta-icon { 
            font-size: 40px; 
            color: #1a1a2e; 
        }
        .btn-pagar {
            background: #22c55e;
            color: white;
            font-weight: 600;
            padding: 12px;
            font-size: 18px;
        }
        .btn-pagar:hover { 
            background: #16a34a; 
            color: white; 
        }
        .badge-pendiente { 
            background: #f59e0b; 
            color: white; 
        }
        .badge-confirmada { 
            background: #10b981; 
            color: white; 
        }
    </style>
</head>
<body>

<div class="container">
    <div class="pago-container">
        
        <!-- ========================================== -->
        <!-- HEADER -->
        <!-- ========================================== -->
        <div class="header-pago">
            <h2><i class="fa fa-credit-card"></i> Realizar Pago</h2>
            <p class="reserva-id">Reserva N°: <strong><%= idReserva %></strong></p>
            <%
                if ("PENDIENTE".equals(estado)) {
            %>
                <span class="badge badge-pendiente"><%= estado %></span>
            <%
                } else {
            %>
                <span class="badge badge-confirmada"><%= estado %></span>
            <%
                }
            %>
        </div>

        <!-- ========================================== -->
        <!-- MENSAJES DE ERROR -->
        <!-- ========================================== -->
        <%
            if (error != null) {
        %>
            <div class="alert alert-danger alert-dismissible fade show">
                <i class="fa fa-exclamation-circle"></i> <%= error %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <%
            }
        %>

        <!-- ========================================== -->
        <!-- RESUMEN DE RESERVA -->
        <!-- ========================================== -->
        <div class="resumen-pago">
            <div class="row">
                <div class="col-6">
                    <p><strong><i class="fa fa-user"></i> Cliente:</strong> <%= cliente %></p>
                    <p><strong><i class="fa fa-bed"></i> Habitación:</strong> <%= habitacion %></p>
                </div>
                <div class="col-6 text-end">
                    <p><strong><i class="fa fa-calendar-plus"></i> Entrada:</strong> <%= fechaIngreso %></p>
                    <p><strong><i class="fa fa-calendar-minus"></i> Salida:</strong> <%= fechaSalida %></p>
                </div>
            </div>
            <div class="row mt-2">
                <div class="col-12 text-center">
                    <h4>Total a Pagar</h4>
                    <div class="total-final">S/. <%= precioTotal %></div>
                </div>
            </div>
        </div>

        <!-- ========================================== -->
        <!-- FORMULARIO DE PAGO -->
        <!-- ========================================== -->
        <form action="PagarReservaServlet" method="post" onsubmit="return validarPago()">
            <!-- CAMPOS OCULTOS -->
            <input type="hidden" name="idReserva" value="<%= idReserva %>">
            <input type="hidden" name="precioTotal" value="<%= precioTotal %>">

            <!-- MÉTODO DE PAGO -->
            <div class="mb-3">
                <label class="form-label">💳 Método de Pago</label>
                <select name="metodoPago" id="metodoPago" class="form-select" required onchange="mostrarCamposTarjeta()">
                    <option value="">Seleccionar</option>
                    <option value="Tarjeta Crédito">💳 Tarjeta Crédito</option>
                    <option value="Tarjeta Débito">💳 Tarjeta Débito</option>
                    <option value="Yape">📱 Yape</option>
                    <option value="Plin">📱 Plin</option>
                    <option value="Transferencia">🏦 Transferencia Bancaria</option>
                    <option value="Efectivo">💵 Efectivo</option>
                </select>
            </div>

            <!-- ========================================== -->
            <!-- DATOS DE TARJETA (se muestran solo para TC/TD) -->
            <!-- ========================================== -->
            <div id="camposTarjeta" style="display: none;">
                <div class="tarjeta-box">
                    <div class="row">
                        <div class="col-12 text-center mb-3">
                            <i class="fas fa-credit-card tarjeta-icon"></i>
                            <i class="fab fa-cc-visa tarjeta-icon mx-2"></i>
                            <i class="fab fa-cc-mastercard tarjeta-icon mx-2"></i>
                            <i class="fab fa-cc-amex tarjeta-icon mx-2"></i>
                        </div>
                    </div>
                    
                    <!-- Número de Tarjeta -->
                    <div class="row">
                        <div class="col-12 mb-3">
                            <label class="form-label">Número de Tarjeta</label>
                            <input type="text" id="numeroTarjeta" name="numeroTarjeta" 
                                   class="form-control" placeholder="1234 5678 9012 3456"
                                   maxlength="19" oninput="formatearNumeroTarjeta(this)">
                            <div class="form-text">Ingresa los 16 dígitos de tu tarjeta</div>
                        </div>
                    </div>
                    
                    <!-- Fecha Vencimiento y CVV -->
                    <div class="row">
                        <div class="col-6 mb-3">
                            <label class="form-label">Fecha de Vencimiento</label>
                            <input type="text" id="fechaVencimiento" name="fechaVencimiento" 
                                   class="form-control" placeholder="MM/AA" maxlength="5"
                                   oninput="formatearFechaVencimiento(this)">
                        </div>
                        <div class="col-6 mb-3">
                            <label class="form-label">CVV</label>
                            <input type="password" id="cvv" name="cvv" 
                                   class="form-control" placeholder="123" maxlength="4">
                            <div class="form-text">Código de seguridad de 3 o 4 dígitos</div>
                        </div>
                    </div>
                    
                    <!-- Titular -->
                    <div class="row">
                        <div class="col-12 mb-3">
                            <label class="form-label">Nombre del Titular</label>
                            <input type="text" id="titular" name="titular" 
                                   class="form-control" placeholder="Como aparece en la tarjeta">
                        </div>
                    </div>
                    
                    <!-- Guardar tarjeta -->
                    <div class="row">
                        <div class="col-12">
                            <div class="form-check">
                                <input class="form-check-input" type="checkbox" id="guardarTarjeta" name="guardarTarjeta">
                                <label class="form-check-label" for="guardarTarjeta">
                                    Guardar tarjeta para futuros pagos
                                </label>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Mensaje de error -->
                    <div id="errorTarjeta" class="text-danger small mt-2"></div>
                </div>
            </div>

            <!-- ========================================== -->
            <!-- MENSAJE PARA OTROS MÉTODOS DE PAGO -->
            <!-- ========================================== -->
            <div id="mensajeOtrosMetodos" style="display: none;" class="alert alert-info mt-3">
                <i class="fa fa-info-circle"></i> 
                El pago se procesará a través de nuestro sistema. 
                Un asesor se contactará contigo para confirmar la transacción.
            </div>

            <!-- ========================================== -->
            <!-- BOTÓN CONFIRMAR PAGO -->
            <!-- ========================================== -->
            <button type="submit" class="btn btn-pagar w-100 mt-3">
                <i class="fa fa-check"></i> Confirmar Pago
            </button>
        </form>

        <!-- ========================================== -->
        <!-- ENLACE PARA VOLVER -->
        <!-- ========================================== -->
        <div class="text-center mt-3">
            <a href="index.jsp" class="text-decoration-none">
                <i class="fa fa-arrow-left"></i> Volver a buscar habitaciones
            </a>
        </div>
        
        <!-- ========================================== -->
        <!-- ENLACE A MIS RESERVAS -->
        <!-- ========================================== -->
        <div class="text-center mt-2">
            <a href="mis_reservas.jsp" class="text-decoration-none text-muted">
                <i class="fa fa-history"></i> Ver historial de reservas
            </a>
        </div>

    </div>
</div>

<!-- ========================================== -->
<!-- SCRIPTS -->
<!-- ========================================== -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    /**
     * Muestra u oculta los campos de tarjeta según el método de pago seleccionado
     */
    function mostrarCamposTarjeta() {
        const metodo = document.getElementById('metodoPago').value;
        const camposTarjeta = document.getElementById('camposTarjeta');
        const mensajeOtros = document.getElementById('mensajeOtrosMetodos');
        
        if (metodo === 'Tarjeta Crédito' || metodo === 'Tarjeta Débito') {
            camposTarjeta.style.display = 'block';
            mensajeOtros.style.display = 'none';
            // Limpiar errores anteriores
            document.getElementById('errorTarjeta').textContent = '';
        } else if (metodo !== '') {
            camposTarjeta.style.display = 'none';
            mensajeOtros.style.display = 'block';
        } else {
            camposTarjeta.style.display = 'none';
            mensajeOtros.style.display = 'none';
        }
    }
    
    /**
     * Formatea el número de tarjeta en grupos de 4 dígitos
     */
    function formatearNumeroTarjeta(input) {
        let value = input.value.replace(/\D/g, '');
        if (value.length > 16) value = value.slice(0, 16);
        
        let formatted = '';
        for (let i = 0; i < value.length; i++) {
            if (i > 0 && i % 4 === 0) {
                formatted += ' ';
            }
            formatted += value[i];
        }
        input.value = formatted;
    }
    
    /**
     * Formatea la fecha de vencimiento como MM/AA
     */
    function formatearFechaVencimiento(input) {
        let value = input.value.replace(/\D/g, '');
        if (value.length > 4) value = value.slice(0, 4);
        
        if (value.length >= 2) {
            const mes = parseInt(value.slice(0, 2));
            if (mes > 12) {
                input.value = '12';
                return;
            }
            input.value = value.slice(0, 2) + '/' + value.slice(2);
        } else {
            input.value = value;
        }
    }
    
    /**
     * Valida todos los datos de la tarjeta antes de enviar
     */
    function validarPago() {
        const metodo = document.getElementById('metodoPago').value;
        
        // Si no hay método seleccionado
        if (metodo === '') {
            alert('Por favor, selecciona un método de pago');
            return false;
        }
        
        // Validar datos de tarjeta si se seleccionó TC/TD
        if (metodo === 'Tarjeta Crédito' || metodo === 'Tarjeta Débito') {
            const numero = document.getElementById('numeroTarjeta').value.replace(/\s/g, '');
            const fecha = document.getElementById('fechaVencimiento').value;
            const cvv = document.getElementById('cvv').value;
            const titular = document.getElementById('titular').value;
            const errorDiv = document.getElementById('errorTarjeta');
            
            // Validar número de tarjeta
            if (numero.length !== 16) {
                errorDiv.textContent = '❌ El número de tarjeta debe tener 16 dígitos';
                errorDiv.className = 'text-danger small mt-2';
                return false;
            }
            
            // Validar formato de fecha
            if (!fecha.match(/^\d{2}\/\d{2}$/)) {
                errorDiv.textContent = '❌ Formato de fecha inválido (MM/AA)';
                errorDiv.className = 'text-danger small mt-2';
                return false;
            }
            
            // Validar mes y año
            const mes = parseInt(fecha.split('/')[0]);
            const anio = parseInt(fecha.split('/')[1]);
            const anioActual = new Date().getFullYear() % 100;
            const mesActual = new Date().getMonth() + 1;
            
            if (mes < 1 || mes > 12) {
                errorDiv.textContent = '❌ Mes inválido (1-12)';
                errorDiv.className = 'text-danger small mt-2';
                return false;
            }
            
            if (anio < anioActual || (anio === anioActual && mes < mesActual)) {
                errorDiv.textContent = '❌ La tarjeta está vencida';
                errorDiv.className = 'text-danger small mt-2';
                return false;
            }
            
            // Validar CVV
            if (cvv.length < 3 || cvv.length > 4) {
                errorDiv.textContent = '❌ CVV debe tener 3 o 4 dígitos';
                errorDiv.className = 'text-danger small mt-2';
                return false;
            }
            
            // Validar titular
            if (titular.trim().length < 3) {
                errorDiv.textContent = '❌ Ingresa el nombre del titular';
                errorDiv.className = 'text-danger small mt-2';
                return false;
            }
            
            // Todo válido
            errorDiv.textContent = '✅ Datos de tarjeta válidos';
            errorDiv.className = 'text-success small mt-2';
            return true;
        }
        
        // Para otros métodos, no hay validación adicional
        return confirm('¿Estás seguro de realizar el pago con ' + metodo + '?');
    }
</script>

</body>
</html>