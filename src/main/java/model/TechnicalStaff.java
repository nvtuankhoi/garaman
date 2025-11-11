package model;

import java.sql.Date;

public class TechnicalStaff {
    private int id;
    private String name;
    private Date dob;
    private String address;
    private String phonenumber;
    private boolean status;

    public TechnicalStaff() {
    }

    public TechnicalStaff(int id, String name, Date dob, String address, String phonenumber, boolean status) {
        this.id = id;
        this.name = name;
        this.dob = dob;
        this.address = address;
        this.phonenumber = phonenumber;
        this.status = status;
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

    public Date getDob() {
        return dob;
    }

    public void setDob(Date dob) {
        this.dob = dob;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getPhonenumber() {
        return phonenumber;
    }

    public void setPhonenumber(String phonenumber) {
        this.phonenumber = phonenumber;
    }

    public boolean isStatus() {
        return status;
    }

    public void setStatus(boolean status) {
        this.status = status;
    }
}

