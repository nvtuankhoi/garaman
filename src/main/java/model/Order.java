package model;

import java.sql.Timestamp;

public class Order {
    private int id;
    private Timestamp datetime;
    private String status;
    private int tblCustomertblMemberId;
    private int tblSalesStafftblStafftblMemberId;

    public Order() {
    }

    public Order(int id, Timestamp datetime, String status, int tblCustomertblMemberId, int tblSalesStafftblStafftblMemberId) {
        this.id = id;
        this.datetime = datetime;
        this.status = status;
        this.tblCustomertblMemberId = tblCustomertblMemberId;
        this.tblSalesStafftblStafftblMemberId = tblSalesStafftblStafftblMemberId;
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

    public int getTblCustomertblMemberId() {
        return tblCustomertblMemberId;
    }

    public void setTblCustomertblMemberId(int tblCustomertblMemberId) {
        this.tblCustomertblMemberId = tblCustomertblMemberId;
    }

    public int getTblSalesStafftblStafftblMemberId() {
        return tblSalesStafftblStafftblMemberId;
    }

    public void setTblSalesStafftblStafftblMemberId(int tblSalesStafftblStafftblMemberId) {
        this.tblSalesStafftblStafftblMemberId = tblSalesStafftblStafftblMemberId;
    }
}

