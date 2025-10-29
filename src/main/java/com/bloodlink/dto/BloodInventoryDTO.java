package com.bloodlink.dto;

import java.time.LocalDateTime;

public class BloodInventoryDTO {
    private Long hospitalId;
    private String hospitalName;
    private String bloodType;
    private Integer unitsMl;
    private LocalDateTime updatedAt;
    private String status; // "LOW", "NORMAL", "HIGH"

    public BloodInventoryDTO() {}

    // Getters and Setters
    public Long getHospitalId() { return hospitalId; }
    public void setHospitalId(Long hospitalId) { this.hospitalId = hospitalId; }

    public String getHospitalName() { return hospitalName; }
    public void setHospitalName(String hospitalName) { this.hospitalName = hospitalName; }

    public String getBloodType() { return bloodType; }
    public void setBloodType(String bloodType) { this.bloodType = bloodType; }

    public Integer getUnitsMl() { return unitsMl; }
    public void setUnitsMl(Integer unitsMl) { this.unitsMl = unitsMl; }

    public LocalDateTime getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(LocalDateTime updatedAt) { this.updatedAt = updatedAt; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
