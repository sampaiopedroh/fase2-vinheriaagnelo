<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.fiap.vinheria.model.Vinho" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catálogo de Vinhos - Vinheria Agnello</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Lora:ital,wght@0,400;0,700;1,400&family=Montserrat:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/reset.css">
    <link rel="stylesheet" href="css/globais.css">
    <link rel="stylesheet" href="css/header-footer.css">
    <link rel="stylesheet" href="css/paginas.css">
</head>
<body>
    <header class="cabecalho-principal">
        <div class="container-cabecalho">
            <a href="index.jsp" class="logo">
                <h1>Vinheria Agnello</h1>
            </a>
            <button class="btn-menu-mobile" id="btn-mobile" aria-label="Abrir Menu">☰</button>
            <nav class="menu-navegacao" id="menu">
                <ul>
                    <li><a href="index.jsp">Início</a></li>
                    <li><a href="vitrine" class="ativo">Catálogo</a></li> <!-- Aponta para o SERVLET -->
                    <li><a href="quiz.html">Sommelier Virtual</a></li>
                    <li><a href="clube.html">Clube Agnello</a></li>
                </ul>
            </nav>
            <div class="icones-usuario" id="icones-user">
                <a href="login.jsp" class="icone-login">Entrar</a>
                <a href="carrinho.html" class="icone-carrinho">Carrinho (0)</a>
            </div>
        </div>
    </header>

    <main class="pagina-vitrine">
        <div class="cabecalho-pagina">
            <h2>Nosso Catálogo</h2>
            <p>Explore a seleção vinda diretamente do nosso DynamoDB.</p>
        </div>

        <div class="container-vitrine">
            <aside class="filtros-sidebar">
                <h3>Filtrar por</h3>
                <form action="vitrine" method="GET" class="formulario-filtros">
                    <div class="grupo-filtro">
                        <h4>Tipo de Vinho</h4>
                        <label><input type="checkbox" name="tipo" value="tinto"> Tinto</label>
                        <label><input type="checkbox" name="tipo" value="branco"> Branco</label>
                    </div>
                    <button type="submit" class="botao-secundario">Aplicar Filtros</button>
                </form>
            </aside>

            <section class="lista-produtos">
                <div class="grid-produtos vitrine-grid">
                    <%
                        // Recupera a lista que o Servlet enviou
                        List<Vinho> listaVinhos = (List<Vinho>) request.getAttribute("vinhos");

                        if (listaVinhos != null && !listaVinhos.isEmpty()) {
                            for (Vinho vinho : listaVinhos) {
                    %>
                                <article class="card-produto">
                                    <img src="<%= vinho.getImagemUrl() %>" alt="<%= vinho.getNome() %>">
                                    <h3><%= vinho.getNome() %></h3>
                                    <p class="origem"><%= vinho.getOrigem() %></p>
                                    <p class="preco">R$ <%= String.format("%.2f", vinho.getPreco()) %></p>
                                    <a href="produto.html?id=<%= vinho.getId() %>" class="botao-comprar">Ver Detalhes</a>
                                </article>
                    <%
                            }
                        } else {
                    %>
                            <div style="grid-column: 1/-1; text-align: center; padding: 3rem; background: #fff; border-radius: 8px;">
                                <p>Nenhum vinho encontrado na AWS.</p>
                                <small>Verifique se você criou os itens no DynamoDB e se as chaves no Tomcat estão corretas.</small>
                            </div>
                    <%
                        }
                    %>
                </div>
            </section>
        </div>
    </main>

    <footer class="rodape-principal">
        <div class="container-rodape">
            <div class="coluna-rodape">
                <h4>Vinheria Agnello</h4>
                <p>A tradição do bom vinho, desde a nossa loja física até a sua taça.</p>
            </div>
            <div class="coluna-rodape">
                <h4>Links Úteis</h4>
                <ul>
                    <li><a href="vitrine">Nossos Vinhos</a></li>
                    <li><a href="quiz.html">Descubra seu Vinho</a></li>
                    <li><a href="#">Política de Entregas</a></li>
                    <li><a href="#">Fale Conosco</a></li>
                </ul>
            </div>
            <div class="coluna-rodape">
                <h4>Atendimento</h4>
                <p>Segunda a Sábado, das 9h às 18h</p>
                <p>WhatsApp: (11) 99999-9999</p>
                <p>Email: contato@vinheriaagnello.com.br</p>
            </div>
        </div>
        <div class="direitos-rodape">
            <p>&copy; 2026 Vinheria Agnello. Todos os direitos reservados. Projeto Cloud com Java e Terraform.</p>
        </div>
    </footer>

    <script>
        const btnMobile = document.getElementById('btn-mobile');
        const menu = document.getElementById('menu');
        btnMobile.addEventListener('click', () => menu.classList.toggle('ativo'));
    </script>
</body>
</html>