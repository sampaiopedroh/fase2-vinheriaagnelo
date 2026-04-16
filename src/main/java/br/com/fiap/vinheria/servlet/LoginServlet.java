package br.com.fiap.vinheria.servlet;

import br.com.fiap.vinheria.service.CognitoService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private CognitoService cognitoService;

    @Override
    public void init() throws ServletException {
        this.cognitoService = new CognitoService();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        String token = cognitoService.signIn(email, senha);

        if (token != null) {
            HttpSession session = request.getSession();
            
            session.setAttribute("usuarioLogado", email);
            session.setAttribute("accessToken", token);

            response.sendRedirect("index.jsp");
            
        } else {
            request.setAttribute("mensagemErro", "E-mail ou senha incorretos. Tente novamente.");
            
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}