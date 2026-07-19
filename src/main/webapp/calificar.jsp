<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="config.Conexion"%>
<%@page import="java.sql.*"%>

<%
    if (session.getAttribute("rol") == null ||
        (int) session.getAttribute("rol") != 2) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String idReserva = request.getParameter("idReserva");
    if (idReserva == null || idReserva.isEmpty()) {
        response.sendRedirect("mis_reservas.jsp");
        return;
    }
    
    String habitacion = "";
    try {
        Conexion cn = new Conexion();
        Connection con = cn.getConexion();
        String sql = "SELECT h.numero, h.tipo FROM reservas r " +
                    "JOIN habitaciones h ON r.id_habitacion = h.id_habitacion " +
                    "WHERE r.id_reserva = ?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, Integer.parseInt(idReserva));
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            habitacion = rs.getString("numero") + " - " + rs.getString("tipo");
        }
        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Calificar Reserva | Palacio de Ensueño</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        .calificar-container {
            max-width: 600px;
            margin: 50px auto;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        .estrellas {
            font-size: 50px;
            cursor: pointer;
            color: #ddd;
            transition: 0.3s;
        }
        .estrellas:hover, .estrellas.seleccionada {
            color: #f59e0b;
        }
        .estrellas.seleccionada {
            color: #f59e0b;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="calificar-container">
        <h2 class="text-center mb-4"><i class="fa fa-star" style="color: #f59e0b;"></i> Calificar Reserva</h2>
        
        <div class="text-center mb-4">
            <p><strong>Habitación:</strong> <%= habitacion %></p>
            <p><strong>Reserva N°:</strong> <%= idReserva %></p>
        </div>

        <form action="CalificarServlet" method="post">
            <input type="hidden" name="idReserva" value="<%= idReserva %>">
            
            <div class="mb-4 text-center">
                <label class="form-label fw-bold">¿Cómo calificas tu experiencia?</label>
                <div id="estrellas-container">
                    <i class="fas fa-star estrellas" data-valor="1" onclick="seleccionarEstrella(1)"></i>
                    <i class="fas fa-star estrellas" data-valor="2" onclick="seleccionarEstrella(2)"></i>
                    <i class="fas fa-star estrellas" data-valor="3" onclick="seleccionarEstrella(3)"></i>
                    <i class="fas fa-star estrellas" data-valor="4" onclick="seleccionarEstrella(4)"></i>
                    <i class="fas fa-star estrellas" data-valor="5" onclick="seleccionarEstrella(5)"></i>
                </div>
                <input type="hidden" name="puntuacion" id="puntuacion" value="0" required>
                <div id="texto-calificacion" class="mt-2 fw-bold" style="color: #f59e0b;"></div>
            </div>

            <div class="mb-3">
                <label class="form-label">💬 Comentario (opcional)</label>
                <textarea name="comentario" class="form-control" rows="4" 
                          placeholder="Cuéntanos tu experiencia en el Hotel Palacio de Ensueño..."></textarea>
            </div>

            <button type="submit" class="btn btn-warning w-100">
                <i class="fa fa-check"></i> Enviar Calificación
            </button>
        </form>

        <div class="text-center mt-3">
            <a href="mis_reservas.jsp" class="text-decoration-none">← Volver a mis reservas</a>
        </div>
    </div>
</div>

<script>
    let puntuacionSeleccionada = 0;
    
    function seleccionarEstrella(valor) {
        puntuacionSeleccionada = valor;
        document.getElementById('puntuacion').value = valor;
        
        // Actualizar estrellas
        const estrellas = document.querySelectorAll('.estrellas');
        estrellas.forEach((estrella, index) => {
            if (index < valor) {
                estrella.classList.add('seleccionada');
            } else {
                estrella.classList.remove('seleccionada');
            }
        });
        
        // Texto según puntuación
        const textos = {
            1: '⭐ Muy Malo - No cumplió con mis expectativas',
            2: '⭐⭐ Malo - Necesita mejorar',
            3: '⭐⭐⭐ Regular - Aceptable pero mejorable',
            4: '⭐⭐⭐⭐ Bueno - Buena experiencia',
            5: '⭐⭐⭐⭐⭐ Excelente - ¡Experiencia perfecta!'
        };
        document.getElementById('texto-calificacion').textContent = textos[valor] || '';
    }
</script>

</body>
</html>