package pe.edu.utp.dwi.libbuho.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import pe.edu.utp.dwi.libbuho.dao.UsuarioDAO;
import pe.edu.utp.dwi.libbuho.model.Usuario;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/account/create")
public class RegisterServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/jsp/registro.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String nombre = request.getParameter("nombre");
        String apellido = request.getParameter("apellido");
        String fechaNacimiento = request.getParameter("fechaNacimiento");
        String sexo = request.getParameter("sexo");
        String telefono = request.getParameter("telefono");
        String correo = request.getParameter("correo");
        String password = request.getParameter("password");
        String confirmarPassword = request.getParameter("confirmarPassword");
        
        if (nombre == null || nombre.trim().isEmpty() ||
            apellido == null || apellido.trim().isEmpty() ||
            fechaNacimiento == null || fechaNacimiento.trim().isEmpty() ||
            sexo == null || sexo.trim().isEmpty() ||
            telefono == null || telefono.trim().isEmpty() ||
            correo == null || correo.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            confirmarPassword == null || confirmarPassword.trim().isEmpty()) {
            
            request.setAttribute("error", "Todos los campos son obligatorios");
            request.getRequestDispatcher("/jsp/registro.jsp").forward(request, response);
            return;
        }
        
        if (!password.equals(confirmarPassword)) {
            request.setAttribute("error", "Las contraseñas no coinciden");
            request.getRequestDispatcher("/jsp/registro.jsp").forward(request, response);
            return;
        }
        
        UsuarioDAO usuarioDAO = new UsuarioDAO();
        if (usuarioDAO.correoExiste(correo)) {
            request.setAttribute("error", "El correo ya está registrado");
            request.getRequestDispatcher("/jsp/registro.jsp").forward(request, response);
            return;
        }
        
        try {
            LocalDate fecha = LocalDate.parse(fechaNacimiento);
            Usuario usuario = new Usuario(nombre, apellido, fecha, sexo, telefono, correo, password);
            
            if (usuarioDAO.registrarUsuario(usuario)) {
                request.setAttribute("success", "¡Usuario registrado exitosamente! Puedes iniciar sesión.");
                request.getRequestDispatcher("/jsp/registro.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Error al registrar el usuario. Intenta nuevamente.");
                request.getRequestDispatcher("/jsp/registro.jsp").forward(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error en el procesamiento: " + e.getMessage());
            request.getRequestDispatcher("/jsp/registro.jsp").forward(request, response);
        }
    }
}
