package model.dao;

import config.Conexion;
import model.dto.HabitacionDTO;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class HabitacionDAO {

    public List<HabitacionDTO> listarTodas() throws SQLException {
        List<HabitacionDTO> habitaciones = new ArrayList<>();
        String sql = "SELECT * FROM habitaciones ORDER BY id_habitacion";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                HabitacionDTO dto = new HabitacionDTO();
                dto.setId(rs.getInt("id_habitacion"));
                dto.setNumero(rs.getString("numero"));
                dto.setTipo(rs.getString("tipo"));
                dto.setPrecio(rs.getDouble("precio"));
                dto.setCapacidad(rs.getInt("capacidad"));
                dto.setDescripcion(rs.getString("descripcion"));
                dto.setEstado(rs.getString("estado"));
                habitaciones.add(dto);
            }
        }
        return habitaciones;
    }

    public List<HabitacionDTO> buscarDisponibles(String fechaIngreso, String fechaSalida, String tipo) throws SQLException {
        List<HabitacionDTO> habitaciones = new ArrayList<>();
        String sql = "SELECT * FROM habitaciones h " +
                     "WHERE h.estado = 'Disponible' " +
                     "AND (? = '' OR h.tipo = ?) " +
                     "AND h.id_habitacion NOT IN ( " +
                     "SELECT r.id_habitacion FROM reservas r " +
                     "WHERE r.estado_reserva IN ('PENDIENTE', 'CONFIRMADA') " +
                     "AND (? < r.fecha_salida AND ? > r.fecha_ingreso)" +
                     ")";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, tipo != null ? tipo : "");
            ps.setString(2, tipo != null ? tipo : "");
            ps.setString(3, fechaIngreso);
            ps.setString(4, fechaSalida);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    HabitacionDTO dto = new HabitacionDTO();
                    dto.setId(rs.getInt("id_habitacion"));
                    dto.setNumero(rs.getString("numero"));
                    dto.setTipo(rs.getString("tipo"));
                    dto.setPrecio(rs.getDouble("precio"));
                    dto.setCapacidad(rs.getInt("capacidad"));
                    dto.setDescripcion(rs.getString("descripcion"));
                    dto.setEstado(rs.getString("estado"));
                    habitaciones.add(dto);
                }
            }
        }
        return habitaciones;
    }

    public HabitacionDTO obtenerPorId(int id) throws SQLException {
        String sql = "SELECT * FROM habitaciones WHERE id_habitacion = ?";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    HabitacionDTO dto = new HabitacionDTO();
                    dto.setId(rs.getInt("id_habitacion"));
                    dto.setNumero(rs.getString("numero"));
                    dto.setTipo(rs.getString("tipo"));
                    dto.setPrecio(rs.getDouble("precio"));
                    dto.setCapacidad(rs.getInt("capacidad"));
                    dto.setDescripcion(rs.getString("descripcion"));
                    dto.setEstado(rs.getString("estado"));
                    return dto;
                }
            }
        }
        return null;
    }

    public boolean guardar(HabitacionDTO habitacion) throws SQLException {
        String sql;
        if (habitacion.getId() > 0) {
            sql = "UPDATE habitaciones SET numero=?, tipo=?, precio=?, capacidad=?, descripcion=?, estado=? " +
                  "WHERE id_habitacion=?";
        } else {
            sql = "INSERT INTO habitaciones (numero, tipo, precio, capacidad, descripcion, estado) " +
                  "VALUES (?, ?, ?, ?, ?, ?)";
        }

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, habitacion.getNumero());
            ps.setString(2, habitacion.getTipo());
            ps.setDouble(3, habitacion.getPrecio());
            ps.setInt(4, habitacion.getCapacidad());
            ps.setString(5, habitacion.getDescripcion());
            ps.setString(6, habitacion.getEstado());

            if (habitacion.getId() > 0) {
                ps.setInt(7, habitacion.getId());
            }

            return ps.executeUpdate() > 0;
        }
    }

    public boolean eliminar(int id) throws SQLException {
        // Verificar si tiene reservas asociadas
        String sqlVerificar = "SELECT COUNT(*) FROM reservas WHERE id_habitacion = ?";
        try (Connection con = new Conexion().getConexion();
             PreparedStatement psVerificar = con.prepareStatement(sqlVerificar)) {

            psVerificar.setInt(1, id);
            try (ResultSet rs = psVerificar.executeQuery()) {
                if (rs.next() && rs.getInt(1) > 0) {
                    return false;
                }
            }
        }

        String sql = "DELETE FROM habitaciones WHERE id_habitacion = ?";
        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }
}