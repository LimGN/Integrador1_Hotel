package servlet;

import config.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/CancelarReservaServlet")
public class CancelarReservaServlet extends HttpServlet {

    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("idUsuario") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idReserva = request.getParameter("id");

        try {
            con = cn.getConexion();
            
            String sql = "UPDATE reservas SET estado_reserva = 'CANCELADA' " +
                        "WHERE id_reserva = ? AND id_usuario = ?";
            
            ps = con.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(idReserva));
            ps.setInt(2, (int) session.getAttribute("idUsuario"));
            
            ps.executeUpdate();
            
            response.sendRedirect("mis_reservas.jsp?msg=Reserva cancelada exitosamente");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("mis_reservas.jsp?error=" + e.getMessage());
        }
    }
}