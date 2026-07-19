package servlet;

import config.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ReportesServlet")
public class ReportesServlet extends HttpServlet {

    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // Validar sesión de administrador
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("rol") == null ||
            (int) session.getAttribute("rol") != 1) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            con = cn.getConexion();

            // ==========================================
            // 1. TOTAL DE RESERVAS POR ESTADO
            // ==========================================
            String sqlReservasEstado = "SELECT estado_reserva, COUNT(*) as total " +
                                      "FROM reservas GROUP BY estado_reserva";
            ps = con.prepareStatement(sqlReservasEstado);
            rs = ps.executeQuery();
            
            Map<String, Integer> reservasPorEstado = new HashMap<>();
            int totalReservas = 0;
            while (rs.next()) {
                reservasPorEstado.put(rs.getString("estado_reserva"), rs.getInt("total"));
                totalReservas += rs.getInt("total");
            }
            rs.close();
            ps.close();

            // ==========================================
            // 2. TOTAL DE HABITACIONES POR TIPO
            // ==========================================
            String sqlHabitacionesTipo = "SELECT tipo, COUNT(*) as total " +
                                        "FROM habitaciones GROUP BY tipo";
            ps = con.prepareStatement(sqlHabitacionesTipo);
            rs = ps.executeQuery();
            
            Map<String, Integer> habitacionesPorTipo = new HashMap<>();
            int totalHabitaciones = 0;
            while (rs.next()) {
                habitacionesPorTipo.put(rs.getString("tipo"), rs.getInt("total"));
                totalHabitaciones += rs.getInt("total");
            }
            rs.close();
            ps.close();

            // ==========================================
            // 3. TOTAL DE USUARIOS POR ROL
            // ==========================================
            String sqlUsuariosRol = "SELECT r.nombre_rol, COUNT(*) as total " +
                                   "FROM usuarios u JOIN roles r ON u.id_rol = r.id_rol " +
                                   "GROUP BY r.nombre_rol";
            ps = con.prepareStatement(sqlUsuariosRol);
            rs = ps.executeQuery();
            
            Map<String, Integer> usuariosPorRol = new HashMap<>();
            int totalUsuarios = 0;
            while (rs.next()) {
                usuariosPorRol.put(rs.getString("nombre_rol"), rs.getInt("total"));
                totalUsuarios += rs.getInt("total");
            }
            rs.close();
            ps.close();

            // ==========================================
            // 4. RESERVAS POR MES (Últimos 6 meses)
            // ==========================================
            String sqlReservasMes = "SELECT DATE_FORMAT(fecha_reserva, '%Y-%m') as mes, " +
                                   "COUNT(*) as total, SUM(precio_total) as monto " +
                                   "FROM reservas " +
                                   "WHERE fecha_reserva >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH) " +
                                   "GROUP BY DATE_FORMAT(fecha_reserva, '%Y-%m') " +
                                   "ORDER BY mes ASC";
            ps = con.prepareStatement(sqlReservasMes);
            rs = ps.executeQuery();
            
            List<Map<String, String>> reservasPorMes = new ArrayList<>();
            while (rs.next()) {
                Map<String, String> mes = new HashMap<>();
                mes.put("mes", rs.getString("mes"));
                mes.put("total", rs.getString("total"));
                mes.put("monto", rs.getString("monto"));
                reservasPorMes.add(mes);
            }
            rs.close();
            ps.close();

            // ==========================================
            // 5. INGRESOS TOTALES
            // ==========================================
            String sqlIngresos = "SELECT SUM(precio_total) as total FROM reservas " +
                                "WHERE estado_reserva IN ('CONFIRMADA', 'COMPLETADA')";
            ps = con.prepareStatement(sqlIngresos);
            rs = ps.executeQuery();
            rs.next();
            double ingresosTotales = rs.getDouble("total");
            rs.close();
            ps.close();

            // ==========================================
            // 6. HABITACIONES MÁS RESERVADAS
            // ==========================================
            String sqlTopHabitaciones = "SELECT h.numero, h.tipo, COUNT(r.id_reserva) as total_reservas " +
                                       "FROM habitaciones h " +
                                       "LEFT JOIN reservas r ON h.id_habitacion = r.id_habitacion " +
                                       "GROUP BY h.id_habitacion " +
                                       "ORDER BY total_reservas DESC " +
                                       "LIMIT 5";
            ps = con.prepareStatement(sqlTopHabitaciones);
            rs = ps.executeQuery();
            
            List<Map<String, String>> topHabitaciones = new ArrayList<>();
            while (rs.next()) {
                Map<String, String> hab = new HashMap<>();
                hab.put("numero", rs.getString("numero"));
                hab.put("tipo", rs.getString("tipo"));
                hab.put("total_reservas", rs.getString("total_reservas"));
                topHabitaciones.add(hab);
            }
            rs.close();
            ps.close();

            // ==========================================
            // 7. RESERVAS RECIENTES (Últimas 10)
            // ==========================================
            String sqlReservasRecientes = "SELECT r.id_reserva, u.nombres, u.apellidos, " +
                                         "h.numero, h.tipo, r.fecha_reserva, r.estado_reserva, r.precio_total " +
                                         "FROM reservas r " +
                                         "JOIN usuarios u ON r.id_usuario = u.id_usuario " +
                                         "JOIN habitaciones h ON r.id_habitacion = h.id_habitacion " +
                                         "ORDER BY r.fecha_reserva DESC LIMIT 10";
            ps = con.prepareStatement(sqlReservasRecientes);
            rs = ps.executeQuery();
            
            List<Map<String, String>> reservasRecientes = new ArrayList<>();
            while (rs.next()) {
                Map<String, String> reserva = new HashMap<>();
                reserva.put("id", rs.getString("id_reserva"));
                reserva.put("cliente", rs.getString("nombres") + " " + rs.getString("apellidos"));
                reserva.put("habitacion", rs.getString("numero") + " - " + rs.getString("tipo"));
                reserva.put("fecha", rs.getString("fecha_reserva"));
                reserva.put("estado", rs.getString("estado_reserva"));
                reserva.put("precio", rs.getString("precio_total"));
                reservasRecientes.add(reserva);
            }
            rs.close();
            ps.close();

            // ==========================================
            // ENVIAR DATOS A LA JSP
            // ==========================================
            request.setAttribute("reservasPorEstado", reservasPorEstado);
            request.setAttribute("habitacionesPorTipo", habitacionesPorTipo);
            request.setAttribute("usuariosPorRol", usuariosPorRol);
            request.setAttribute("reservasPorMes", reservasPorMes);
            request.setAttribute("topHabitaciones", topHabitaciones);
            request.setAttribute("reservasRecientes", reservasRecientes);
            request.setAttribute("ingresosTotales", ingresosTotales);
            request.setAttribute("totalReservas", totalReservas);
            request.setAttribute("totalHabitaciones", totalHabitaciones);
            request.setAttribute("totalUsuarios", totalUsuarios);

            request.getRequestDispatcher("reportes.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al generar reportes: " + e.getMessage());
            request.getRequestDispatcher("admin.jsp").forward(request, response);
        }
    }
}