package com.santasofia.servlet;

import com.santasofia.dao.ClienteDAO;
import com.santasofia.model.Cliente;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name="ClienteServlet", urlPatterns={"/app/clientes"})
public class ClienteServlet extends HttpServlet {
    private final ClienteDAO dao = new ClienteDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Cliente> clientes = dao.listar();
        req.setAttribute("clientes", clientes);
        req.getRequestDispatcher("/WEB-INF/views/clientes.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        boolean ok = false;
        if ("crear".equals(action)) {
            Cliente c = new Cliente();
            c.setNombre(req.getParameter("nombre"));
            c.setDireccion(req.getParameter("direccion"));
            c.setTelefono(req.getParameter("telefono"));
            c.setEmail(req.getParameter("email"));
            ok = dao.crear(c);
            resp.sendRedirect(req.getContextPath()+"/app/clientes?msg="+(ok?"Cliente+guardado+con+éxito":"No+se+pudo+guardar"));
            return;
        } else if ("actualizar".equals(action)) {
            Cliente c = new Cliente();
            c.setIdCliente(Integer.parseInt(req.getParameter("id_cliente")));
            c.setNombre(req.getParameter("nombre"));
            c.setDireccion(req.getParameter("direccion"));
            c.setTelefono(req.getParameter("telefono"));
            c.setEmail(req.getParameter("email"));
            ok = dao.actualizar(c);
            resp.sendRedirect(req.getContextPath()+"/app/clientes?msg="+(ok?"Cliente+actualizado+con+éxito":"No+se+pudo+actualizar"));
            return;
        } else if ("eliminar".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id_cliente"));
            ok = dao.eliminar(id);
            resp.sendRedirect(req.getContextPath()+"/app/clientes?msg="+(ok?"Cliente+eliminado+con+éxito":"No+se+pudo+eliminar"));
            return;
        }
        resp.sendRedirect(req.getContextPath()+"/app/clientes");
    }
}
