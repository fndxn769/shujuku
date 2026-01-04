package com.ienergy.entity;
import javax.persistence.*;
import java.math.BigDecimal;
import java.util.Date;

@Entity
@Table(name = "circuit_data")
public class CircuitData {
    @Id
    @Column(name = "c_data_id")
    private String cDataId;
    @Column(name = "circuit_id")
    private String circuitId;
    @Column(name = "rec_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date recTime;
    @Column(name = "voltage")
    private BigDecimal voltage;
    @Column(name = "current")
    private BigDecimal current;
    @Column(name = "power_active")
    private BigDecimal powerActive;
    @Column(name = "power_reactive")
    private BigDecimal powerReactive;
    @Column(name = "power_factor")
    private BigDecimal powerFactor;
    @Column(name = "energy_fwd")
    private BigDecimal energyFwd;
    @Column(name = "energy_rev")
    private BigDecimal energyRev;
    @Column(name = "switch_status")
    private String switchStatus;
    @Column(name = "temp_cable")
    private BigDecimal tempCable;
    @Column(name = "temp_cap")
    private BigDecimal tempCap;
    @Column(name = "data_status")
    private String dataStatus;

    public String getCDataId() { return cDataId; }
    public void setCDataId(String cDataId) { this.cDataId = cDataId; }
    public String getCircuitId() { return circuitId; }
    public void setCircuitId(String circuitId) { this.circuitId = circuitId; }
    public Date getRecTime() { return recTime; }
    public void setRecTime(Date recTime) { this.recTime = recTime; }
    public BigDecimal getVoltage() { return voltage; }
    public void setVoltage(BigDecimal voltage) { this.voltage = voltage; }
    public BigDecimal getCurrent() { return current; }
    public void setCurrent(BigDecimal current) { this.current = current; }
    public BigDecimal getPowerActive() { return powerActive; }
    public void setPowerActive(BigDecimal powerActive) { this.powerActive = powerActive; }
    public BigDecimal getPowerReactive() { return powerReactive; }
    public void setPowerReactive(BigDecimal powerReactive) { this.powerReactive = powerReactive; }
    public BigDecimal getPowerFactor() { return powerFactor; }
    public void setPowerFactor(BigDecimal powerFactor) { this.powerFactor = powerFactor; }
    public BigDecimal getEnergyFwd() { return energyFwd; }
    public void setEnergyFwd(BigDecimal energyFwd) { this.energyFwd = energyFwd; }
    public BigDecimal getEnergyRev() { return energyRev; }
    public void setEnergyRev(BigDecimal energyRev) { this.energyRev = energyRev; }
    public String getSwitchStatus() { return switchStatus; }
    public void setSwitchStatus(String switchStatus) { this.switchStatus = switchStatus; }
    public BigDecimal getTempCable() { return tempCable; }
    public void setTempCable(BigDecimal tempCable) { this.tempCable = tempCable; }
    public BigDecimal getTempCap() { return tempCap; }
    public void setTempCap(BigDecimal tempCap) { this.tempCap = tempCap; }
    public String getDataStatus() { return dataStatus; }
    public void setDataStatus(String dataStatus) { this.dataStatus = dataStatus; }
}