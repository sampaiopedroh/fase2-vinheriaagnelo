<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Vinheria Agnello</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Lora:ital,wght@0,400;0,700;1,400&family=Montserrat:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/reset.css">
    <link rel="stylesheet" href="css/globais.css">
    <link rel="stylesheet" href="css/header-footer.css">
    <link rel="stylesheet" href="css/formularios.css"> 
</head>
<body>
    <header class="cabecalho-principal">
        <div class="container-cabecalho">
            <a href="index.jsp" class="logo">
                <h1>Vinheria Agnello</h1>
            </a>
            
            <button class="btn-menu-mobile" id="btn-mobile" aria-label="Abrir Menu">
                ☰
            </button>

            <nav class="menu-navegacao" id="menu">
                <ul>
                    <li><a href="index.jsp">Início</a></li>
                    <li><a href="vitrine">Catálogo</a></li>
                    <li><a href="quiz.html">Sommelier Virtual</a></li>
                    <li><a href="clube.html">Clube Agnello</a></li>
                </ul>
            </nav>
            <div class="icones-usuario" id="icones-user">
                <a href="login.jsp" class="icone-login" style="color: var(--cor-primaria);">Entrar</a>
                <a href="carrinho.html" class="icone-carrinho">Carrinho (0)</a>
            </div>
        </div>
    </header>

    <main class="pagina-formulario">
        <div class="container-form">
            <div class="form-header">
                <h2>Bem-vindo de volta!</h2>
                <p>Faça login para acessar sua conta e continuar suas compras.</p>
            </div>

            <%-- BLOCO JSP: Exibe mensagem de SUCESSO vinda do cadastro (Verde) --%>
            <% 
                String sucesso = (String) request.getAttribute("mensagemSucesso");
                if (sucesso != null && !sucesso.isEmpty()) { 
            %>
                <div style="background-color: #e6f4ea; color: #137333; padding: 12px; border-radius: 4px; margin-bottom: 20px; text-align: center; font-weight: 600; border: 1px solid rgba(19, 115, 51, 0.2);">
                    <%= sucesso %>
                </div>
            <% } %>

            <%-- BLOCO JSP: Exibe mensagem de ERRO caso o login falhe (Vermelho) --%>
            <% 
                String erro = (String) request.getAttribute("mensagemErro");
                if (erro != null && !erro.isEmpty()) { 
            %>
                <div style="background-color: #fdf0f2; color: var(--cor-primaria); padding: 12px; border-radius: 4px; margin-bottom: 20px; text-align: center; font-weight: 600; border: 1px solid rgba(107, 29, 47, 0.2);">
                    <%= erro %>
                </div>
            <% } %>

            <form action="login" method="POST" class="form-login">
                <div class="form-group">
                    <label for="email">E-mail</label>
                    <input type="email" id="email" name="email" placeholder="seuemail@exemplo.com" required>
                </div>

                <div class="form-group">
                    <label for="senha">Senha</label>
                    <input type="password" id="senha" name="senha" placeholder="********" required>
                    <a href="#" class="link-esqueci-senha">Esqueceu sua senha?</a>
                </div>

                <button type="submit" class="botao-primario grande">Entrar</button>

                <div class="form-footer">
                    <p>Ainda não tem uma conta?</p>
                    <a href="signup.jsp" class="link-alternativo">Cadastre-se aqui</a>
                </div>
            </form>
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
            <p>&copy; 2026 Vinheria Agnello. Todos os direitos reservados. Projeto Acadêmico.</p>
        </div>
    </footer>

    <script>
        const btnMobile = document.getElementById('btn-mobile');
        const menu = document.getElementById('menu');
        const icones = document.getElementById('icones-user');

        btnMobile.addEventListener('click', () => {
            menu.classList.toggle('ativo');
            icones.classList.toggle('ativo');
        });
    </script>
</body>
</html>