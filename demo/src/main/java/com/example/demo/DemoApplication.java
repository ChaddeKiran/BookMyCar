package com.example.demo;
import com.example.demo.DB;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.stereotype.Component;

@SpringBootApplication
@Component
public class DemoApplication implements CommandLineRunner {

	// Interface Object
//	@Autowired
	final DB db;

    public DemoApplication(DB db) {
        this.db = db;
    }

    public static void main(String[] args) {
		SpringApplication.run(DemoApplication.class, args);
	}

	@Override
	public void run(String... args) throws Exception {
		//DB db = new DevDB();			// some what coupled but not loosely coupled.
		System.out.println(db.getData());
	}
}
