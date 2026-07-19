package servlet;

import model.facade.HotelFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/CancelarReservaAdminServlet")
public class CancelarReservaAdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("rol") == null ||
            (int) session.getAttribute("rol") != 1) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect("ListarReservasServlet?error=ID de reserva no proporcionado");
            return;
        }

        try {
            int idReserva = Integer.parseInt(idParam);
            HotelFacade facade = new HotelFacade();
            boolean resultado = facade.actualizarEstadoReserva(idReserva, "CANCELADA");
            
            if (resultado) {
                response.sendRedirect("ListarReservasServlet?msg=Reserva cancelada exitosamente");
            } else {
                response.sendRedirect("ListarReservasServlet?error=No se pudo cancelar la reserva");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("ListarReservasServlet?error=ID de reserva inválido");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ListarReservasServlet?error=" + e.getMessage());
        }
    }
}