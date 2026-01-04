package com.ienergy.entity;

import javax.persistence.*;
import java.math.BigDecimal;
import java.util.Date;

@Entity
@Table(name = "peak_valley")
public class PeakValley {
    @Id
    @Column(name = "pv_stat_id")
    private String pvStatId;
    @Column(name = "zone_id")
    private String zoneId;
    @Column(name = "stat_date")
    @Temporal(TemporalType.DATE)
    private Date statDate;
    @Column(name = "energy_type")
    private String energyType;
    @Column(name = "val_sharp")
    private BigDecimal valSharp;
    @Column(name = "val_peak")
    private BigDecimal valPeak;
    @Column(name = "val_flat")
    private BigDecimal valFlat;
    @Column(name = "val_valley")
    private BigDecimal valValley;
    @Column(name = "price")
    private BigDecimal price;

    public String getPvStatId() { return pvStatId; }
    public void setPvStatId(String pvStatId) { this.pvStatId = pvStatId; }
    public String getZoneId() { return zoneId; }
    public void setZoneId(String zoneId) { this.zoneId = zoneId; }
    public String getEnergyType() { return energyType; }
    public void setEnergyType(String energyType) { this.energyType = energyType; }
    public BigDecimal getValSharp() { return valSharp != null ? valSharp : BigDecimal.ZERO; }
    public BigDecimal getValPeak() { return valPeak != null ? valPeak : BigDecimal.ZERO; }
    public BigDecimal getValFlat() { return valFlat != null ? valFlat : BigDecimal.ZERO; }
    public BigDecimal getValValley() { return valValley != null ? valValley : BigDecimal.ZERO; }
}