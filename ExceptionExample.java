import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionExample {
    public static void main(String[] args) {
        try {
            // Forçando uma exceção para demonstração
            throw new IllegalArgumentException("Esta é uma exceção de exemplo");
        } catch (IllegalArgumentException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerando um nome de arquivo aleatório
            Random random = new Random();
            String fileName = "log_excecao_" + random.nextInt(10000) + ".txt";
            
            try (FileWriter writer = new FileWriter(fileName)) {
                writer.write("Exceção capturada: " + e.getClass().getName() + "\n");
                writer.write("Mensagem: " + e.getMessage() + "\n");
                writer.write("Data: " + new java.util.Date() + "\n");
                
                System.out.println("Exceção salva no arquivo: " + fileName);
            } catch (IOException ioException) {
                System.out.println("Erro ao escrever no arquivo: " + ioException.getMessage());
            }
        }
    }
}