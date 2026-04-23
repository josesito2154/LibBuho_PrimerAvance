package pe.edu.utp.dwi.libbuho.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import pe.edu.utp.dwi.libbuho.dao.UsuarioDAO;
import pe.edu.utp.dwi.libbuho.model.Usuario;
import java.io.IOException;

@WebServlet("/account/login")
public class LoginServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String correo = request.getParameter("correo");
        String password = request.getParameter("password");
        
        if (correo == null || correo.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Correo y contraseña son obligatorios");
            request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
            return;
        }
        
        UsuarioDAO usuarioDAO = new UsuarioDAO();
        Usuario usuario = usuarioDAO.validarLogin(correo, password);
        
        if (usuario != null) {
            request.setAttribute("success", "¡Bienvenido " + usuario.getNombre() + "!");
            request.setAttribute("usuario", usuario);
            request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Correo o contraseña incorrectos");
            request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
        }
    }
}
