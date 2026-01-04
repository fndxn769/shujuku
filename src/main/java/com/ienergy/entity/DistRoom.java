package com.ienergy.entity;
import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "dist_room")
public class DistRoom {
    @Id
    @Column(name = "room_id")
    private String roomId;
    @Column(name = "mgr_id")
    private String mgrId;
    @Column(name = "room_name")
    private String roomName;
    @Column(name = "location")
    private String location;
    @Column(name = "voltage_lvl")
    private String voltageLvl;
    @Column(name = "run_date")
    @Temporal(TemporalType.TIMESTAMP)
    private Date runDate;

    public String getRoomId() { return roomId; }
    public void setRoomId(String roomId) { this.roomId = roomId; }
    public String getMgrId() { return mgrId; }
    public void setMgrId(String mgrId) { this.mgrId = mgrId; }
    public String getRoomName() { return roomName; }
    public void setRoomName(String roomName) { this.roomName = roomName; }
    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }
    public String getVoltageLvl() { return voltageLvl; }
    public void setVoltageLvl(String voltageLvl) { this.voltageLvl = voltageLvl; }
    public Date getRunDate() { return runDate; }
    public void setRunDate(Date runDate) { this.runDate = runDate; }
}