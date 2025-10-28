package model;

import java.sql.Timestamp;

public class Order {
    private int id;
    private Timestamp datetime;
    private String status;
    private int customerId;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public Timestamp getDatetime() { return datetime; }
    public void setDatetime(Timestamp datetime) { this.datetime = datetime; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public int getCustomerId() { return customerId; }
    public void setCustomerId(int customerId) { this.customerId = customerId; }
}
