package servlet;

import config.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/RegistroServlet")
public class RegistroServlet extends HttpServlet {

    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String nombre = request.getParameter("nombre");
        String apellidos = request.getParameter("apellidos");
        String telefono = request.getParameter("telefono");
        String correo = request.getParameter("correo");
        String password = request.getParameter("password");

        try {
            con = cn.getConexion();
            String sql = "INSERT INTO usuarios " +
                        "(nombres, apellidos, telefono, correo, contrasena, id_rol) " +
                        "VALUES (?, ?, ?, ?, ?, 2)";
            ps = con.prepareStatement(sql);
            ps.setString(1, nombre);
            ps.setString(2, apellidos);
            ps.setString(3, telefono);
            ps.setString(4, correo);
            ps.setString(5, password);

            int resultado = ps.executeUpdate();
            if (resultado > 0) {
                // REDIRIGIR AL LOGIN CON MENSAJE DE ÉXITO
                request.setAttribute("msg", "Registro exitoso. Ahora puedes iniciar sesión.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            } else {
                request.setAttribute("msg", "No se pudo registrar");
                request.getRequestDispatcher("registro.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("msg", "Error: " + e.getMessage());
            request.getRequestDispatcher("registro.jsp").forward(request, response);
        }
    }
}