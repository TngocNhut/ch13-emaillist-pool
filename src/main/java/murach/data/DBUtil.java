package murach.data;

import java.util.Map;

import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

@WebListener
public class DBUtil implements ServletContextListener {

    private static EntityManagerFactory emf;

    // Created on first use, so a database that is down can be retried later
    public static synchronized EntityManagerFactory getEmFactory() {
        if (emf == null) {
            emf = Persistence.createEntityManagerFactory("emailListPU", Map.of(
                    "jakarta.persistence.jdbc.url",
                    env("DB_URL", "jdbc:postgresql://localhost:5432/murach"),
                    "jakarta.persistence.jdbc.user",
                    env("DB_USER", "postgres"),
                    "jakarta.persistence.jdbc.password",
                    env("DB_PASSWORD", "postgres")));
        }
        return emf;
    }

    private static String env(String name, String fallback) {
        String value = System.getenv(name);
        return (value == null || value.isEmpty()) ? fallback : value;
    }

    // Close the connection pool when the application stops
    @Override
    public void contextDestroyed(ServletContextEvent event) {
        synchronized (DBUtil.class) {
            if (emf != null) {
                emf.close();
                emf = null;
            }
        }
    }
}
