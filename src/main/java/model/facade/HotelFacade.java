package model.facade;

import model.dao.*;
import model.dto.*;
import java.sql.SQLException;
import java.util.List;

public class HotelFacade {

    private UsuarioDAO usuarioDAO = new UsuarioDAO();
    private ReservaDAO reservaDAO = new ReservaDAO();
    private HabitacionDAO habitacionDAO = new HabitacionDAO();

    // ==================== USUARIOS ====================
    public UsuarioDTO validarLogin(String correo, String password) throws SQLException {
        return usuarioDAO.validarLogin(correo, password);
    }

    public List<UsuarioDTO> listarUsuarios() throws SQLException {
        return usuarioDAO.listarTodos();
    }

    public UsuarioDTO obtenerUsuario(int id) throws SQLException {
        return usuarioDAO.obtenerPorId(id);
    }

    public boolean registrarUsuario(UsuarioDTO usuario) throws SQLException {
        return usuarioDAO.registrar(usuario);
    }

    public boolean actualizarUsuario(UsuarioDTO usuario) throws SQLException {
        return usuarioDAO.actualizar(usuario);
    }

    public boolean actualizarUsuarioConPassword(UsuarioDTO usuario, String password) throws SQLException {
        return usuarioDAO.actualizarConPassword(usuario, password);
    }

    // ==================== RESERVAS ====================
    public List<ReservaDTO> listarTodasReservas() throws SQLException {
        return reservaDAO.listarTodasConDetalles();
    }

    public List<ReservaDTO> listarReservasPorUsuario(int idUsuario) throws SQLException {
        return reservaDAO.listarPorUsuario(idUsuario);
    }

    public ReservaDTO obtenerReserva(int id) throws SQLException {
        return reservaDAO.obtenerPorId(id);
    }

    public boolean crearReserva(ReservaDTO reserva) throws SQLException {
        return reservaDAO.crear(reserva);
    }

    public boolean cancelarReserva(int idReserva, int idUsuario) throws SQLException {
        return reservaDAO.cancelar(idReserva, idUsuario);
    }

    public boolean confirmarReserva(int idReserva, String metodoPago) throws SQLException {
        return reservaDAO.actualizarEstadoYMetodoPago(idReserva, "CONFIRMADA", metodoPago);
    }

    public boolean actualizarEstadoReserva(int idReserva, String estado) throws SQLException {
        return reservaDAO.actualizarEstado(idReserva, estado);
    }

    public double obtenerPrecioTotalReserva(int idReserva) throws SQLException {
        return reservaDAO.obtenerPrecioTotal(idReserva);
    }

    public boolean verificarDisponibilidad(int idHabitacion, String fechaIngreso, String fechaSalida) throws SQLException {
        return reservaDAO.verificarDisponibilidad(idHabitacion, fechaIngreso, fechaSalida);
    }

    // ==================== HABITACIONES ====================
    public List<HabitacionDTO> listarHabitaciones() throws SQLException {
        return habitacionDAO.listarTodas();
    }

    public List<HabitacionDTO> buscarHabitacionesDisponibles(String fechaIngreso, String fechaSalida, String tipo) throws SQLException {
        return habitacionDAO.buscarDisponibles(fechaIngreso, fechaSalida, tipo);
    }

    public HabitacionDTO obtenerHabitacion(int id) throws SQLException {
        return habitacionDAO.obtenerPorId(id);
    }

    public boolean guardarHabitacion(HabitacionDTO habitacion) throws SQLException {
        return habitacionDAO.guardar(habitacion);
    }

    public boolean eliminarHabitacion(int id) throws SQLException {
        return habitacionDAO.eliminar(id);
    }

    // ==================== REPORTES ====================
    public int contarHabitaciones() throws SQLException {
        return habitacionDAO.listarTodas().size();
    }

    public int contarReservas() throws SQLException {
        return reservaDAO.listarTodasConDetalles().size();
    }

    public int contarUsuarios() throws SQLException {
        return usuarioDAO.listarTodos().size();
    }

    public double calcularIngresosTotales() throws SQLException {
        List<ReservaDTO> reservas = reservaDAO.listarTodasConDetalles();
        return reservas.stream()
                .filter(r -> "CONFIRMADA".equals(r.getEstado()) || "COMPLETADA".equals(r.getEstado()))
                .mapToDouble(ReservaDTO::getPrecio)
                .sum();
    }
}