package model;

import java.sql.Timestamp;

public class Invoice {
    private int id;
    private Timestamp datetime;
    private String status;
    private int tblSalesStafftblStafftblMemberId;
    private int tblOrderId;

    public Invoice() {
    }

    public Invoice(int id, Timestamp datetime, String status, int tblSalesStafftblStafftblMemberId, int tblOrderId) {
        this.id = id;
        this.datetime = datetime;
        this.status = status;
        this.tblSalesStafftblStafftblMemberId = tblSalesStafftblStafftblMemberId;
        this.tblOrderId = tblOrderId;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Timestamp getDatetime() {
        return datetime;
    }

    public void setDatetime(Timestamp datetime) {
        this.datetime = datetime;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public int getTblSalesStafftblStafftblMemberId() {
        return tblSalesStafftblStafftblMemberId;
    }

    public void setTblSalesStafftblStafftblMemberId(int tblSalesStafftblStafftblMemberId) {
        this.tblSalesStafftblStafftblMemberId = tblSalesStafftblStafftblMemberId;
    }

    public int getTblOrderId() {
        return tblOrderId;
    }

    public void setTblOrderId(int tblOrderId) {
        this.tblOrderId = tblOrderId;
    }
}

