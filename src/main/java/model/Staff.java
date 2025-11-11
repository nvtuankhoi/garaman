package model;

import java.sql.Date;

public class Staff extends Member {
    protected String position;

    public Staff() {
        super();
    }

    public Staff(int id, String name, String username, String password, Date dob, String address, String email, String phonenumber, String role, String position) {
        super(id, name, username, password, dob, address, email, phonenumber, role);
        this.position = position;
    }

    public String getPosition() {
        return position;
    }

    public void setPosition(String position) {
        this.position = position;
    }
}
