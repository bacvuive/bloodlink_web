package com.bloodlink.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import java.io.Serializable;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Entity
@Table(name = "blood_bag")
public class BloodBag implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "bag_id")
    private Long bagId;

    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 50)
    @Column(name = "bag_code", unique = true)
    private String bagCode;

    @Basic(optional = false)
    @NotNull
    @Column(name = "hospital_id")
    private Long hospitalId;

    @Column(name = "record_id")
    private Long recordId;

    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 4)
    @Column(name = "blood_group")
    private String bloodGroup;

    @Basic(optional = false)
    @NotNull
    @Size(min = 2, max = 16)
    @Column(name = "component")
    private String component; // WB, RBC, PLT, FFP

    @Basic(optional = false)
    @NotNull
    @Column(name = "volume_ml")
    private Integer volumeMl;

    @Basic(optional = false)
    @NotNull
    @Column(name = "collection_date")
    private LocalDate collectionDate;

    @Basic(optional = false)
    @NotNull
    @Column(name = "expiry_date")
    private LocalDate expiryDate;

    @Basic(optional = false)
    @NotNull
    @Size(min = 4, max = 16)
    @Column(name = "status")
    private String status; // AVAILABLE, RESERVED, IN_USE, TRANSFERRED, EXPIRED

    @Basic(optional = false)
    @NotNull
    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @Basic(optional = false)
    @NotNull
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;

    // Relationships
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "hospital_id", insertable = false, updatable = false)
    private Hospital hospital;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "record_id", insertable = false, updatable = false)
    private DonationRecord donationRecord;

    public BloodBag() {}

    @PrePersist
    protected void onCreate() {
        if (status == null) status = "AVAILABLE";
        LocalDateTime now = LocalDateTime.now();
        if (createdAt == null) createdAt = now;
        if (updatedAt == null) updatedAt = now;
    }

    @PreUpdate
    protected void onUpdate() {
        updatedAt = LocalDateTime.now();
    }

    public Long getBagId() { return bagId; }
    public void setBagId(Long bagId) { this.bagId = bagId; }

    public String getBagCode() { return bagCode; }
    public void setBagCode(String bagCode) { this.bagCode = bagCode; }

    public Long getHospitalId() { return hospitalId; }
    public void setHospitalId(Long hospitalId) { this.hospitalId = hospitalId; }

    public Long getRecordId() { return recordId; }
    public void setRecordId(Long recordId) { this.recordId = recordId; }

    public String getBloodGroup() { return bloodGroup; }
    public void setBloodGroup(String bloodGroup) { this.bloodGroup = bloodGroup; }

    public String getComponent() { return component; }
    public void setComponent(String component) { this.component = component; }

    public Integer getVolumeMl() { return volumeMl; }
    public void setVolumeMl(Integer volumeMl) { this.volumeMl = volumeMl; }

    public LocalDate getCollectionDate() { return collectionDate; }
    public void setCollectionDate(LocalDate collectionDate) { this.collectionDate = collectionDate; }

    public LocalDate getExpiryDate() { return expiryDate; }
    public void setExpiryDate(LocalDate expiryDate) { this.expiryDate = expiryDate; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public LocalDateTime getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(LocalDateTime updatedAt) { this.updatedAt = updatedAt; }

    public Hospital getHospital() { return hospital; }
    public void setHospital(Hospital hospital) { this.hospital = hospital; }

    public DonationRecord getDonationRecord() { return donationRecord; }
    public void setDonationRecord(DonationRecord donationRecord) { this.donationRecord = donationRecord; }
}


