package model;

import java.sql.Date;

public class Member {
    protected int id;
    protected String name;
    protected String username;
    protected String password;
    protected Date dob;
    protected String address;
    protected String email;
    protected String phonenumber;
    protected String role;

    public Member() {
    }

    public Member(int id, String name, String username, String password, Date dob, String address, String email, String phonenumber, String role) {
        this.id = id;
        this.name = name;
        this.username = username;
        this.password = password;
        this.dob = dob;
        this.address = address;
        this.email = email;
        this.phonenumber = phonenumber;
        this.role = role;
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

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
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

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhonenumber() {
        return phonenumber;
    }

    public void setPhonenumber(String phonenumber) {
        this.phonenumber = phonenumber;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }
}
