package servlet;

import config.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/PagarReservaServlet")
public class PagarReservaServlet extends HttpServlet {

    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // FORZAR CODIFICACIÓN UTF-8
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("idUsuario") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idReserva = request.getParameter("idReserva");
        String metodoPago = request.getParameter("metodoPago");

        // LIMPIAR ID - solo números
        if (idReserva != null) {
            idReserva = idReserva.trim().replaceAll("[^0-9]", "");
        }

        if (idReserva == null || idReserva.isEmpty()) {
            response.sendRedirect("mis_reservas.jsp?error=Reserva no valida");
            return;
        }

        try {
            con = cn.getConexion();
            
            String sql = "UPDATE reservas SET estado_reserva = 'CONFIRMADA', " +
                        "metodo_pago = ? WHERE id_reserva = ?";
            
            ps = con.prepareStatement(sql);
            ps.setString(1, metodoPago);
            ps.setInt(2, Integer.parseInt(idReserva));
            
            int resultado = ps.executeUpdate();
            
            if (resultado > 0) {
                // USAR SOLO TEXTO SIN ACENTOS NI CARACTERES ESPECIALES
                response.sendRedirect("comprobante_pago.jsp?idReserva=" + idReserva + "&msg=Pago realizado con exito");
            } else {
                response.sendRedirect("pago.jsp?idReserva=" + idReserva + "&error=No se pudo procesar el pago");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("pago.jsp?idReserva=" + idReserva + "&error=Error al procesar el pago");
        }
    }
}