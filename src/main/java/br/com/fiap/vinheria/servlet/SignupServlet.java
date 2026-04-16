package br.com.fiap.vinheria.servlet;

import br.com.fiap.vinheria.service.CognitoService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/signup")
public class SignupServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private CognitoService cognitoService;

    @Override
    public void init() throws ServletException {
        this.cognitoService = new CognitoService();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        String nome = request.getParameter("nome");
        String email = request.getParameter("email");
        String senha = request.getParameter("senha");
        String confirmarSenha = request.getParameter("confirmarSenha");

        if (!senha.equals(confirmarSenha)) {
            request.setAttribute("mensagemErro", "As senhas não coincidem. Tente novamente.");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }

        boolean sucesso = cognitoService.signUp(nome, email, senha);

        if (sucesso) {
            request.setAttribute("mensagemSucesso", "Conta criada com sucesso! Faça seu login.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            
        } else {
            request.setAttribute("mensagemErro", "Erro ao criar conta. O e-mail já pode estar em uso ou a senha não atende aos requisitos mínimos.");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        }
    }
}