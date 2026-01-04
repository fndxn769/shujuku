package com.ienergy.entity;
import javax.persistence.*;
import java.math.BigDecimal;
import java.util.Date;

@Entity
@Table(name = "history_trend")
public class HistoryTrend {
    @Id
    @Column(name = "trend_id")
    private String trendId;
    @Column(name = "conf_id")
    private String confId;
    @Column(name = "zone_id")
    private String zoneId;
    @Column(name = "stat_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date statTime;
    @Column(name = "period")
    private String period;
    @Column(name = "energy_type")
    private String energyType;
    @Column(name = "val_energy")
    private BigDecimal valEnergy;
    @Column(name = "val_gen")
    private BigDecimal valGen;
    @Column(name = "avg_industry")
    private BigDecimal avgIndustry;

    public String getTrendId() { return trendId; }
    public void setTrendId(String trendId) { this.trendId = trendId; }
    public String getConfId() { return confId; }
    public void setConfId(String confId) { this.confId = confId; }
    public String getZoneId() { return zoneId; }
    public void setZoneId(String zoneId) { this.zoneId = zoneId; }
    public Date getStatTime() { return statTime; }
    public void setStatTime(Date statTime) { this.statTime = statTime; }
    public String getPeriod() { return period; }
    public void setPeriod(String period) { this.period = period; }
    public String getEnergyType() { return energyType; }
    public void setEnergyType(String energyType) { this.energyType = energyType; }
    public BigDecimal getValEnergy() { return valEnergy; }
    public void setValEnergy(BigDecimal valEnergy) { this.valEnergy = valEnergy; }
    public BigDecimal getValGen() { return valGen; }
    public void setValGen(BigDecimal valGen) { this.valGen = valGen; }
    public BigDecimal getAvgIndustry() { return avgIndustry; }
    public void setAvgIndustry(BigDecimal avgIndustry) { this.avgIndustry = avgIndustry; }
}