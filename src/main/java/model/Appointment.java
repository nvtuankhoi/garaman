package model;

import java.sql.Timestamp;

public class Appointment {
    private int id;
    private Timestamp datetime;
    private int tblCustomertblMemberId;

    public Appointment() {
    }

    public Appointment(int id, Timestamp datetime, int tblCustomertblMemberId) {
        this.id = id;
        this.datetime = datetime;
        this.tblCustomertblMemberId = tblCustomertblMemberId;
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

    public int getTblCustomertblMemberId() {
        return tblCustomertblMemberId;
    }

    public void setTblCustomertblMemberId(int tblCustomertblMemberId) {
        this.tblCustomertblMemberId = tblCustomertblMemberId;
    }
}

