package model;

import java.sql.Date;

public class WarehouseStaff extends Staff {
    // Kế thừa id từ Staff (và Member), không cần thuộc tính thêm

    public WarehouseStaff() {
        super();
    }

    public WarehouseStaff(int id, String name, String username, String password, Date dob, String address, String email, String phonenumber, String role, String position) {
        super(id, name, username, password, dob, address, email, phonenumber, role, position);
    }
}
