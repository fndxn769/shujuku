package com.ienergy.entity;
import javax.persistence.*;
import java.math.BigDecimal;

@Entity
@Table(name = "transformer")
public class Transformer {
    @Id
    @Column(name = "trans_id")
    private String transId;
    @Column(name = "room_id")
    private String roomId;
    @Column(name = "capacity")
    private BigDecimal capacity;
    @Column(name = "status")
    private String status;

    public String getTransId() { return transId; }
    public void setTransId(String transId) { this.transId = transId; }
    public String getRoomId() { return roomId; }
    public void setRoomId(String roomId) { this.roomId = roomId; }
    public BigDecimal getCapacity() { return capacity; }
    public void setCapacity(BigDecimal capacity) { this.capacity = capacity; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}