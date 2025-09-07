package com.santasofia.servlet;

import com.santasofia.dao.ProductoDAO;
import com.santasofia.model.Producto;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name="ProductoServlet", urlPatterns={"/app/productos"})
public class ProductoServlet extends HttpServlet {
    private final ProductoDAO dao = new ProductoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String categoria = req.getParameter("categoria");
        List<Producto> productos = dao.listar(categoria);
        req.setAttribute("productos", productos);
        req.getRequestDispatcher("/WEB-INF/views/productos.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        boolean ok = false;
        if ("crear".equals(action)) {
            Producto p = new Producto();
            p.setNombre(req.getParameter("nombre"));
            p.setCategoria(req.getParameter("categoria"));
            p.setStock(Integer.parseInt(req.getParameter("stock")));
            p.setPrecio(Double.parseDouble(req.getParameter("precio")));
            ok = dao.crear(p);
            resp.sendRedirect(req.getContextPath()+"/app/productos?msg="+(ok?"Producto+guardado+con+éxito":"No+se+pudo+guardar"));
            return;
        } else if ("actualizar".equals(action)) {
            Producto p = new Producto();
            p.setIdProducto(Integer.parseInt(req.getParameter("id_producto")));
            p.setNombre(req.getParameter("nombre"));
            p.setCategoria(req.getParameter("categoria"));
            p.setStock(Integer.parseInt(req.getParameter("stock")));
            p.setPrecio(Double.parseDouble(req.getParameter("precio")));
            ok = dao.actualizar(p);
            resp.sendRedirect(req.getContextPath()+"/app/productos?msg="+(ok?"Producto+actualizado+con+éxito":"No+se+pudo+actualizar"));
            return;
        } else if ("eliminar".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id_producto"));
            ok = dao.eliminar(id);
            resp.sendRedirect(req.getContextPath()+"/app/productos?msg="+(ok?"Producto+eliminado+con+éxito":"No+se+pudo+eliminar"));
            return;
        }
        resp.sendRedirect(req.getContextPath()+"/app/productos");
    }
}
