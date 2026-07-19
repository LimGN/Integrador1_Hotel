package servlet;

import config.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/GuardarHabitacionServlet")
public class GuardarHabitacionServlet extends HttpServlet {

    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("rol") == null ||
            (int) session.getAttribute("rol") != 1) {
            response.sendRedirect("login.jsp");
            return;
        }

        String id = request.getParameter("id");
        String numero = request.getParameter("numero");
        String tipo = request.getParameter("tipo");
        String precio = request.getParameter("precio");
        String capacidad = request.getParameter("capacidad");
        String descripcion = request.getParameter("descripcion");
        String estado = request.getParameter("estado");

        try {
            con = cn.getConexion();

            if (id != null && !id.isEmpty()) {
                // ACTUALIZAR
                String sql = "UPDATE habitaciones SET numero=?, tipo=?, precio=?, " +
                            "capacidad=?, descripcion=?, estado=? WHERE id_habitacion=?";
                ps = con.prepareStatement(sql);
                ps.setString(1, numero);
                ps.setString(2, tipo);
                ps.setDouble(3, Double.parseDouble(precio));
                ps.setInt(4, Integer.parseInt(capacidad));
                ps.setString(5, descripcion);
                ps.setString(6, estado);
                ps.setInt(7, Integer.parseInt(id));
            } else {
                // INSERTAR NUEVA
                String sql = "INSERT INTO habitaciones (numero, tipo, precio, capacidad, descripcion, estado) " +
                            "VALUES (?, ?, ?, ?, ?, ?)";
                ps = con.prepareStatement(sql);
                ps.setString(1, numero);
                ps.setString(2, tipo);
                ps.setDouble(3, Double.parseDouble(precio));
                ps.setInt(4, Integer.parseInt(capacidad));
                ps.setString(5, descripcion);
                ps.setString(6, estado);
            }

            ps.executeUpdate();
            response.sendRedirect("HabitacionesAdminServlet?msg=Habitación guardada correctamente");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("habitaciones_admin.jsp?error=" + e.getMessage());
        }
    }
}