package model;

import java.sql.Date;

public class SalesStaff extends Staff {
    // Kế thừa id từ Staff (và Member), không cần thuộc tính thêm

    public SalesStaff() {
        super();
    }

    public SalesStaff(int id, String name, String username, String password, Date dob, String address, String email, String phonenumber, String role, String position) {
        super(id, name, username, password, dob, address, email, phonenumber, role, position);
    }
}
