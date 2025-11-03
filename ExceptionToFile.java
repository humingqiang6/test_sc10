import java.io.FileWriter;
import java.io.IOException;
import java.util.UUID;

public class ExceptionToFile {
    public static void main(String[] args) {
        try {
            // Forçando uma exceção para demonstração
            throw new IllegalArgumentException("Esta é uma exceção de exemplo!");
        } catch (IllegalArgumentException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerando um nome de arquivo aleatório
            String randomFileName = UUID.randomUUID().toString() + ".txt";
            
            try (FileWriter writer = new FileWriter(randomFileName)) {
                writer.write("Exceção capturada: " + e.getClass().getName() + "\n");
                writer.write("Mensagem: " + e.getMessage() + "\n");
                writer.write("StackTrace:\n");
                
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write("  at " + element.toString() + "\n");
                }
                
                System.out.println("Exceção salva no arquivo: " + randomFileName);
            } catch (IOException ioException) {
                System.out.println("Erro ao salvar a exceção no arquivo: " + ioException.getMessage());
            }
        }
    }
}