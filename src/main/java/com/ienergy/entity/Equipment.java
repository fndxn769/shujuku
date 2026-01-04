package com.ienergy.entity;
import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "equipment")
public class Equipment {
    @Id
    @Column(name = "equip_id")
    private String equipId;

    @Column(name = "equip_name")
    private String equipName;

    @Column(name = "equip_type")
    private String equipType;

    @Column(name = "model")
    private String model;

    @Column(name = "install_date")
    @Temporal(TemporalType.TIMESTAMP)
    private Date installDate;

    @Column(name = "warranty")
    private Integer warranty;

    @Column(name = "scrap_status")
    private String scrapStatus;

    // --- 【新增】必须加上这个字段才能关联区域 ---
    @Column(name = "zone_id")
    private String zoneId; 

    // Getters and Setters
    public String getEquipId() { return equipId; }
    public void setEquipId(String equipId) { this.equipId = equipId; }
    public String getEquipName() { return equipName; }
    public void setEquipName(String equipName) { this.equipName = equipName; }
    public String getEquipType() { return equipType; }
    public void setEquipType(String equipType) { this.equipType = equipType; }
    public String getModel() { return model; }
    public void setModel(String model) { this.model = model; }
    public Date getInstallDate() { return installDate; }
    public void setInstallDate(Date installDate) { this.installDate = installDate; }
    public Integer getWarranty() { return warranty; }
    public void setWarranty(Integer warranty) { this.warranty = warranty; }
    public String getScrapStatus() { return scrapStatus; }
    public void setScrapStatus(String scrapStatus) { this.scrapStatus = scrapStatus; }
    
    // 【新增】Getter/Setter
    public String getZoneId() { return zoneId; }
    public void setZoneId(String zoneId) { this.zoneId = zoneId; }
}