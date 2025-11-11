package model;

import java.math.BigDecimal;

public class SparePart {
    private int id;
    private String name;
    private BigDecimal price;
    private String des;

    public SparePart() {
    }

    public SparePart(int id, String name, BigDecimal price, String des) {
        this.id = id;
        this.name = name;
        this.price = price;
        this.des = des;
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
}

