package br.com.fiap.vinheria.service;

import software.amazon.awssdk.regions.Region;
import software.amazon.awssdk.services.cognitoidentityprovider.CognitoIdentityProviderClient;
import software.amazon.awssdk.services.cognitoidentityprovider.model.*;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class CognitoService {

    private final CognitoIdentityProviderClient cognitoClient;
    
    private static final String CLIENT_ID = "519smii42lv05crrfr1fkcqqc9";

    public CognitoService() {
        this.cognitoClient = CognitoIdentityProviderClient.builder()
                .region(Region.US_EAST_1)
                .build();
    }

    public boolean signUp(String nome, String email, String senha) {
        try {
            List<AttributeType> userAttributes = new ArrayList<>();
            userAttributes.add(AttributeType.builder()
                    .name("name")
                    .value(nome)
                    .build());

            SignUpRequest signUpRequest = SignUpRequest.builder()
                    .clientId(CLIENT_ID)
                    .username(email) 
                    .password(senha) 
                    .userAttributes(userAttributes)
                    .build();

            SignUpResponse response = cognitoClient.signUp(signUpRequest);
            System.out.println("Usuário cadastrado com sucesso! ID: " + response.userSub());
            return true;

        } catch (CognitoIdentityProviderException e) {
            System.err.println("Erro ao cadastrar usuário no Cognito: " + e.awsErrorDetails().errorMessage());
            return false;
        }
    }

    public String signIn(String email, String senha) {
        try {
            Map<String, String> authParameters = new HashMap<>();
            authParameters.put("USERNAME", email);
            authParameters.put("PASSWORD", senha);

            InitiateAuthRequest authRequest = InitiateAuthRequest.builder()
                    .clientId(CLIENT_ID)
                    .authFlow(AuthFlowType.USER_PASSWORD_AUTH) 
                    .authParameters(authParameters)
                    .build();

            InitiateAuthResponse response = cognitoClient.initiateAuth(authRequest);

            AuthenticationResultType authResult = response.authenticationResult();
            
            System.out.println("Login realizado com sucesso para: " + email);
            
            return authResult.accessToken();

        } catch (NotAuthorizedException e) {
            System.err.println("Login falhou: E-mail ou senha incorretos.");
            return null;
        } catch (UserNotFoundException e) {
            System.err.println("Login falhou: Usuário não existe.");
            return null;
        } catch (CognitoIdentityProviderException e) {
            System.err.println("Erro na autenticação: " + e.awsErrorDetails().errorMessage());
            return null;
        }
    }
}