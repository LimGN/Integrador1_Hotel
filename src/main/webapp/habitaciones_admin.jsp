<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>

<%
    if (session.getAttribute("rol") == null ||
        (int) session.getAttribute("rol") != 1) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String msg = request.getParameter("msg");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestionar Habitaciones | Admin</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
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
        .estado-disponible { color: #10b981; font-weight: bold; }
        .estado-ocupada { color: #f59e0b; font-weight: bold; }
        .estado-mantenimiento { color: #ef4444; font-weight: bold; }
        .btn-accion { padding: 5px 10px; font-size: 12px; margin: 2px; }
        .modal-header { background: #111827; color: white; }
        .modal-header .btn-close { background: white; }
    </style>
</head>
<body>

<div class="sidebar">
    <h3 class="text-center">🏨 Admin Hotel</h3>
    <a href="admin.jsp"><i class="fa fa-chart-line"></i> Dashboard</a>
    <a href="HabitacionesAdminServlet" class="active"><i class="fa fa-bed"></i> Habitaciones</a>
    <a href="ListarReservasServlet"><i class="fa fa-calendar-check"></i> Reservas</a>
    <a href="ListarUsuariosServlet"><i class="fa fa-users"></i> Usuarios</a>
    <a href="LogoutServlet"><i class="fa fa-right-from-bracket"></i> Cerrar Sesión</a>
</div>

<div class="content">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2><i class="fa fa-bed"></i> Gestión de Habitaciones</h2>
        <div>
            <button class="btn btn-warning" onclick="abrirModalNuevo()">
                <i class="fa fa-plus"></i> Nueva Habitación
            </button>
            <a href="admin.jsp" class="btn btn-dark">
                <i class="fa fa-arrow-left"></i> Volver
            </a>
        </div>
    </div>

    <!-- Mensajes -->
    <% if (msg != null) { %>
        <div class="alert alert-success alert-dismissible fade show">
            <i class="fa fa-check-circle"></i> <%= msg %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>
    
    <% if (error != null) { %>
        <div class="alert alert-danger alert-dismissible fade show">
            <i class="fa fa-exclamation-circle"></i> <%= error %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>

    <!-- Tabla de habitaciones -->
    <%
        List<Map<String, String>> habitaciones = (List<Map<String, String>>) request.getAttribute("habitaciones");
        if (habitaciones == null || habitaciones.isEmpty()) {
    %>
        <div class="alert alert-info text-center">
            <i class="fa fa-info-circle"></i> No hay habitaciones registradas.
            <button class="btn btn-warning btn-sm ms-2" onclick="abrirModalNuevo()">
                <i class="fa fa-plus"></i> Agregar primera habitación
            </button>
        </div>
    <%
        } else {
    %>
        <div class="table-responsive">
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Número</th>
                        <th>Tipo</th>
                        <th>Precio</th>
                        <th>Capacidad</th>
                        <th>Descripción</th>
                        <th>Estado</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (Map<String, String> h : habitaciones) {
                            String estadoClase = "estado-" + h.get("estado").toLowerCase();
                    %>
                    <tr>
                        <td><%= h.get("id") %></td>
                        <td><strong><%= h.get("numero") %></strong></td>
                        <td><span class="badge bg-info"><%= h.get("tipo") %></span></td>
                        <td>S/. <%= h.get("precio") %></td>
                        <td><%= h.get("capacidad") %> personas</td>
                        <td><%= h.get("descripcion") != null ? h.get("descripcion").substring(0, Math.min(30, h.get("descripcion").length())) + "..." : "" %></td>
                        <td class="<%= estadoClase %>"><%= h.get("estado") %></td>
                        <td>
                            <button class="btn btn-warning btn-accion" onclick="abrirModalEditar('<%= h.get("id") %>')">
                                <i class="fa fa-edit"></i> Editar
                            </button>
                            <button class="btn btn-danger btn-accion" onclick="eliminarHabitacion('<%= h.get("id") %>')">
                                <i class="fa fa-trash"></i> Eliminar
                            </button>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
    <%
        }
    %>

    <!-- Contador de habitaciones -->
    <div class="mt-3 text-muted">
        <i class="fa fa-bed"></i> Total: <%= habitaciones != null ? habitaciones.size() : 0 %> habitaciones
    </div>
</div>

<!-- ============================================ -->
<!-- MODAL PARA NUEVA / EDICIÓN DE HABITACIÓN    -->
<!-- ============================================ -->
<div class="modal fade" id="modalHabitacion" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modalTitulo"><i class="fa fa-bed"></i> Nueva Habitación</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form id="formHabitacion" action="GuardarHabitacionServlet" method="post">
                <div class="modal-body">
                    <input type="hidden" name="id" id="editId">
                    
                    <div class="row">
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Número de Habitación</label>
                            <input type="text" name="numero" id="editNumero" class="form-control" placeholder="Ej: 101" required>
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Tipo</label>
                            <select name="tipo" id="editTipo" class="form-select" required>
                                <option value="">Seleccionar</option>
                                <option value="Suite">Suite</option>
                                <option value="Deluxe">Deluxe</option>
                                <option value="Estandar">Estándar</option>
                            </select>
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Precio por Noche (S/.)</label>
                            <input type="number" name="precio" id="editPrecio" class="form-control" placeholder="0.00" step="0.01" required>
                        </div>
                    </div>
                    
                    <div class="row">
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Capacidad (personas)</label>
                            <input type="number" name="capacidad" id="editCapacidad" class="form-control" placeholder="2" min="1" required>
                        </div>
                        <div class="col-md-8 mb-3">
                            <label class="form-label">Estado</label>
                            <select name="estado" id="editEstado" class="form-select" required>
                                <option value="Disponible">Disponible</option>
                                <option value="Ocupada">Ocupada</option>
                                <option value="Mantenimiento">Mantenimiento</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">Descripción</label>
                        <textarea name="descripcion" id="editDescripcion" class="form-control" rows="3" 
                                  placeholder="Descripción de la habitación, servicios incluidos, etc."></textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-warning">
                        <i class="fa fa-save"></i> Guardar Habitación
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Variables para el modal
    let modalInstance = null;
    
    function abrirModalNuevo() {
        document.getElementById('modalTitulo').innerHTML = '<i class="fa fa-plus"></i> Nueva Habitación';
        document.getElementById('editId').value = '';
        document.getElementById('editNumero').value = '';
        document.getElementById('editTipo').value = '';
        document.getElementById('editPrecio').value = '';
        document.getElementById('editCapacidad').value = '';
        document.getElementById('editEstado').value = 'Disponible';
        document.getElementById('editDescripcion').value = '';
        
        if (!modalInstance) {
            modalInstance = new bootstrap.Modal(document.getElementById('modalHabitacion'));
        }
        modalInstance.show();
    }
    
    function abrirModalEditar(id) {
        // Obtener datos de la fila
        const fila = event.target.closest('tr');
        const celdas = fila.querySelectorAll('td');
        
        document.getElementById('modalTitulo').innerHTML = '<i class="fa fa-edit"></i> Editar Habitación';
        document.getElementById('editId').value = celdas[0].textContent.trim();
        document.getElementById('editNumero').value = celdas[1].textContent.trim();
        document.getElementById('editTipo').value = celdas[2].textContent.trim();
        document.getElementById('editPrecio').value = celdas[3].textContent.replace('S/. ', '').trim();
        document.getElementById('editCapacidad').value = celdas[4].textContent.replace(' personas', '').trim();
        document.getElementById('editEstado').value = celdas[6].textContent.trim();
        document.getElementById('editDescripcion').value = celdas[5].textContent.replace('...', '').trim();
        
        if (!modalInstance) {
            modalInstance = new bootstrap.Modal(document.getElementById('modalHabitacion'));
        }
        modalInstance.show();
    }
    
    function eliminarHabitacion(id) {
        if (confirm('¿Estás seguro de eliminar esta habitación?\nEsta acción no se puede deshacer.')) {
            window.location.href = 'EliminarHabitacionServlet?id=' + id;
        }
    }
</script>

</body>
</html>