package servlet;

import config.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;  // ← AGREGAR ESTA IMPORTACIÓN
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/EliminarHabitacionServlet")
public class EliminarHabitacionServlet extends HttpServlet {

    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;  // ← AHORA ESTÁ DECLARADO CORRECTAMENTE

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("rol") == null ||
            (int) session.getAttribute("rol") != 1) {
            response.sendRedirect("login.jsp");
            return;
        }

        String id = request.getParameter("id");

        try {
            con = cn.getConexion();
            
            // Verificar si la habitación tiene reservas
            String sqlVerificar = "SELECT COUNT(*) FROM reservas WHERE id_habitacion = ?";
            ps = con.prepareStatement(sqlVerificar);
            ps.setInt(1, Integer.parseInt(id));
            rs = ps.executeQuery();  // ← AHORA rs ESTÁ DECLARADO
            rs.next();
            
            if (rs.getInt(1) > 0) {
                response.sendRedirect("HabitacionesAdminServlet?error=No se puede eliminar, la habitación tiene reservas asociadas");
                return;
            }
            
            String sql = "DELETE FROM habitaciones WHERE id_habitacion = ?";
            ps = con.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(id));
            ps.executeUpdate();
            
            response.sendRedirect("HabitacionesAdminServlet?msg=Habitación eliminada correctamente");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("HabitacionesAdminServlet?error=" + e.getMessage());
        }
    }
}