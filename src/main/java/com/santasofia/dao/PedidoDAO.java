package com.santasofia.dao;

import com.santasofia.config.DB;
import java.sql.*;

public class PedidoDAO {

    public int crearPedidoConDetalle(int idCliente, int idProducto, int cantidad) throws SQLException {
        String sqlPed = "INSERT INTO pedidos(id_cliente) VALUES (?)";
        String sqlDet = "INSERT INTO pedido_detalle(id_pedido, id_producto, cantidad, precio_unitario, subtotal) VALUES (?,?,?,?,?)";
        try (Connection cn = DB.getConnection()) {
            try {
                cn.setAutoCommit(false);
                int idPedido;
                try (PreparedStatement ps = cn.prepareStatement(sqlPed, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setInt(1, idCliente);
                    ps.executeUpdate();
                    try (ResultSet rs = ps.getGeneratedKeys()) {
                        if (!rs.next()) throw new SQLException("No se generó id_pedido");
                        idPedido = rs.getInt(1);
                    }
                }
                try (PreparedStatement ps2 = cn.prepareStatement(sqlDet)) {
                    ps2.setInt(1, idPedido);
                    ps2.setInt(2, idProducto);
                    ps2.setInt(3, cantidad);
                    ps2.setDouble(4, 0.0); // trigger fija precio
                    ps2.setDouble(5, 0.0); // trigger fija subtotal
                    ps2.executeUpdate();
                }
                cn.commit();
                return idPedido;
            } catch (SQLException ex) {
                cn.rollback();
                throw ex;
            } finally {
                cn.setAutoCommit(true);
            }
        }
    }
}
