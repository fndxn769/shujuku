package com.ienergy.entity;

// 这是一个用来在页面展示的混合对象 (View Object)
public class MeterVo {
    private String equipId;
    private String equipName;   // 来自 Equipment 表
    private String model;       // 来自 Equipment 表
    private String zoneName;    // 来自 FactoryZone 表
    private String energyType;  // 来自 EnergyMeter 表
    private String status;      // 来自 EnergyMeter 表

    // 构造函数
    public MeterVo(String equipId, String equipName, String model, String zoneName, String energyType, String status) {
        this.equipId = equipId;
        this.equipName = equipName;
        this.model = model;
        this.zoneName = zoneName;
        this.energyType = energyType;
        this.status = status;
    }

    // Getters
    public String getEquipId() { return equipId; }
    public String getEquipName() { return equipName; }
    public String getModel() { return model; }
    public String getZoneName() { return zoneName; }
    public String getEnergyType() { return energyType; }
    public String getStatus() { return status; }
}