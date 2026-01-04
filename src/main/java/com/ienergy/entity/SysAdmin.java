package com.ienergy.entity;
import javax.persistence.*;

@Entity
@Table(name = "sys_admin")
public class SysAdmin {
    @Id
    @Column(name = "admin_id")
    private String adminId;
    @Column(name = "admin_name")
    private String adminName;
    @Column(name = "admin_contact")
    private String adminContact;

    public String getAdminId() { return adminId; }
    public void setAdminId(String adminId) { this.adminId = adminId; }
    public String getAdminName() { return adminName; }
    public void setAdminName(String adminName) { this.adminName = adminName; }
    public String getAdminContact() { return adminContact; }
    public void setAdminContact(String adminContact) { this.adminContact = adminContact; }
}