package model;

public class Customer extends Member {
    // Kế thừa id từ Member, không cần thuộc tính thêm

    public Customer() {
        super();
    }

    public Customer(int id, String name, String username, String password, java.sql.Date dob, String address, String email, String phonenumber, String role) {
        super(id, name, username, password, dob, address, email, phonenumber, role);
    }
}
