package com.bloodlink.dto;

import java.time.LocalDate;
import java.time.LocalDateTime;

public class DonorProfileDTO {
    private Long userId;
    private String bloodType;   // O+,O-,A+,A-,B+,B-,AB+,AB-
    private LocalDate dob;
    private Character gender;   // M, F
    private Short weightKg;
    private String notes;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    public DonorProfileDTO() {}

    // Getters and Setters
    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }

    public String getBloodType() { return bloodType; }
    public void setBloodType(String bloodType) { this.bloodType = bloodType; }

    public LocalDate getDob() { return dob; }
    public void setDob(LocalDate dob) { this.dob = dob; }

    public Character getGender() { return gender; }
    public void setGender(Character gender) { this.gender = gender; }

    public Short getWeightKg() { return weightKg; }
    public void setWeightKg(Short weightKg) { this.weightKg = weightKg; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public LocalDateTime getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(LocalDateTime updatedAt) { this.updatedAt = updatedAt; }
}
