package com.santasofia.servlet;

import com.santasofia.dao.UsuarioDAO;
import com.santasofia.model.Usuario;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet(name="AuthServlet", urlPatterns={"/auth/login"})
public class AuthServlet extends HttpServlet {
    private final UsuarioDAO dao = new UsuarioDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String correo = req.getParameter("correo");
        String password = req.getParameter("password");
        Usuario u = dao.validar(correo, password);
        if (u != null) {
            HttpSession ses = req.getSession(true);
            ses.setAttribute("userCorreo", u.getCorreo());
            // usamos userNombre para el navbar; si no hay nombre, usamos el correo
            ses.setAttribute("userNombre", u.getCorreo());
            resp.sendRedirect(req.getContextPath()+"/app/productos");
        } else {
            resp.sendRedirect(req.getContextPath()+"/login.jsp?error=Datos+incorrectos");
        }
    }
}
