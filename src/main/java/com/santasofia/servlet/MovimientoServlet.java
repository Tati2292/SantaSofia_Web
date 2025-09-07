package com.santasofia.servlet;

import com.santasofia.config.DB;
import com.santasofia.dao.ProductoDAO;
import com.santasofia.model.Producto;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.List;

@WebServlet(name="MovimientoServlet", urlPatterns={"/app/movimientos"})
public class MovimientoServlet extends HttpServlet {
    private final ProductoDAO pdao = new ProductoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Producto> productos = pdao.listar(null);
        req.setAttribute("productos", productos);
        req.getRequestDispatcher("/WEB-INF/views/movimientos.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String tipo = req.getParameter("tipo"); // ENTRADA | SALIDA
        int idProd = Integer.parseInt(req.getParameter("id_producto"));
        int cant = Integer.parseInt(req.getParameter("cantidad"));

        try (Connection cn = DB.getConnection()) {
            cn.setAutoCommit(false);
            // lee stock actual
            int stock = 0;
            try (PreparedStatement ps = cn.prepareStatement("SELECT stock FROM productos WHERE id_producto=? FOR UPDATE")) {
                ps.setInt(1, idProd);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) stock = rs.getInt(1);
                }
            }
            int nuevo = stock + ("ENTRADA".equals(tipo) ? cant : -cant);
            if (nuevo < 0) throw new SQLException("Stock insuficiente");
            try (PreparedStatement ps2 = cn.prepareStatement("UPDATE productos SET stock=? WHERE id_producto=?")) {
                ps2.setInt(1, nuevo);
                ps2.setInt(2, idProd);
                ps2.executeUpdate();
            }
            cn.commit();
            resp.sendRedirect(req.getContextPath()+"/app/movimientos?msg=Movimiento+registrado");
            return;
        } catch (SQLException e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath()+"/app/movimientos?error="+e.getMessage().replace(" ", "+"));
        }
    }
}
