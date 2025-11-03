import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class MyController {
    
    @GetMapping("/hello")
    public String sayHello() {
        return "Hello from Spring Boot REST Controller!";
    }
    
    @GetMapping("/status")
    public String getStatus() {
        return "Controller is working properly!";
    }
}