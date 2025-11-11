package model;

import java.sql.Timestamp;

public class SparePartReceipt {
    private int id;
    private Timestamp datetime;
    private int tblSupplierId;
    private int tblWarehouseStafftblStafftblMemberId;

    public SparePartReceipt() {
    }

    public SparePartReceipt(int id, Timestamp datetime, int tblSupplierId, int tblWarehouseStafftblStafftblMemberId) {
        this.id = id;
        this.datetime = datetime;
        this.tblSupplierId = tblSupplierId;
        this.tblWarehouseStafftblStafftblMemberId = tblWarehouseStafftblStafftblMemberId;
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

    public int getTblSupplierId() {
        return tblSupplierId;
    }

    public void setTblSupplierId(int tblSupplierId) {
        this.tblSupplierId = tblSupplierId;
    }

    public int getTblWarehouseStafftblStafftblMemberId() {
        return tblWarehouseStafftblStafftblMemberId;
    }

    public void setTblWarehouseStafftblStafftblMemberId(int tblWarehouseStafftblStafftblMemberId) {
        this.tblWarehouseStafftblStafftblMemberId = tblWarehouseStafftblStafftblMemberId;
    }
}

