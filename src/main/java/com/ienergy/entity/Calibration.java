package com.ienergy.entity;
import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "calibration")
public class Calibration {
    @Id
    @Column(name = "calib_id")
    private String calibId;
    @Column(name = "equip_id")
    private String equipId;
    @Column(name = "calib_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date calibTime;
    @Column(name = "person")
    private String person;
    @Column(name = "result")
    private String result;

    public String getCalibId() { return calibId; }
    public void setCalibId(String calibId) { this.calibId = calibId; }
    public String getEquipId() { return equipId; }
    public void setEquipId(String equipId) { this.equipId = equipId; }
    public Date getCalibTime() { return calibTime; }
    public void setCalibTime(Date calibTime) { this.calibTime = calibTime; }
    public String getPerson() { return person; }
    public void setPerson(String person) { this.person = person; }
    public String getResult() { return result; }
    public void setResult(String result) { this.result = result; }
}