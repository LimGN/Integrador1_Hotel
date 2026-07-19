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

@WebServlet("/HabitacionesAdminServlet")
public class HabitacionesAdminServlet extends HttpServlet {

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
            String sql = "SELECT * FROM habitaciones ORDER BY id_habitacion";
            ps = con.prepareStatement(sql);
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
                h.put("estado", rs.getString("estado"));
                habitaciones.add(h);
            }

            request.setAttribute("habitaciones", habitaciones);
            request.getRequestDispatcher("habitaciones_admin.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
            request.getRequestDispatcher("admin.jsp").forward(request, response);
        }
    }
}