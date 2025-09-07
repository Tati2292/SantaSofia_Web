package com.santasofia.servlet;

import com.santasofia.dao.PedidoDAO;
import com.santasofia.dao.ClienteDAO;
import com.santasofia.dao.ProductoDAO;
import com.santasofia.model.Cliente;
import com.santasofia.model.Producto;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name="PedidoServlet", urlPatterns={"/app/pedidos"})
public class PedidoServlet extends HttpServlet {
    private final PedidoDAO pedidoDAO = new PedidoDAO();
    private final ClienteDAO clienteDAO = new ClienteDAO();
    private final ProductoDAO productoDAO = new ProductoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Cliente> clientes = clienteDAO.listar();
        List<Producto> productos = productoDAO.listar(null);
        req.setAttribute("clientes", clientes);
        req.setAttribute("productos", productos);
        req.getRequestDispatcher("/WEB-INF/views/pedidos.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("crear".equals(action)) {
            int idCliente = Integer.parseInt(req.getParameter("id_cliente"));
            int idProducto = Integer.parseInt(req.getParameter("id_producto"));
            int cantidad = Integer.parseInt(req.getParameter("cantidad"));
            try {
                int idPedido = pedidoDAO.crearPedidoConDetalle(idCliente, idProducto, cantidad);
                resp.sendRedirect(req.getContextPath()+"/app/pedidos?msg=Pedido+%23"+idPedido+"+guardado+con+%C3%A9xito");
                return;
            } catch (SQLException e) {
                e.printStackTrace();
                resp.sendRedirect(req.getContextPath()+"/app/pedidos?error="+e.getMessage().replace(" ", "+"));
                return;
            }
        }
        resp.sendRedirect(req.getContextPath()+"/app/pedidos");
    }
}
