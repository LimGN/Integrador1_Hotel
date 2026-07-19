package servlet;

import config.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/PerfilServlet")
public class PerfilServlet extends HttpServlet {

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
            String sql = "SELECT u.*, r.nombre_rol FROM usuarios u " +
                        "JOIN roles r ON u.id_rol = r.id_rol " +
                        "WHERE u.id_usuario = ?";
            
            ps = con.prepareStatement(sql);
            ps.setInt(1, idUsuario);
            rs = ps.executeQuery();

            if (rs.next()) {
                request.setAttribute("idUsuario", rs.getString("id_usuario"));
                request.setAttribute("nombres", rs.getString("nombres"));
                request.setAttribute("apellidos", rs.getString("apellidos"));
                request.setAttribute("telefono", rs.getString("telefono"));
                request.setAttribute("correo", rs.getString("correo"));
                request.setAttribute("rol", rs.getString("nombre_rol"));
                request.setAttribute("fechaRegistro", rs.getString("fecha_registro"));
                request.setAttribute("estado", rs.getBoolean("estado") ? "Activo" : "Inactivo");
                
                request.getRequestDispatcher("perfil.jsp").forward(request, response);
            } else {
                response.sendRedirect("usuario.jsp?error=Usuario no encontrado");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("usuario.jsp?error=" + e.getMessage());
        }
    }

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
        String nombres = request.getParameter("nombres");
        String apellidos = request.getParameter("apellidos");
        String telefono = request.getParameter("telefono");
        String correo = request.getParameter("correo");
        String contrasena = request.getParameter("contrasena");

        try {
            con = cn.getConexion();
            
            String sql;
            if (contrasena != null && !contrasena.trim().isEmpty()) {
                // Actualizar con contraseña
                sql = "UPDATE usuarios SET nombres=?, apellidos=?, telefono=?, correo=?, contrasena=? WHERE id_usuario=?";
                ps = con.prepareStatement(sql);
                ps.setString(1, nombres);
                ps.setString(2, apellidos);
                ps.setString(3, telefono);
                ps.setString(4, correo);
                ps.setString(5, contrasena);
                ps.setInt(6, idUsuario);
            } else {
                // Actualizar sin contraseña
                sql = "UPDATE usuarios SET nombres=?, apellidos=?, telefono=?, correo=? WHERE id_usuario=?";
                ps = con.prepareStatement(sql);
                ps.setString(1, nombres);
                ps.setString(2, apellidos);
                ps.setString(3, telefono);
                ps.setString(4, correo);
                ps.setInt(5, idUsuario);
            }
            
            ps.executeUpdate();
            
            // Actualizar nombre en sesión
            session.setAttribute("usuario", nombres);
            
            response.sendRedirect("PerfilServlet?msg=Datos actualizados correctamente");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("perfil.jsp?error=" + e.getMessage());
        }
    }
}