package model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Invoice {
    private int id;
    private Timestamp datetime;
    private String status;
    private int orderId;
    private BigDecimal totalAmount;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public Timestamp getDatetime() { return datetime; }
    public void setDatetime(Timestamp datetime) { this.datetime = datetime; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public int getOrderId() { return orderId; }
    public void setOrderId(int orderId) { this.orderId = orderId; }
    public BigDecimal getTotalAmount() { return totalAmount; }
    public void setTotalAmount(BigDecimal totalAmount) { this.totalAmount = totalAmount; }
}
