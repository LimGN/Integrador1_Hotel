package servlet;

import model.dto.UsuarioDTO;
import model.facade.HotelFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String correo = request.getParameter("correo");
        String password = request.getParameter("password");

        try {
            HotelFacade facade = new HotelFacade();
            UsuarioDTO usuario = facade.validarLogin(correo, password);

            if (usuario != null) {
                HttpSession session = request.getSession();
                session.setAttribute("usuario", usuario.getNombres());
                session.setAttribute("idUsuario", usuario.getIdUsuario());
                session.setAttribute("rol", usuario.getRol().equals("Administrador") ? 1 : 2);

                if (usuario.getRol().equals("Administrador")) {
                    response.sendRedirect("admin.jsp");
                } else {
                    response.sendRedirect("usuario.jsp");
                }
            } else {
                request.setAttribute("error", "Correo o contraseña incorrectos");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}