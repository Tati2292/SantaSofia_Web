package com.santasofia.dao;

import com.santasofia.config.DB;
import com.santasofia.model.Usuario;
import java.sql.*;

public class UsuarioDAO {
    public Usuario validar(String correo, String contrasena) {
        String sql = "SELECT id_usuario, correo, contrasena FROM usuarios WHERE correo=? AND contrasena=?";
        try (Connection cn = DB.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, correo.trim().toLowerCase());
            ps.setString(2, contrasena.trim());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Usuario u = new Usuario();
                    u.setId(rs.getInt("id_usuario"));
                    u.setCorreo(rs.getString("correo"));
                    u.setPasswordHash(rs.getString("contrasena"));
                    return u;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
