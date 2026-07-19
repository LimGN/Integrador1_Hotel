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

@WebServlet("/ListarUsuariosServlet")
public class ListarUsuariosServlet extends HttpServlet {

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
            String sql = "SELECT u.*, r.nombre_rol FROM usuarios u " +
                        "JOIN roles r ON u.id_rol = r.id_rol " +
                        "ORDER BY u.id_usuario";
            
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();

            List<Map<String, String>> usuarios = new ArrayList<>();

            while (rs.next()) {
                Map<String, String> usuario = new HashMap<>();
                usuario.put("id", rs.getString("id_usuario"));
                usuario.put("nombres", rs.getString("nombres"));
                usuario.put("apellidos", rs.getString("apellidos"));
                usuario.put("telefono", rs.getString("telefono"));
                usuario.put("correo", rs.getString("correo"));
                usuario.put("rol", rs.getString("nombre_rol"));
                usuario.put("estado", rs.getBoolean("estado") ? "Activo" : "Inactivo");
                usuarios.add(usuario);
            }

            request.setAttribute("usuarios", usuarios);
            request.getRequestDispatcher("usuarios_admin.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
            request.getRequestDispatcher("admin.jsp").forward(request, response);
        }
    }
}