package com.ienergy.entity;
import javax.persistence.*; // 如果你用的是旧版 Spring Boot 2.x，请解开此注释并注释掉上一行

import java.util.Date;

@Entity
@Table(name = "alarm")
public class Alarm {

    @Id
    @Column(name = "alarm_id")
    private String alarmId;

    @Column(name = "equip_id")
    private String equipId;

    @Column(name = "type")
    private String type;

    @Column(name = "level")
    private String level;   // '高', '中', '低'

    @Column(name = "content")
    private String content;

    @Column(name = "occur_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date occurTime;

    @Column(name = "threshold")
    private String threshold;

    @Column(name = "status")
    private String status;  // '未处理', '处理中', '已结案'

    // ================= Getter 和 Setter 方法 =================
    // 必须生成，否则无法读取数据
    
    public String getAlarmId() { return alarmId; }
    public void setAlarmId(String alarmId) { this.alarmId = alarmId; }

    public String getEquipId() { return equipId; }
    public void setEquipId(String equipId) { this.equipId = equipId; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public String getLevel() { return level; }
    public void setLevel(String level) { this.level = level; }

    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }

    public Date getOccurTime() { return occurTime; }
    public void setOccurTime(Date occurTime) { this.occurTime = occurTime; }

    public String getThreshold() { return threshold; }
    public void setThreshold(String threshold) { this.threshold = threshold; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}