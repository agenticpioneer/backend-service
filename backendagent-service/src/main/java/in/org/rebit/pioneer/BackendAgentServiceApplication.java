package in.org.rebit.pioneer;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableScheduling;

@EnableScheduling
@SpringBootApplication
public class BackendAgentServiceApplication {
    public static void main(String[] args) {
        SpringApplication.run(BackendAgentServiceApplication.class, args);
    }
}
