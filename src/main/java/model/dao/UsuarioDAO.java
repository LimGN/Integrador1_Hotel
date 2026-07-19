package model.dao;

import config.Conexion;
import model.dto.UsuarioDTO;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDAO {

    public UsuarioDTO validarLogin(String correo, String password) throws SQLException {
        String sql = "SELECT u.*, r.nombre_rol FROM usuarios u " +
                     "JOIN roles r ON u.id_rol = r.id_rol " +
                     "WHERE u.correo = ? AND u.contrasena = ?";
        
        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, correo);
            ps.setString(2, password);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    UsuarioDTO usuario = new UsuarioDTO();
                    usuario.setIdUsuario(rs.getInt("id_usuario"));
                    usuario.setNombres(rs.getString("nombres"));
                    usuario.setApellidos(rs.getString("apellidos"));
                    usuario.setTelefono(rs.getString("telefono"));
                    usuario.setCorreo(rs.getString("correo"));
                    usuario.setRol(rs.getString("nombre_rol"));
                    usuario.setEstado(rs.getBoolean("estado") ? "Activo" : "Inactivo");
                    usuario.setFechaRegistro(rs.getString("fecha_registro"));
                    return usuario;
                }
            }
        }
        return null;
    }

    public List<UsuarioDTO> listarTodos() throws SQLException {
        List<UsuarioDTO> usuarios = new ArrayList<>();
        String sql = "SELECT u.*, r.nombre_rol FROM usuarios u " +
                     "JOIN roles r ON u.id_rol = r.id_rol ORDER BY u.id_usuario";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                UsuarioDTO usuario = new UsuarioDTO();
                usuario.setIdUsuario(rs.getInt("id_usuario"));
                usuario.setNombres(rs.getString("nombres"));
                usuario.setApellidos(rs.getString("apellidos"));
                usuario.setTelefono(rs.getString("telefono"));
                usuario.setCorreo(rs.getString("correo"));
                usuario.setRol(rs.getString("nombre_rol"));
                usuario.setEstado(rs.getBoolean("estado") ? "Activo" : "Inactivo");
                usuario.setFechaRegistro(rs.getString("fecha_registro"));
                usuarios.add(usuario);
            }
        }
        return usuarios;
    }

    public UsuarioDTO obtenerPorId(int id) throws SQLException {
        String sql = "SELECT u.*, r.nombre_rol FROM usuarios u " +
                     "JOIN roles r ON u.id_rol = r.id_rol " +
                     "WHERE u.id_usuario = ?";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    UsuarioDTO usuario = new UsuarioDTO();
                    usuario.setIdUsuario(rs.getInt("id_usuario"));
                    usuario.setNombres(rs.getString("nombres"));
                    usuario.setApellidos(rs.getString("apellidos"));
                    usuario.setTelefono(rs.getString("telefono"));
                    usuario.setCorreo(rs.getString("correo"));
                    usuario.setRol(rs.getString("nombre_rol"));
                    usuario.setEstado(rs.getBoolean("estado") ? "Activo" : "Inactivo");
                    usuario.setFechaRegistro(rs.getString("fecha_registro"));
                    return usuario;
                }
            }
        }
        return null;
    }

    public boolean registrar(UsuarioDTO usuario) throws SQLException {
        String sql = "INSERT INTO usuarios (nombres, apellidos, telefono, correo, contrasena, id_rol) " +
                     "VALUES (?, ?, ?, ?, ?, 2)";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, usuario.getNombres());
            ps.setString(2, usuario.getApellidos());
            ps.setString(3, usuario.getTelefono());
            ps.setString(4, usuario.getCorreo());
            ps.setString(5, usuario.getCorreo() + "123"); // En producción usar hash
            return ps.executeUpdate() > 0;
        }
    }

    public boolean actualizar(UsuarioDTO usuario) throws SQLException {
        String sql = "UPDATE usuarios SET nombres=?, apellidos=?, telefono=?, correo=? WHERE id_usuario=?";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, usuario.getNombres());
            ps.setString(2, usuario.getApellidos());
            ps.setString(3, usuario.getTelefono());
            ps.setString(4, usuario.getCorreo());
            ps.setInt(5, usuario.getIdUsuario());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean actualizarConPassword(UsuarioDTO usuario, String password) throws SQLException {
        String sql = "UPDATE usuarios SET nombres=?, apellidos=?, telefono=?, correo=?, contrasena=? WHERE id_usuario=?";

        try (Connection con = new Conexion().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, usuario.getNombres());
            ps.setString(2, usuario.getApellidos());
            ps.setString(3, usuario.getTelefono());
            ps.setString(4, usuario.getCorreo());
            ps.setString(5, password);
            ps.setInt(6, usuario.getIdUsuario());
            return ps.executeUpdate() > 0;
        }
    }
}