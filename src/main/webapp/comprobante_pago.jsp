<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="config.Conexion"%>
<%@page import="java.sql.*"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="java.time.LocalDateTime"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>

<%
    // ==========================================
    // FORZAR CODIFICACIÓN UTF-8
    // ==========================================
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");
    response.setContentType("text/html; charset=UTF-8");

    // ==========================================
    // 1. VALIDAR SESIÓN
    // ==========================================
    if (session.getAttribute("rol") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // ==========================================
    // 2. OBTENER Y VALIDAR ID DE RESERVA
    // ==========================================
    String idReserva = request.getParameter("idReserva");
    String msg = request.getParameter("msg");
    
    // LIMPIAR EL ID - eliminar espacios y caracteres extraños
    if (idReserva != null) {
        idReserva = idReserva.trim().replaceAll("[^0-9]", "");
    }
    
    // VERIFICAR QUE TENGA UN ID VÁLIDO
    if (idReserva == null || idReserva.isEmpty()) {
        response.sendRedirect("mis_reservas.jsp");
        return;
    }
    
    // ==========================================
    // 3. DECLARAR VARIABLES
    // ==========================================
    String cliente = "";
    String habitacion = "";
    String fechaIngreso = "";
    String fechaSalida = "";
    String precioTotal = "0";
    String metodoPago = "";
    String estado = "";
    String fechaReserva = "";
    String tipoHabitacion = "";
    String numeroHabitacion = "";
    String telefono = "";
    String correo = "";
    int dias = 0;
    double precioPorNoche = 0;
    double igv = 0;
    double subtotal = 0;
    boolean encontrado = false;
    
    // ==========================================
    // 4. CONSULTAR DATOS DE LA RESERVA
    // ==========================================
    try {
        Conexion cn = new Conexion();
        Connection con = cn.getConexion();
        
        String sql = "SELECT r.*, u.nombres, u.apellidos, u.telefono, u.correo, h.numero, h.tipo, h.precio " +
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
            telefono = rs.getString("telefono");
            correo = rs.getString("correo");
            numeroHabitacion = rs.getString("numero");
            tipoHabitacion = rs.getString("tipo");
            habitacion = numeroHabitacion + " - " + tipoHabitacion;
            fechaIngreso = rs.getString("fecha_ingreso");
            fechaSalida = rs.getString("fecha_salida");
            precioTotal = rs.getString("precio_total");
            metodoPago = rs.getString("metodo_pago");
            estado = rs.getString("estado_reserva");
            fechaReserva = rs.getString("fecha_reserva");
            precioPorNoche = rs.getDouble("precio");
            
            // Calcular días
            java.sql.Date ingreso = rs.getDate("fecha_ingreso");
            java.sql.Date salida = rs.getDate("fecha_salida");
            dias = (int) ((salida.getTime() - ingreso.getTime()) / (1000 * 60 * 60 * 24));
            if (dias <= 0) dias = 1;
            subtotal = Double.parseDouble(precioTotal) / 1.18;
            igv = Double.parseDouble(precioTotal) - subtotal;
        }
        
        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("mis_reservas.jsp?error=Error al cargar los datos");
        return;
    }
    
    // Si no se encontró la reserva
    if (!encontrado) {
        response.sendRedirect("mis_reservas.jsp?error=Reserva no encontrada");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Comprobante de Pago - Reserva N° <%= idReserva %></title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { background: #f5f5f5; font-family: Arial, sans-serif; font-size: 12px; padding: 10px; }
        @media print {
            body { background: white; padding: 0; margin: 0; }
            .no-print { display: none !important; }
            .comprobante { border: none !important; box-shadow: none !important; margin: 0 !important; padding: 20px !important; max-width: 100% !important; }
        }
        .comprobante { max-width: 800px; margin: 20px auto; background: white; border-radius: 10px; box-shadow: 0 5px 20px rgba(0,0,0,0.1); overflow: hidden; }
        .header-comprobante { background: linear-gradient(135deg, #1a1a2e, #16213e, #0f3460); color: white; padding: 25px 30px; text-align: center; }
        .header-comprobante h1 { font-size: 22px; font-weight: bold; margin-bottom: 5px; letter-spacing: 1px; }
        .header-comprobante .hotel-info { font-size: 11px; opacity: 0.8; margin-bottom: 3px; }
        .header-comprobante .comprobante-titulo { font-size: 18px; font-weight: bold; color: #f59e0b; margin-top: 8px; letter-spacing: 2px; }
        .header-comprobante .reserva-numero { font-size: 13px; background: rgba(255,255,255,0.1); display: inline-block; padding: 3px 15px; border-radius: 20px; margin-top: 5px; }
        .contenido-comprobante { padding: 20px 30px; }
        .seccion { margin-bottom: 15px; }
        .seccion-titulo { font-size: 13px; font-weight: bold; color: #1a1a2e; border-bottom: 2px solid #f59e0b; padding-bottom: 5px; margin-bottom: 8px; }
        .seccion-titulo i { color: #f59e0b; margin-right: 5px; }
        .dato-row { display: flex; justify-content: space-between; padding: 3px 0; font-size: 12px; }
        .dato-label { color: #666; font-weight: 500; }
        .dato-value { font-weight: 600; }
        .tabla-detalles { width: 100%; border-collapse: collapse; font-size: 12px; margin: 8px 0; }
        .tabla-detalles th { background: #1a1a2e; color: white; padding: 6px 10px; text-align: left; font-weight: 600; font-size: 11px; }
        .tabla-detalles td { padding: 6px 10px; border-bottom: 1px solid #eee; }
        .tabla-detalles .total-row { background: #fef3c7; font-weight: bold; }
        .tabla-detalles .total-row td { border-bottom: 2px solid #f59e0b; }
        .resumen-pago { background: #f8fafc; border-radius: 8px; padding: 12px 15px; margin-top: 10px; border-left: 4px solid #f59e0b; }
        .total-final { font-size: 18px; font-weight: bold; color: #f59e0b; }
        .footer-comprobante { text-align: center; padding: 15px; background: #f8fafc; border-top: 1px solid #e5e7eb; font-size: 10px; color: #666; }
        .badge-estado { display: inline-block; padding: 3px 12px; border-radius: 20px; font-size: 11px; font-weight: bold; }
        .badge-estado.confirmada { background: #d1fae5; color: #065f46; }
        .acciones-print { text-align: center; padding: 15px; background: white; border-top: 1px solid #e5e7eb; }
        .acciones-print .btn { font-size: 13px; padding: 8px 25px; margin: 0 5px; }
    </style>
</head>
<body>

<div class="comprobante">
    <!-- HEADER -->
    <div class="header-comprobante">
        <h1>Hotel Palacio de Ensueño</h1>
        <div class="hotel-info">RUC: 20567890123 | Av. Principal 123, Miraflores - Lima</div>
        <div class="hotel-info">Telefono: (01) 555-1234 | Email: reservas@palacioensueno.com</div>
        <div class="comprobante-titulo">COMPROBANTE DE PAGO</div>
        <div class="reserva-numero">N° Reserva: <strong><%= idReserva %></strong></div>
    </div>
    
    <!-- CONTENIDO -->
    <div class="contenido-comprobante">
        
        <% if (msg != null) { %>
            <div class="alert alert-success text-center py-2 mb-3" style="font-size:13px;">
                <i class="fa fa-check-circle"></i> <%= msg %>
            </div>
        <% } %>
        
        <!-- Datos Cliente y Habitacion -->
        <div class="row seccion">
            <div class="col-6">
                <div class="seccion-titulo"><i class="fa fa-user"></i> Datos del Cliente</div>
                <div class="dato-row"><span class="dato-label">Cliente:</span> <span class="dato-value"><%= cliente %></span></div>
                <div class="dato-row"><span class="dato-label">Telefono:</span> <span class="dato-value"><%= telefono %></span></div>
                <div class="dato-row"><span class="dato-label">Correo:</span> <span class="dato-value"><%= correo %></span></div>
                <div class="dato-row"><span class="dato-label">Fecha Reserva:</span> <span class="dato-value"><%= fechaReserva %></span></div>
            </div>
            <div class="col-6">
                <div class="seccion-titulo"><i class="fa fa-bed"></i> Datos de la Habitacion</div>
                <div class="dato-row"><span class="dato-label">Habitacion:</span> <span class="dato-value"><%= habitacion %></span></div>
                <div class="dato-row"><span class="dato-label">Noches:</span> <span class="dato-value"><%= dias %> noches</span></div>
                <div class="dato-row"><span class="dato-label">Estado:</span> 
                    <span class="badge-estado confirmada">CONFIRMADA</span>
                </div>
                <div class="dato-row"><span class="dato-label">Metodo Pago:</span> 
                    <span class="dato-value"><%= metodoPago %></span>
                </div>
            </div>
        </div>
        
        <!-- Detalle de la Reserva -->
        <div class="seccion">
            <div class="seccion-titulo"><i class="fa fa-receipt"></i> Detalle de la Reserva</div>
            <table class="tabla-detalles">
                <thead>
                    <tr>
                        <th style="width:20%;">Concepto</th>
                        <th style="width:50%;">Detalle</th>
                        <th style="width:30%;text-align:right;">Monto</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>Fechas</td>
                        <td><strong>Ingreso:</strong> <%= fechaIngreso %><br><strong>Salida:</strong> <%= fechaSalida %></td>
                        <td style="text-align:right;"></td>
                    </tr>
                    <tr>
                        <td>Habitacion</td>
                        <td><%= habitacion %> - <%= dias %> noches x S/. <%= String.format("%.2f", precioPorNoche) %></td>
                        <td style="text-align:right;"></td>
                    </tr>
                    <tr>
                        <td>Subtotal</td>
                        <td><%= dias %> noches</td>
                        <td style="text-align:right;">S/. <%= String.format("%.2f", subtotal) %></td>
                    </tr>
                    <tr>
                        <td>IGV (18%)</td>
                        <td>Incluido</td>
                        <td style="text-align:right;">S/. <%= String.format("%.2f", igv) %></td>
                    </tr>
                    <tr class="total-row">
                        <td colspan="2"><strong>TOTAL</strong></td>
                        <td style="text-align:right;font-size:16px;color:#f59e0b;">
                            <strong>S/. <%= String.format("%.2f", Double.parseDouble(precioTotal)) %></strong>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
        
        <!-- Resumen de Pago -->
        <div class="resumen-pago">
            <div class="row">
                <div class="col-6">
                    <div class="dato-row"><span class="dato-label">Metodo de Pago:</span> 
                        <span class="dato-value"><%= metodoPago %></span>
                    </div>
                    <div class="dato-row"><span class="dato-label">Fecha de Pago:</span> 
                        <span class="dato-value"><%= LocalDateTime.now().format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm")) %></span>
                    </div>
                </div>
                <div class="col-6 text-end">
                    <div class="dato-label">Total Pagado</div>
                    <div class="total-final">S/. <%= String.format("%.2f", Double.parseDouble(precioTotal)) %></div>
                    <span class="badge-estado confirmada" style="margin-top:5px;">PAGADO</span>
                </div>
            </div>
        </div>
        
        <!-- Footer -->
        <div class="footer-comprobante">
            <p>Este comprobante es valido como constancia de pago.</p>
            <p>Gracias por confiar en Hotel Palacio de Ensueño.</p>
            <p style="font-size:9px;color:#999;">Documento generado electronicamente - <%= LocalDateTime.now().format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm")) %></p>
        </div>
    </div>
    
    <!-- Botones de accion -->
    <div class="acciones-print no-print">
        <button onclick="window.print()" class="btn btn-primary">
            <i class="fa fa-print"></i> Imprimir Comprobante
        </button>
        <button onclick="window.location.href='mis_reservas.jsp'" class="btn btn-secondary">
            <i class="fa fa-arrow-left"></i> Volver
        </button>
    </div>
</div>

</body>
</html>