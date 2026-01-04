package com.ienergy.entity;
import javax.persistence.*;

@Entity
@Table(name = "display_conf")
public class DisplayConf {
    @Id
    @Column(name = "conf_id")
    private String confId;
    @Column(name = "admin_id")
    private String adminId;
    @Column(name = "permission")
    private String permission;
    @Column(name = "refresh_rate")
    private Integer refreshRate;
    @Column(name = "module")
    private String module;
    @Column(name = "fields")
    private String fields;
    @Column(name = "sort_rule")
    private String sortRule;

    public String getConfId() { return confId; }
    public void setConfId(String confId) { this.confId = confId; }
    public String getAdminId() { return adminId; }
    public void setAdminId(String adminId) { this.adminId = adminId; }
    public String getPermission() { return permission; }
    public void setPermission(String permission) { this.permission = permission; }
    public Integer getRefreshRate() { return refreshRate; }
    public void setRefreshRate(Integer refreshRate) { this.refreshRate = refreshRate; }
    public String getModule() { return module; }
    public void setModule(String module) { this.module = module; }
    public String getFields() { return fields; }
    public void setFields(String fields) { this.fields = fields; }
    public String getSortRule() { return sortRule; }
    public void setSortRule(String sortRule) { this.sortRule = sortRule; }
}