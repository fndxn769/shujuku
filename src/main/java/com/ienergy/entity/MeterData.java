package com.ienergy.entity;
import javax.persistence.*;
import java.math.BigDecimal;
import java.util.Date;

@Entity
@Table(name = "meter_data")
public class MeterData {
	@Id
	@Column(name = "m_data_id")
	private String mDataId;
	@Column(name = "meter_id")
	private String meterId;
	@Column(name = "rec_time")
	@Temporal(TemporalType.TIMESTAMP)
	private Date recTime;
	@Column(name = "value")
	private BigDecimal value;
	@Column(name = "unit")
	private String unit;
	@Column(name = "quality")
	private String quality;
	@Column(name = "verify_status")
	private String verifyStatus;
	@Column(name = "status")
	private String status;

	public String getMDataId() { return mDataId; }
	public void setMDataId(String mDataId) { this.mDataId = mDataId; }
	public String getMeterId() { return meterId; }
	public void setMeterId(String meterId) { this.meterId = meterId; }
	public Date getRecTime() { return recTime; }
	public void setRecTime(Date recTime) { this.recTime = recTime; }
	public BigDecimal getValue() { return value; }
	public void setValue(BigDecimal value) { this.value = value; }
	public String getUnit() { return unit; }
	public void setUnit(String unit) { this.unit = unit; }
	public String getQuality() { return quality; }
	public void setQuality(String quality) { this.quality = quality; }
	public String getVerifyStatus() { return verifyStatus; }
	public void setVerifyStatus(String verifyStatus) { this.verifyStatus = verifyStatus; }
	public String getStatus() { return status; }
	public void setStatus(String status) { this.status = status; }
}