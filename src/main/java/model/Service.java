package model;

import java.math.BigDecimal;
import java.sql.Time;

public class Service {
    private int id;
    private String name;
    private BigDecimal price;
    private String des;
    private Time time;

    public Service() {
    }

    public Service(int id, String name, BigDecimal price, String des, Time time) {
        this.id = id;
        this.name = name;
        this.price = price;
        this.des = des;
        this.time = time;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public String getDes() {
        return des;
    }

    public void setDes(String des) {
        this.des = des;
    }

    public Time getTime() {
        return time;
    }

    public void setTime(Time time) {
        this.time = time;
    }
}

