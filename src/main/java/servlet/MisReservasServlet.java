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

@WebServlet("/MisReservasServlet")
public class MisReservasServlet extends HttpServlet {

    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("idUsuario") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int idUsuario = (int) session.getAttribute("idUsuario");

        try {
            con = cn.getConexion();
            
            String sql = "SELECT r.*, h.numero, h.tipo, h.precio " +
                        "FROM reservas r " +
                        "JOIN habitaciones h ON r.id_habitacion = h.id_habitacion " +
                        "WHERE r.id_usuario = ? " +
                        "ORDER BY r.fecha_reserva DESC";
            
            ps = con.prepareStatement(sql);
            ps.setInt(1, idUsuario);
            rs = ps.executeQuery();

            List<Map<String, String>> reservas = new ArrayList<>();

            while (rs.next()) {
                Map<String, String> reserva = new HashMap<>();
                reserva.put("id", rs.getString("id_reserva"));
                reserva.put("habitacion", rs.getString("numero") + " - " + rs.getString("tipo"));
                reserva.put("fechaIngreso", rs.getString("fecha_ingreso"));
                reserva.put("fechaSalida", rs.getString("fecha_salida"));
                reserva.put("precio", rs.getString("precio_total"));
                reserva.put("estado", rs.getString("estado_reserva"));
                reserva.put("metodoPago", rs.getString("metodo_pago"));
                reservas.add(reserva);
            }

            request.setAttribute("reservas", reservas);
            request.getRequestDispatcher("mis_reservas.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
            request.getRequestDispatcher("usuario.jsp").forward(request, response);
        }
    }
}