package model;

import java.math.BigDecimal;

public class SparePartReceiptDetail {
    private int tblSparePartReceiptId;
    private int tblSparePartId;
    private int quantity;
    private BigDecimal unitPrice;

    public SparePartReceiptDetail() {
    }

    public SparePartReceiptDetail(int tblSparePartReceiptId, int tblSparePartId, int quantity, BigDecimal unitPrice) {
        this.tblSparePartReceiptId = tblSparePartReceiptId;
        this.tblSparePartId = tblSparePartId;
        this.quantity = quantity;
        this.unitPrice = unitPrice;
    }

    public int getTblSparePartReceiptId() {
        return tblSparePartReceiptId;
    }

    public void setTblSparePartReceiptId(int tblSparePartReceiptId) {
        this.tblSparePartReceiptId = tblSparePartReceiptId;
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

    public BigDecimal getUnitPrice() {
        return unitPrice;
    }

    public void setUnitPrice(BigDecimal unitPrice) {
        this.unitPrice = unitPrice;
    }
}

