package model.dao;

import config.Conexion;
import model.dto.ReservaDTO;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReservaDAO {

    public List<ReservaDTO> listarTodasConDetalles() throws SQLException {
        List<ReservaDTO> reservas = new ArrayList<>();
        String sql = "SELECT r.*, u.nombres, u.apellidos, h.numero, h.tipo " +
                     "FROM reservas r " +
                     "JOIN usuarios u ON r.id_usuario = u.id_usuario " +
                     "JOIN habitaciones h ON r.id_habitacion = h.id_habitacion " +
                     "ORDER BY r.fecha_reserva DESC";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                ReservaDTO dto = new ReservaDTO();
                dto.setId(rs.getInt("id_reserva"));
                dto.setCliente(rs.getString("nombres") + " " + rs.getString("apellidos"));
                dto.setHabitacion(rs.getString("numero") + " - " + rs.getString("tipo"));
                dto.setFechaIngreso(rs.getString("fecha_ingreso"));
                dto.setFechaSalida(rs.getString("fecha_salida"));
                dto.setPrecio(rs.getDouble("precio_total"));
                dto.setEstado(rs.getString("estado_reserva"));
                dto.setMetodoPago(rs.getString("metodo_pago"));
                dto.setFechaReserva(rs.getString("fecha_reserva"));
                reservas.add(dto);
            }
        }
        return reservas;
    }

    public List<ReservaDTO> listarPorUsuario(int idUsuario) throws SQLException {
        List<ReservaDTO> reservas = new ArrayList<>();
        String sql = "SELECT r.*, h.numero, h.tipo " +
                     "FROM reservas r " +
                     "JOIN habitaciones h ON r.id_habitacion = h.id_habitacion " +
                     "WHERE r.id_usuario = ? " +
                     "ORDER BY r.fecha_reserva DESC";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idUsuario);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ReservaDTO dto = new ReservaDTO();
                    dto.setId(rs.getInt("id_reserva"));
                    dto.setHabitacion(rs.getString("numero") + " - " + rs.getString("tipo"));
                    dto.setFechaIngreso(rs.getString("fecha_ingreso"));
                    dto.setFechaSalida(rs.getString("fecha_salida"));
                    dto.setPrecio(rs.getDouble("precio_total"));
                    dto.setEstado(rs.getString("estado_reserva"));
                    dto.setMetodoPago(rs.getString("metodo_pago"));
                    dto.setFechaReserva(rs.getString("fecha_reserva"));
                    reservas.add(dto);
                }
            }
        }
        return reservas;
    }

    public ReservaDTO obtenerPorId(int id) throws SQLException {
        String sql = "SELECT r.*, u.nombres, u.apellidos, u.telefono, u.correo, h.numero, h.tipo, h.precio " +
                     "FROM reservas r " +
                     "JOIN usuarios u ON r.id_usuario = u.id_usuario " +
                     "JOIN habitaciones h ON r.id_habitacion = h.id_habitacion " +
                     "WHERE r.id_reserva = ?";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    ReservaDTO dto = new ReservaDTO();
                    dto.setId(rs.getInt("id_reserva"));
                    dto.setCliente(rs.getString("nombres") + " " + rs.getString("apellidos"));
                    dto.setHabitacion(rs.getString("numero") + " - " + rs.getString("tipo"));
                    dto.setFechaIngreso(rs.getString("fecha_ingreso"));
                    dto.setFechaSalida(rs.getString("fecha_salida"));
                    dto.setPrecio(rs.getDouble("precio_total"));
                    dto.setEstado(rs.getString("estado_reserva"));
                    dto.setMetodoPago(rs.getString("metodo_pago"));
                    dto.setFechaReserva(rs.getString("fecha_reserva"));
                    return dto;
                }
            }
        }
        return null;
    }

    public boolean crear(ReservaDTO reserva) throws SQLException {
        String sql = "INSERT INTO reservas (id_usuario, id_habitacion, fecha_ingreso, " +
                     "fecha_salida, precio_total, estado_reserva, metodo_pago) " +
                     "VALUES (?, ?, ?, ?, ?, 'PENDIENTE', ?)";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, reserva.getId());
            ps.setInt(2, Integer.parseInt(reserva.getHabitacion()));
            ps.setString(3, reserva.getFechaIngreso());
            ps.setString(4, reserva.getFechaSalida());
            ps.setDouble(5, reserva.getPrecio());
            ps.setString(6, reserva.getMetodoPago());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean actualizarEstado(int idReserva, String estado) throws SQLException {
        String sql = "UPDATE reservas SET estado_reserva = ? WHERE id_reserva = ?";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, estado);
            ps.setInt(2, idReserva);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean actualizarEstadoYMetodoPago(int idReserva, String estado, String metodoPago) throws SQLException {
        String sql = "UPDATE reservas SET estado_reserva = ?, metodo_pago = ? WHERE id_reserva = ?";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, estado);
            ps.setString(2, metodoPago);
            ps.setInt(3, idReserva);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean cancelar(int idReserva, int idUsuario) throws SQLException {
        String sql = "UPDATE reservas SET estado_reserva = 'CANCELADA' " +
                     "WHERE id_reserva = ? AND id_usuario = ?";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idReserva);
            ps.setInt(2, idUsuario);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean verificarDisponibilidad(int idHabitacion, String fechaIngreso, String fechaSalida) throws SQLException {
        String sql = "SELECT COUNT(*) FROM reservas " +
                     "WHERE id_habitacion = ? " +
                     "AND estado_reserva IN ('PENDIENTE', 'CONFIRMADA') " +
                     "AND ((? BETWEEN fecha_ingreso AND fecha_salida) " +
                     "OR (? BETWEEN fecha_ingreso AND fecha_salida) " +
                     "OR (fecha_ingreso BETWEEN ? AND ?))";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idHabitacion);
            ps.setString(2, fechaIngreso);
            ps.setString(3, fechaSalida);
            ps.setString(4, fechaIngreso);
            ps.setString(5, fechaSalida);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) == 0;
                }
            }
        }
        return false;
    }

    public double obtenerPrecioTotal(int idReserva) throws SQLException {
        String sql = "SELECT precio_total FROM reservas WHERE id_reserva = ?";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idReserva);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble("precio_total");
                }
            }
        }
        return 0;
    }
}