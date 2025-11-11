package model;

import java.math.BigDecimal;

public class ServiceDetail {
    private int tblOrderId;
    private int tblServiceId;
    private int quantity;
    private BigDecimal price;

    public ServiceDetail() {
    }

    public ServiceDetail(int tblOrderId, int tblServiceId, int quantity, BigDecimal price) {
        this.tblOrderId = tblOrderId;
        this.tblServiceId = tblServiceId;
        this.quantity = quantity;
        this.price = price;
    }

    public int getTblOrderId() {
        return tblOrderId;
    }

    public void setTblOrderId(int tblOrderId) {
        this.tblOrderId = tblOrderId;
    }

    public int getTblServiceId() {
        return tblServiceId;
    }

    public void setTblServiceId(int tblServiceId) {
        this.tblServiceId = tblServiceId;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }
}

