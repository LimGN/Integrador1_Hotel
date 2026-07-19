package servlet;

import config.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ReservaServlet")
public class ReservaServlet extends HttpServlet {

    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("idUsuario") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int idUsuario = (int) session.getAttribute("idUsuario");
        String idHabitacion = request.getParameter("idHabitacion");
        String fechaIngreso = request.getParameter("fechaIngreso");
        String fechaSalida = request.getParameter("fechaSalida");
        String precioTotal = request.getParameter("precioTotal");
        String metodoPago = request.getParameter("metodoPago");

        try {
            con = cn.getConexion();
            
            // Verificar disponibilidad
            String sqlVerificar = "SELECT COUNT(*) FROM reservas " +
                                 "WHERE id_habitacion = ? " +
                                 "AND estado_reserva IN ('PENDIENTE', 'CONFIRMADA') " +
                                 "AND ((? BETWEEN fecha_ingreso AND fecha_salida) " +
                                 "OR (? BETWEEN fecha_ingreso AND fecha_salida) " +
                                 "OR (fecha_ingreso BETWEEN ? AND ?))";
            
            ps = con.prepareStatement(sqlVerificar);
            ps.setInt(1, Integer.parseInt(idHabitacion));
            ps.setString(2, fechaIngreso);
            ps.setString(3, fechaSalida);
            ps.setString(4, fechaIngreso);
            ps.setString(5, fechaSalida);
            rs = ps.executeQuery();
            rs.next();
            
            if (rs.getInt(1) > 0) {
                request.setAttribute("error", "La habitación no está disponible en esas fechas");
                request.getRequestDispatcher("reserva.jsp?idHabitacion=" + idHabitacion)
                       .forward(request, response);
                return;
            }
            
            // Insertar reserva
            String sql = "INSERT INTO reservas " +
                        "(id_usuario, id_habitacion, fecha_ingreso, " +
                        "fecha_salida, precio_total, estado_reserva, metodo_pago) " +
                        "VALUES (?, ?, ?, ?, ?, 'PENDIENTE', ?)";
            
            ps = con.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS);
            ps.setInt(1, idUsuario);
            ps.setInt(2, Integer.parseInt(idHabitacion));
            ps.setString(3, fechaIngreso);
            ps.setString(4, fechaSalida);
            ps.setDouble(5, Double.parseDouble(precioTotal));
            ps.setString(6, metodoPago);
            
            int resultado = ps.executeUpdate();
            
            if (resultado > 0) {
                // Obtener el ID de la reserva creada
                ResultSet rsKeys = ps.getGeneratedKeys();
                int idReserva = 0;
                if (rsKeys.next()) {
                    idReserva = rsKeys.getInt(1);
                }
                
                // Redirigir directamente a la página de pago
                response.sendRedirect("pago.jsp?idReserva=" + idReserva);
            } else {
                request.setAttribute("error", "No se pudo realizar la reserva");
                request.getRequestDispatcher("reserva.jsp?idHabitacion=" + idHabitacion)
                       .forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
            request.getRequestDispatcher("reserva.jsp?idHabitacion=" + idHabitacion)
                   .forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String idHabitacion = request.getParameter("idHabitacion");
        request.setAttribute("idHabitacion", idHabitacion);
        request.getRequestDispatcher("reserva.jsp").forward(request, response);
    }
}