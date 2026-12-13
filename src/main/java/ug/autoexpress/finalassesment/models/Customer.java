package ug.autoexpress.finalassesment.models;

public class Customer {

    private String firstName;
    private String lastname;
    private String phone;
    private String email;
    private String address;
    private String customerType;

    public Customer(String firstName, String lastname,
                    String phone, String email,
                    String address, String customerType) {

        this.firstName = firstName;
        this.lastname = lastname;
        this.phone = phone;
        this.email = email;
        this.address = address;
        this.customerType = customerType;
    }

    public String getFirstName() {
        return firstName;
    }

    public String getLastname() {
        return lastname;
    }

    public String getPhone() {
        return phone;
    }

    public String getEmail() {
        return email;
    }

    public String getAddress() {
        return address;
    }

    public String getCustomerType() {
        return customerType;
    }
}