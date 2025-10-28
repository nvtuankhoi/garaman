package model;

import java.math.BigDecimal;
import java.time.LocalTime;

public class Service {
    private int id;
    private String name;
    private BigDecimal price;
    private String description;
    private LocalTime time;

    public Service() {}

    public Service(int id, String name, BigDecimal price, String description, LocalTime time) {
        this.id = id;
        this.name = name;
        this.price = price;
        this.description = description;
        this.time = time;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public BigDecimal getPrice() { return price; }
    public void setPrice(BigDecimal price) { this.price = price; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public LocalTime getTime() { return time; }
    public void setTime(LocalTime time) { this.time = time; }
}
