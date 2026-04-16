package br.com.fiap.vinheria.servlet;

import br.com.fiap.vinheria.dao.VinhoDAO;
import br.com.fiap.vinheria.model.Vinho;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/vitrine")
public class VitrineServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private VinhoDAO vinhoDAO;

    @Override
    public void init() throws ServletException {
        this.vinhoDAO = new VinhoDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            List<Vinho> listaDeVinhos = vinhoDAO.listarTodos();

            request.setAttribute("vinhos", listaDeVinhos);

        } catch (Exception e) {
            System.err.println("Erro ao carregar catálogo: " + e.getMessage());
        }

        request.getRequestDispatcher("vitrine.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}