package com.ienergy.entity;
import javax.persistence.*;

@Entity
@Table(name = "manager")
public class Manager {
    @Id
    @Column(name = "mgr_id")
    private String mgrId;
    @Column(name = "mgr_name")
    private String mgrName;
    @Column(name = "mgr_contact")
    private String mgrContact;

    public String getMgrId() { return mgrId; }
    public void setMgrId(String mgrId) { this.mgrId = mgrId; }
    public String getMgrName() { return mgrName; }
    public void setMgrName(String mgrName) { this.mgrName = mgrName; }
    public String getMgrContact() { return mgrContact; }
    public void setMgrContact(String mgrContact) { this.mgrContact = mgrContact; }
}