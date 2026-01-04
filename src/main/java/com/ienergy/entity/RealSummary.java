package com.ienergy.entity;
import javax.persistence.*;
import java.math.BigDecimal;
import java.util.Date;

@Entity
@Table(name = "real_summary")
public class RealSummary {
    @Id
    @Column(name = "sum_id")
    private String sumId;
    @Column(name = "conf_id")
    private String confId;
    @Column(name = "zone_id")
    private String zoneId;
    @Column(name = "stat_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date statTime;
    @Column(name = "total_elec")
    private BigDecimal totalElec;
    @Column(name = "total_water")
    private BigDecimal totalWater;
    @Column(name = "total_gas")
    private BigDecimal totalGas;
    @Column(name = "total_steam")
    private BigDecimal totalSteam;
    @Column(name = "pv_gen")
    private BigDecimal pvGen;
    @Column(name = "pv_self")
    private BigDecimal pvSelf;
    @Column(name = "alarm_high")
    private Integer alarmHigh;
    @Column(name = "alarm_mid")
    private Integer alarmMid;
    @Column(name = "alarm_low")
    private Integer alarmLow;

    public String getSumId() { return sumId; }
    public void setSumId(String sumId) { this.sumId = sumId; }
    public String getConfId() { return confId; }
    public void setConfId(String confId) { this.confId = confId; }
    public String getZoneId() { return zoneId; }
    public void setZoneId(String zoneId) { this.zoneId = zoneId; }
    public Date getStatTime() { return statTime; }
    public void setStatTime(Date statTime) { this.statTime = statTime; }
    public BigDecimal getTotalElec() { return totalElec; }
    public void setTotalElec(BigDecimal totalElec) { this.totalElec = totalElec; }
    public BigDecimal getTotalWater() { return totalWater; }
    public void setTotalWater(BigDecimal totalWater) { this.totalWater = totalWater; }
    public BigDecimal getTotalGas() { return totalGas; }
    public void setTotalGas(BigDecimal totalGas) { this.totalGas = totalGas; }
    public BigDecimal getTotalSteam() { return totalSteam; }
    public void setTotalSteam(BigDecimal totalSteam) { this.totalSteam = totalSteam; }
    public BigDecimal getPvGen() { return pvGen; }
    public void setPvGen(BigDecimal pvGen) { this.pvGen = pvGen; }
    public BigDecimal getPvSelf() { return pvSelf; }
    public void setPvSelf(BigDecimal pvSelf) { this.pvSelf = pvSelf; }
    public Integer getAlarmHigh() { return alarmHigh; }
    public void setAlarmHigh(Integer alarmHigh) { this.alarmHigh = alarmHigh; }
    public Integer getAlarmMid() { return alarmMid; }
    public void setAlarmMid(Integer alarmMid) { this.alarmMid = alarmMid; }
    public Integer getAlarmLow() { return alarmLow; }
    public void setAlarmLow(Integer alarmLow) { this.alarmLow = alarmLow; }
}