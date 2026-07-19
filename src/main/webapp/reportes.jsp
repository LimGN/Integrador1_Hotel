<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>

<%
    if (session.getAttribute("rol") == null ||
        (int) session.getAttribute("rol") != 1) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    NumberFormat formatoMoneda = NumberFormat.getCurrencyInstance(new Locale("es", "PE"));
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Reportes | Admin Hotel</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <!-- Chart.js para gráficos -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .sidebar {
            width: 260px;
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
        .sidebar a.active { background: #f59e0b; color: black; }
        .content { margin-left: 260px; padding: 30px; }
        
        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            text-align: center;
            transition: 0.3s;
            height: 100%;
        }
        .stat-card:hover { transform: translateY(-5px); }
        .stat-icon { font-size: 40px; margin-bottom: 10px; }
        .stat-number { font-size: 32px; font-weight: bold; }
        .stat-label { color: #6b7280; font-size: 14px; }
        
        .chart-container {
            background: white;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        .chart-container canvas { max-height: 300px; }
        
        .color-pendiente { color: #f59e0b; }
        .color-confirmada { color: #10b981; }
        .color-cancelada { color: #ef4444; }
        .color-completada { color: #3b82f6; }
        
        .badge-pendiente { background: #f59e0b; color: white; }
        .badge-confirmada { background: #10b981; color: white; }
        .badge-cancelada { background: #ef4444; color: white; }
        .badge-completada { background: #3b82f6; color: white; }
    </style>
</head>
<body>

<div class="sidebar">
    <h3 class="text-center">🏨 Admin Hotel</h3>
    <a href="admin.jsp"><i class="fa fa-chart-line"></i> Dashboard</a>
    <a href="HabitacionesAdminServlet"><i class="fa fa-bed"></i> Habitaciones</a>
    <a href="ListarReservasServlet"><i class="fa fa-calendar-check"></i> Reservas</a>
    <a href="ListarUsuariosServlet"><i class="fa fa-users"></i> Usuarios</a>
    <a href="ReportesServlet" class="active"><i class="fa fa-chart-column"></i> Reportes</a>
    <a href="PerfilServlet"><i class="fa fa-user"></i> Mi Perfil</a>
    <a href="LogoutServlet"><i class="fa fa-right-from-bracket"></i> Cerrar Sesión</a>
</div>

<div class="content">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2><i class="fa fa-chart-column"></i> Reportes y Estadísticas</h2>
        <button onclick="window.location.reload()" class="btn btn-secondary">
            <i class="fa fa-sync"></i> Actualizar
        </button>
    </div>

    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
        <div class="alert alert-danger"><i class="fa fa-exclamation-circle"></i> <%= error %></div>
    <%
        }
    %>

    <!-- ========================================== -->
    <!-- TARJETAS DE ESTADÍSTICAS                    -->
    <!-- ========================================== -->
    <div class="row mb-4">
        <%
            Integer totalReservas = (Integer) request.getAttribute("totalReservas");
            Integer totalHabitaciones = (Integer) request.getAttribute("totalHabitaciones");
            Integer totalUsuarios = (Integer) request.getAttribute("totalUsuarios");
            Double ingresosTotales = (Double) request.getAttribute("ingresosTotales");
            
            if (ingresosTotales == null) ingresosTotales = 0.0;
            if (totalReservas == null) totalReservas = 0;
            if (totalHabitaciones == null) totalHabitaciones = 0;
            if (totalUsuarios == null) totalUsuarios = 0;
        %>
        
        <div class="col-md-3 mb-3">
            <div class="stat-card">
                <div class="stat-icon text-primary"><i class="fa fa-calendar-check"></i></div>
                <div class="stat-number"><%= totalReservas %></div>
                <div class="stat-label">Total Reservas</div>
            </div>
        </div>
        
        <div class="col-md-3 mb-3">
            <div class="stat-card">
                <div class="stat-icon text-success"><i class="fa fa-bed"></i></div>
                <div class="stat-number"><%= totalHabitaciones %></div>
                <div class="stat-label">Total Habitaciones</div>
            </div>
        </div>
        
        <div class="col-md-3 mb-3">
            <div class="stat-card">
                <div class="stat-icon text-warning"><i class="fa fa-users"></i></div>
                <div class="stat-number"><%= totalUsuarios %></div>
                <div class="stat-label">Total Usuarios</div>
            </div>
        </div>
        
        <div class="col-md-3 mb-3">
            <div class="stat-card">
                <div class="stat-icon text-danger"><i class="fa fa-sol"></i></div>
                <div class="stat-number"><%= formatoMoneda.format(ingresosTotales) %></div>
                <div class="stat-label">Ingresos Totales</div>
            </div>
        </div>
    </div>

    <!-- ========================================== -->
    <!-- GRÁFICOS                                   -->
    <!-- ========================================== -->
    <div class="row">
        <!-- GRÁFICO: Reservas por Estado -->
        <div class="col-md-6">
            <div class="chart-container">
                <h5><i class="fa fa-chart-pie"></i> Reservas por Estado</h5>
                <canvas id="chartReservasEstado"></canvas>
            </div>
        </div>
        
        <!-- GRÁFICO: Habitaciones por Tipo -->
        <div class="col-md-6">
            <div class="chart-container">
                <h5><i class="fa fa-chart-pie"></i> Habitaciones por Tipo</h5>
                <canvas id="chartHabitacionesTipo"></canvas>
            </div>
        </div>
    </div>

    <div class="row">
        <!-- GRÁFICO: Reservas por Mes -->
        <div class="col-md-8">
            <div class="chart-container">
                <h5><i class="fa fa-chart-bar"></i> Reservas por Mes (Últimos 6 meses)</h5>
                <canvas id="chartReservasMes"></canvas>
            </div>
        </div>
        
        <!-- GRÁFICO: Usuarios por Rol -->
        <div class="col-md-4">
            <div class="chart-container">
                <h5><i class="fa fa-chart-pie"></i> Usuarios por Rol</h5>
                <canvas id="chartUsuariosRol"></canvas>
            </div>
        </div>
    </div>

    <!-- ========================================== -->
    <!-- TOP HABITACIONES MÁS RESERVADAS            -->
    <!-- ========================================== -->
    <div class="row">
        <div class="col-md-6">
            <div class="chart-container">
                <h5><i class="fa fa-trophy"></i> Top 5 Habitaciones Más Reservadas</h5>
                <canvas id="chartTopHabitaciones"></canvas>
            </div>
        </div>
        
        <!-- ========================================== -->
        <!-- RESERVAS RECIENTES                         -->
        <!-- ========================================== -->
        <div class="col-md-6">
            <div class="chart-container">
                <h5><i class="fa fa-clock"></i> Reservas Recientes</h5>
                <%
                    List<Map<String, String>> reservasRecientes = 
                        (List<Map<String, String>>) request.getAttribute("reservasRecientes");
                    if (reservasRecientes != null && !reservasRecientes.isEmpty()) {
                %>
                <div class="table-responsive" style="max-height: 300px; overflow-y: auto;">
                    <table class="table table-striped table-sm">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Cliente</th>
                                <th>Habitación</th>
                                <th>Estado</th>
                                <th>Precio</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                int i = 1;
                                for (Map<String, String> r : reservasRecientes) {
                                    String estado = r.get("estado").toLowerCase();
                            %>
                            <tr>
                                <td><%= i++ %></td>
                                <td><%= r.get("cliente") %></td>
                                <td><%= r.get("habitacion") %></td>
                                <td><span class="badge badge-<%= estado %>"><%= r.get("estado") %></span></td>
                                <td>S/. <%= r.get("precio") %></td>
                            </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                </div>
                <%
                    } else {
                %>
                <p class="text-muted text-center">No hay reservas recientes</p>
                <%
                    }
                %>
            </div>
        </div>
    </div>

    <!-- ========================================== -->
    <!-- DETALLE DE RESERVAS POR ESTADO             -->
    <!-- ========================================== -->
    <div class="row">
        <div class="col-12">
            <div class="chart-container">
                <h5><i class="fa fa-list"></i> Detalle de Reservas por Estado</h5>
                <div class="row">
                    <%
                        Map<String, Integer> reservasPorEstado = 
                            (Map<String, Integer>) request.getAttribute("reservasPorEstado");
                        if (reservasPorEstado != null && !reservasPorEstado.isEmpty()) {
                            for (Map.Entry<String, Integer> entry : reservasPorEstado.entrySet()) {
                                String estado = entry.getKey().toLowerCase();
                                String color = "";
                                if ("pendiente".equals(estado)) color = "f59e0b";
                                else if ("confirmada".equals(estado)) color = "10b981";
                                else if ("cancelada".equals(estado)) color = "ef4444";
                                else if ("completada".equals(estado)) color = "3b82f6";
                    %>
                    <div class="col-md-3 text-center mb-2">
                        <div class="d-flex align-items-center justify-content-center">
                            <span class="badge" style="background: #<%= color %>; padding: 8px 15px; font-size: 16px;">
                                <%= entry.getKey() %>: <%= entry.getValue() %>
                            </span>
                        </div>
                    </div>
                    <%
                            }
                        }
                    %>
                </div>
            </div>
        </div>
    </div>

    <!-- Botón volver -->
    <div class="mt-3">
        <a href="admin.jsp" class="btn btn-dark">
            <i class="fa fa-arrow-left"></i> Volver al Dashboard
        </a>
    </div>
</div>

<script>
    // =============================================
    // DATOS PARA GRÁFICOS
    // =============================================
    
    // Reservas por Estado
    <%
        Map<String, Integer> reservasPorEstadoData = 
            (Map<String, Integer>) request.getAttribute("reservasPorEstado");
        if (reservasPorEstadoData == null) reservasPorEstadoData = new HashMap<>();
        
        String[] estados = {"PENDIENTE", "CONFIRMADA", "CANCELADA", "COMPLETADA"};
        String[] coloresEstado = {"#f59e0b", "#10b981", "#ef4444", "#3b82f6"};
        StringBuilder labelsEstado = new StringBuilder();
        StringBuilder dataEstado = new StringBuilder();
        StringBuilder coloresEstadoStr = new StringBuilder();
        
        for (String estado : estados) {
            int valor = reservasPorEstadoData.getOrDefault(estado, 0);
            labelsEstado.append("'").append(estado).append("',");
            dataEstado.append(valor).append(",");
            String color = "#f59e0b";
            if ("CONFIRMADA".equals(estado)) color = "#10b981";
            else if ("CANCELADA".equals(estado)) color = "#ef4444";
            else if ("COMPLETADA".equals(estado)) color = "#3b82f6";
            coloresEstadoStr.append("'").append(color).append("',");
        }
    %>
    
    // Habitaciones por Tipo
    <%
        Map<String, Integer> habitacionesPorTipo = 
            (Map<String, Integer>) request.getAttribute("habitacionesPorTipo");
        if (habitacionesPorTipo == null) habitacionesPorTipo = new HashMap<>();
        
        StringBuilder labelsTipo = new StringBuilder();
        StringBuilder dataTipo = new StringBuilder();
        for (Map.Entry<String, Integer> entry : habitacionesPorTipo.entrySet()) {
            labelsTipo.append("'").append(entry.getKey()).append("',");
            dataTipo.append(entry.getValue()).append(",");
        }
    %>
    
    // Usuarios por Rol
    <%
        Map<String, Integer> usuariosPorRol = 
            (Map<String, Integer>) request.getAttribute("usuariosPorRol");
        if (usuariosPorRol == null) usuariosPorRol = new HashMap<>();
        
        StringBuilder labelsRol = new StringBuilder();
        StringBuilder dataRol = new StringBuilder();
        String[] coloresRol = {"#3b82f6", "#f59e0b"};
        int idxRol = 0;
        for (Map.Entry<String, Integer> entry : usuariosPorRol.entrySet()) {
            labelsRol.append("'").append(entry.getKey()).append("',");
            dataRol.append(entry.getValue()).append(",");
            idxRol++;
        }
    %>
    
    // Reservas por Mes
    <%
        List<Map<String, String>> reservasPorMes = 
            (List<Map<String, String>>) request.getAttribute("reservasPorMes");
        if (reservasPorMes == null) reservasPorMes = new ArrayList<>();
        
        StringBuilder labelsMes = new StringBuilder();
        StringBuilder dataMes = new StringBuilder();
        for (Map<String, String> mes : reservasPorMes) {
            labelsMes.append("'").append(mes.get("mes")).append("',");
            dataMes.append(mes.get("total")).append(",");
        }
    %>
    
    // Top Habitaciones
    <%
        List<Map<String, String>> topHabitaciones = 
            (List<Map<String, String>>) request.getAttribute("topHabitaciones");
        if (topHabitaciones == null) topHabitaciones = new ArrayList<>();
        
        StringBuilder labelsTop = new StringBuilder();
        StringBuilder dataTop = new StringBuilder();
        for (Map<String, String> hab : topHabitaciones) {
            labelsTop.append("'H").append(hab.get("numero")).append("',");
            dataTop.append(hab.get("total_reservas")).append(",");
        }
    %>

    // =============================================
    // CREAR GRÁFICOS
    // =============================================
    document.addEventListener('DOMContentLoaded', function() {
        
        // 1. Reservas por Estado (Doughnut)
        const ctx1 = document.getElementById('chartReservasEstado').getContext('2d');
        new Chart(ctx1, {
            type: 'doughnut',
            data: {
                labels: [<%= labelsEstado.toString() %>],
                datasets: [{
                    data: [<%= dataEstado.toString() %>],
                    backgroundColor: [<%= coloresEstadoStr.toString() %>],
                    borderWidth: 2
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { position: 'bottom' }
                }
            }
        });
        
        // 2. Habitaciones por Tipo (Pie)
        const ctx2 = document.getElementById('chartHabitacionesTipo').getContext('2d');
        new Chart(ctx2, {
            type: 'pie',
            data: {
                labels: [<%= labelsTipo.toString() %>],
                datasets: [{
                    data: [<%= dataTipo.toString() %>],
                    backgroundColor: ['#3b82f6', '#f59e0b', '#10b981'],
                    borderWidth: 2
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { position: 'bottom' }
                }
            }
        });
        
        // 3. Usuarios por Rol (Pie)
        const ctx3 = document.getElementById('chartUsuariosRol').getContext('2d');
        new Chart(ctx3, {
            type: 'pie',
            data: {
                labels: [<%= labelsRol.toString() %>],
                datasets: [{
                    data: [<%= dataRol.toString() %>],
                    backgroundColor: ['#3b82f6', '#f59e0b'],
                    borderWidth: 2
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { position: 'bottom' }
                }
            }
        });
        
        // 4. Reservas por Mes (Bar)
        const ctx4 = document.getElementById('chartReservasMes').getContext('2d');
        new Chart(ctx4, {
            type: 'bar',
            data: {
                labels: [<%= labelsMes.toString() %>],
                datasets: [{
                    label: 'Reservas',
                    data: [<%= dataMes.toString() %>],
                    backgroundColor: '#3b82f6',
                    borderColor: '#2563eb',
                    borderWidth: 2,
                    borderRadius: 5
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { display: false }
                },
                scales: {
                    y: { beginAtZero: true, ticks: { stepSize: 1 } }
                }
            }
        });
        
        // 5. Top Habitaciones (Bar horizontal)
        const ctx5 = document.getElementById('chartTopHabitaciones').getContext('2d');
        new Chart(ctx5, {
            type: 'bar',
            data: {
                labels: [<%= labelsTop.toString() %>],
                datasets: [{
                    label: 'Reservas',
                    data: [<%= dataTop.toString() %>],
                    backgroundColor: '#f59e0b',
                    borderColor: '#d97706',
                    borderWidth: 2,
                    borderRadius: 5
                }]
            },
            options: {
                indexAxis: 'y',
                responsive: true,
                plugins: {
                    legend: { display: false }
                },
                scales: {
                    x: { beginAtZero: true, ticks: { stepSize: 1 } }
                }
            }
        });
    });
</script>

</body>
</html>