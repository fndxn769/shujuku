package com.ienergy.entity;
import javax.persistence.*;

@Entity
@Table(name = "maint_staff")
public class MaintStaff {
    @Id
    @Column(name = "staff_id")
    private String staffId;
    @Column(name = "staff_name")
    private String staffName;
    @Column(name = "staff_contact")
    private String staffContact;

    public String getStaffId() { return staffId; }
    public void setStaffId(String staffId) { this.staffId = staffId; }
    public String getStaffName() { return staffName; }
    public void setStaffName(String staffName) { this.staffName = staffName; }
    public String getStaffContact() { return staffContact; }
    public void setStaffContact(String staffContact) { this.staffContact = staffContact; }
}