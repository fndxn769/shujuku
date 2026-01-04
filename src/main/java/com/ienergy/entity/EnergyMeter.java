package com.ienergy.entity;
import javax.persistence.*;

@Entity
@Table(name = "energy_meter")
public class EnergyMeter {
    @Id
    @Column(name = "meter_id")
    private String meterId;
    @Column(name = "zone_id")
    private String zoneId;
    @Column(name = "energy_type")
    private String energyType;
    @Column(name = "pipe_size")
    private String pipeSize;
    @Column(name = "protocol")
    private String protocol;
    @Column(name = "factory")
    private String factory;
    @Column(name = "calib_cycle")
    private Integer calibCycle;

    public String getMeterId() { return meterId; }
    public void setMeterId(String meterId) { this.meterId = meterId; }
    public String getZoneId() { return zoneId; }
    public void setZoneId(String zoneId) { this.zoneId = zoneId; }
    public String getEnergyType() { return energyType; }
    public void setEnergyType(String energyType) { this.energyType = energyType; }
    public String getPipeSize() { return pipeSize; }
    public void setPipeSize(String pipeSize) { this.pipeSize = pipeSize; }
    public String getProtocol() { return protocol; }
    public void setProtocol(String protocol) { this.protocol = protocol; }
    public String getFactory() { return factory; }
    public void setFactory(String factory) { this.factory = factory; }
    public Integer getCalibCycle() { return calibCycle; }
    public void setCalibCycle(Integer calibCycle) { this.calibCycle = calibCycle; }
}