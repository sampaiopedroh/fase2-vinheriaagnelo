<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Vinheria Agnello - Tradição e Excelência</title>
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
                    <li><a href="index.jsp" class="ativo">Início</a></li>
                    <li><a href="vitrine">Catálogo</a></li>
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

    <%-- MENSAGEM DE SUCESSO COGNITO --%>
    <%
        String usuario = (String) session.getAttribute("usuarioLogado");
        if (usuario != null) {
    %>
        <div style="background-color: #e6f4ea; border-left: 5px solid #137333; color: #137333; padding: 15px 25px; margin: 20px 5% 0; border-radius: 4px; display: flex; justify-content: space-between; align-items: center; font-family: var(--fonte-texto); box-shadow: var(--sombra-suave);">
            <span>🎉 <strong>Bem-vindo de volta!</strong> Você está autenticado como <%= usuario %></span>
            <small>AWS Cognito Ativo</small>
        </div>
    <% } %>

    <main>
        <section class="hero-banner">
            <div class="conteudo-banner">
                <h2>A mesma paixão da nossa família, agora na sua casa.</h2>
                <p>Descubra vinhos selecionados com a curadoria exclusiva do Sr. Giulio e de sua filha Bianca.</p>
                <a href="vitrine" class="botao-primario">Explorar Vinhos</a>
            </div>
        </section>

        <section class="sommelier-virtual-destaque">
    <div class="container-sommelier">
        <div class="texto-sommelier" style="text-align: center;"> <!-- Centraliza o texto também, se desejar -->
            <h2>Não sabe qual vinho escolher?</h2>
            <p>Na nossa loja física, nós sempre conversamos com você para entender o seu paladar e a ocasião. Aqui no digital, criamos uma experiência idêntica!</p>
            <p>Responda a 3 perguntas rápidas e deixe o Sr. Giulio indicar o vinho perfeito para o seu momento.</p>
            
            <!-- DIV DE CONTROLE DO BOTÃO -->
            <div style="margin: 30px 0; display: flex; justify-content: center;"> 
                <a href="quiz.html" class="botao-secundario" style="padding: 1rem 2rem;">
                    Fazer o Quiz do Sr. Giulio
                </a>
            </div>
        </div>
        <div class="imagem-sommelier">
            <img src="assets/img/giulio-bianca.png" alt="Sr. Giulio e Bianca" style="margin-top: 20px;">
        </div>
    </div>
</section>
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