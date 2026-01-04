package com.ienergy.entity;
import javax.persistence.*;
import java.math.BigDecimal;
import java.util.Date;

@Entity
@Table(name = "pv_data")
public class PvData {
    @Id
    @Column(name = "p_data_id")
    private String pDataId;
    @Column(name = "pv_id")
    private String pvId;
    @Column(name = "rec_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date recTime;
    @Column(name = "gen_daily")
    private BigDecimal genDaily;
    @Column(name = "grid_power")
    private BigDecimal gridPower;
    @Column(name = "self_power")
    private BigDecimal selfPower;
    @Column(name = "efficiency")
    private BigDecimal efficiency;
    @Column(name = "voltage")
    private BigDecimal voltage;
    @Column(name = "current")
    private BigDecimal current;

    public String getPDataId() { return pDataId; }
    public void setPDataId(String pDataId) { this.pDataId = pDataId; }
    public String getPvId() { return pvId; }
    public void setPvId(String pvId) { this.pvId = pvId; }
    public Date getRecTime() { return recTime; }
    public void setRecTime(Date recTime) { this.recTime = recTime; }
    public BigDecimal getGenDaily() { return genDaily; }
    public void setGenDaily(BigDecimal genDaily) { this.genDaily = genDaily; }
    public BigDecimal getGridPower() { return gridPower; }
    public void setGridPower(BigDecimal gridPower) { this.gridPower = gridPower; }
    public BigDecimal getSelfPower() { return selfPower; }
    public void setSelfPower(BigDecimal selfPower) { this.selfPower = selfPower; }
    public BigDecimal getEfficiency() { return efficiency; }
    public void setEfficiency(BigDecimal efficiency) { this.efficiency = efficiency; }
    public BigDecimal getVoltage() { return voltage; }
    public void setVoltage(BigDecimal voltage) { this.voltage = voltage; }
    public BigDecimal getCurrent() { return current; }
    public void setCurrent(BigDecimal current) { this.current = current; }
}