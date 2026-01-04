package com.ienergy.entity;
import javax.persistence.*;

@Entity
@Table(name = "grid_point")
public class GridPoint {
    @Id
    @Column(name = "point_id")
    private String pointId;
    @Column(name = "point_name")
    private String pointName;

    public String getPointId() { return pointId; }
    public void setPointId(String pointId) { this.pointId = pointId; }
    public String getPointName() { return pointName; }
    public void setPointName(String pointName) { this.pointName = pointName; }
}