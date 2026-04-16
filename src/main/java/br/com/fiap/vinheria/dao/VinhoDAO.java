package br.com.fiap.vinheria.dao;

import br.com.fiap.vinheria.model.Vinho;
import software.amazon.awssdk.regions.Region;
import software.amazon.awssdk.services.dynamodb.DynamoDbClient;
import software.amazon.awssdk.services.dynamodb.model.AttributeValue;
import software.amazon.awssdk.services.dynamodb.model.DynamoDbException;
import software.amazon.awssdk.services.dynamodb.model.ScanRequest;
import software.amazon.awssdk.services.dynamodb.model.ScanResponse;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class VinhoDAO {

    private final DynamoDbClient dynamoDbClient;
    private static final String TABLE_NAME = "Vinhos"; 

    public VinhoDAO() {
        this.dynamoDbClient = DynamoDbClient.builder()
                .region(Region.US_EAST_1) 
                .build();
    }

    public List<Vinho> listarTodos() {
        List<Vinho> listaVinhos = new ArrayList<>();

        try {
            ScanRequest scanRequest = ScanRequest.builder()
                    .tableName(TABLE_NAME)
                    .build();

            ScanResponse result = dynamoDbClient.scan(scanRequest);

            for (Map<String, AttributeValue> item : result.items()) {
                Vinho vinho = new Vinho();
                
                if (item.containsKey("id")) {
                    vinho.setId(item.get("id").s());
                }
                if (item.containsKey("nome")) {
                    vinho.setNome(item.get("nome").s());
                }
                if (item.containsKey("origem")) {
                    vinho.setOrigem(item.get("origem").s());
                }
                if (item.containsKey("preco")) {
                    vinho.setPreco(Double.parseDouble(item.get("preco").n()));
                }
                if (item.containsKey("imagemUrl")) {
                    vinho.setImagemUrl(item.get("imagemUrl").s());
                }
                if (item.containsKey("tipo")) {
                    vinho.setTipo(item.get("tipo").s());
                }
                if (item.containsKey("descricao")) {
                    vinho.setDescricao(item.get("descricao").s());
                }

                listaVinhos.add(vinho);
            }

        } catch (DynamoDbException e) {
            System.err.println("Erro ao acessar o DynamoDB: " + e.getMessage());
            e.printStackTrace();
        }

        return listaVinhos;
    }
}