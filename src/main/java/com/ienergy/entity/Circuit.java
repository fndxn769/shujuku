package com.ienergy.entity;
import javax.persistence.*;
import java.math.BigDecimal;

@Entity
@Table(name = "circuit")
public class Circuit {
    @Id
    @Column(name = "circuit_id")
    private String circuitId;
    @Column(name = "room_id")
    private String roomId;
    @Column(name = "rated_vol")
    private BigDecimal ratedVol;
    @Column(name = "rated_cur")
    private BigDecimal ratedCur;

    public String getCircuitId() { return circuitId; }
    public void setCircuitId(String circuitId) { this.circuitId = circuitId; }
    public String getRoomId() { return roomId; }
    public void setRoomId(String roomId) { this.roomId = roomId; }
    public BigDecimal getRatedVol() { return ratedVol; }
    public void setRatedVol(BigDecimal ratedVol) { this.ratedVol = ratedVol; }
    public BigDecimal getRatedCur() { return ratedCur; }
    public void setRatedCur(BigDecimal ratedCur) { this.ratedCur = ratedCur; }
}