package com.bloodlink.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import java.io.Serializable;
import java.time.LocalDateTime;

@Entity
@Table(name = "blood_request")
public class BloodRequest implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "request_id")
    private Long requestId;

    @Basic(optional = false)
    @NotNull
    @Column(name = "from_hospital_id")
    private Long fromHospitalId;

    @Column(name = "to_hospital_id")
    private Long toHospitalId; // null = broadcast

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
    @Column(name = "quantity")
    private Integer quantity; // units (bags)

    @Basic(optional = false)
    @NotNull
    @Size(min = 4, max = 16)
    @Column(name = "status")
    private String status; // PENDING, ACCEPTED, REJECTED, COMPLETED

    @Basic(optional = false)
    @NotNull
    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @Column(name = "updated_at")
    private LocalDateTime updatedAt;

    // Relationships
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "from_hospital_id", insertable = false, updatable = false)
    private Hospital fromHospital;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "to_hospital_id", insertable = false, updatable = false)
    private Hospital toHospital;

    public BloodRequest() {}

    @PrePersist
    protected void onCreate() {
        if (status == null) status = "PENDING";
        if (createdAt == null) createdAt = LocalDateTime.now();
    }

    @PreUpdate
    protected void onUpdate() {
        updatedAt = LocalDateTime.now();
    }

    public Long getRequestId() { return requestId; }
    public void setRequestId(Long requestId) { this.requestId = requestId; }

    public Long getFromHospitalId() { return fromHospitalId; }
    public void setFromHospitalId(Long fromHospitalId) { this.fromHospitalId = fromHospitalId; }

    public Long getToHospitalId() { return toHospitalId; }
    public void setToHospitalId(Long toHospitalId) { this.toHospitalId = toHospitalId; }

    public String getBloodGroup() { return bloodGroup; }
    public void setBloodGroup(String bloodGroup) { this.bloodGroup = bloodGroup; }

    public String getComponent() { return component; }
    public void setComponent(String component) { this.component = component; }

    public Integer getQuantity() { return quantity; }
    public void setQuantity(Integer quantity) { this.quantity = quantity; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public LocalDateTime getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(LocalDateTime updatedAt) { this.updatedAt = updatedAt; }

    public Hospital getFromHospital() { return fromHospital; }
    public void setFromHospital(Hospital fromHospital) { this.fromHospital = fromHospital; }

    public Hospital getToHospital() { return toHospital; }
    public void setToHospital(Hospital toHospital) { this.toHospital = toHospital; }
}


