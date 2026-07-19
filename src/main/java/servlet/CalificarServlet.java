package servlet;

import config.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/CalificarServlet")
public class CalificarServlet extends HttpServlet {

    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("idUsuario") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idReserva = request.getParameter("idReserva");
        request.setAttribute("idReserva", idReserva);
        request.getRequestDispatcher("calificar.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("idUsuario") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int idUsuario = (int) session.getAttribute("idUsuario");
        String idReserva = request.getParameter("idReserva");
        int puntuacion = Integer.parseInt(request.getParameter("puntuacion"));
        String comentario = request.getParameter("comentario");

        try {
            con = cn.getConexion();

            // OBTENER ID DE HABITACIÓN DE LA RESERVA
            String sqlHabitacion = "SELECT id_habitacion FROM reservas WHERE id_reserva = ?";
            ps = con.prepareStatement(sqlHabitacion);
            ps.setInt(1, Integer.parseInt(idReserva));
            rs = ps.executeQuery();
            int idHabitacion = 0;
            if (rs.next()) {
                idHabitacion = rs.getInt("id_habitacion");
            }
            rs.close();
            ps.close();

            // GUARDAR CALIFICACIÓN
            String sql = "INSERT INTO calificaciones (id_reserva, id_usuario, id_habitacion, puntuacion, comentario) " +
                        "VALUES (?, ?, ?, ?, ?)";
            ps = con.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(idReserva));
            ps.setInt(2, idUsuario);
            ps.setInt(3, idHabitacion);
            ps.setInt(4, puntuacion);
            ps.setString(5, comentario);

            ps.executeUpdate();
            response.sendRedirect("mis_reservas.jsp?msg=Calificacion guardada exitosamente");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("mis_reservas.jsp?error=" + e.getMessage());
        }
    }
}