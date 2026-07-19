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

@WebServlet("/BuscarHabitacionServlet")
public class BuscarHabitacionServlet extends HttpServlet {

    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String fechaIngreso = request.getParameter("fechaIngreso");
        String fechaSalida = request.getParameter("fechaSalida");
        String tipo = request.getParameter("tipo");

        // Guardar fechas en sesión para usarlas después
        HttpSession session = request.getSession();
        session.setAttribute("fechaIngreso", fechaIngreso);
        session.setAttribute("fechaSalida", fechaSalida);

        try {
            con = cn.getConexion();
            
            // Si no hay tipo, buscar todas
            String sql = "SELECT * FROM habitaciones h " +
                        "WHERE h.estado = 'Disponible' " +
                        "AND (? = '' OR h.tipo = ?) " +
                        "AND h.id_habitacion NOT IN ( " +
                        "SELECT r.id_habitacion " +
                        "FROM reservas r " +
                        "WHERE r.estado_reserva IN ('PENDIENTE', 'CONFIRMADA') " +
                        "AND (? < r.fecha_salida " +
                        "AND ? > r.fecha_ingreso)" +
                        ")";

            ps = con.prepareStatement(sql);
            ps.setString(1, tipo);
            ps.setString(2, tipo);
            ps.setString(3, fechaIngreso);
            ps.setString(4, fechaSalida);

            rs = ps.executeQuery();
            List<Map<String, String>> habitaciones = new ArrayList<>();

            while (rs.next()) {
                Map<String, String> h = new HashMap<>();
                h.put("id", rs.getString("id_habitacion"));
                h.put("numero", rs.getString("numero"));
                h.put("tipo", rs.getString("tipo"));
                h.put("precio", rs.getString("precio"));
                h.put("capacidad", rs.getString("capacidad"));
                h.put("descripcion", rs.getString("descripcion"));
                habitaciones.add(h);
            }

            // Enviar datos a la JSP
            request.setAttribute("habitaciones", habitaciones);
            request.setAttribute("fechaIngreso", fechaIngreso);
            request.setAttribute("fechaSalida", fechaSalida);

            request.getRequestDispatcher("habitaciones.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al buscar habitaciones: " + e.getMessage());
            request.getRequestDispatcher("index.jsp")
                    .forward(request, response);
        }
    }
}