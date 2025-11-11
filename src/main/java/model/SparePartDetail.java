package model;

import java.math.BigDecimal;

public class SparePartDetail {
    private int tblOrderId;
    private int tblSparePartId;
    private int quantity;
    private BigDecimal price;

    public SparePartDetail() {
    }

    public SparePartDetail(int tblOrderId, int tblSparePartId, int quantity, BigDecimal price) {
        this.tblOrderId = tblOrderId;
        this.tblSparePartId = tblSparePartId;
        this.quantity = quantity;
        this.price = price;
    }

    public int getTblOrderId() {
        return tblOrderId;
    }

    public void setTblOrderId(int tblOrderId) {
        this.tblOrderId = tblOrderId;
    }

    public int getTblSparePartId() {
        return tblSparePartId;
    }

    public void setTblSparePartId(int tblSparePartId) {
        this.tblSparePartId = tblSparePartId;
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

