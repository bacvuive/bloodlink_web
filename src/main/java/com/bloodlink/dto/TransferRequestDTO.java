package com.bloodlink.dto;

import java.time.LocalDateTime;
import java.util.List;

public class TransferRequestDTO {
    private Long id;
    private Long fromHospitalId;
    private String fromHospitalName;
    private Long toHospitalId;
    private String toHospitalName;
    private String bloodType;
    private Integer volumeMl;
    private String status;
    private Long requestedBy;
    private String requestedByName;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    private String note;
    private List<TransferEventDTO> events;

    public TransferRequestDTO() {}

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Long getFromHospitalId() { return fromHospitalId; }
    public void setFromHospitalId(Long fromHospitalId) { this.fromHospitalId = fromHospitalId; }

    public String getFromHospitalName() { return fromHospitalName; }
    public void setFromHospitalName(String fromHospitalName) { this.fromHospitalName = fromHospitalName; }

    public Long getToHospitalId() { return toHospitalId; }
    public void setToHospitalId(Long toHospitalId) { this.toHospitalId = toHospitalId; }

    public String getToHospitalName() { return toHospitalName; }
    public void setToHospitalName(String toHospitalName) { this.toHospitalName = toHospitalName; }

    public String getBloodType() { return bloodType; }
    public void setBloodType(String bloodType) { this.bloodType = bloodType; }

    public Integer getVolumeMl() { return volumeMl; }
    public void setVolumeMl(Integer volumeMl) { this.volumeMl = volumeMl; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Long getRequestedBy() { return requestedBy; }
    public void setRequestedBy(Long requestedBy) { this.requestedBy = requestedBy; }

    public String getRequestedByName() { return requestedByName; }
    public void setRequestedByName(String requestedByName) { this.requestedByName = requestedByName; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public LocalDateTime getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(LocalDateTime updatedAt) { this.updatedAt = updatedAt; }

    public String getNote() { return note; }
    public void setNote(String note) { this.note = note; }

    public List<TransferEventDTO> getEvents() { return events; }
    public void setEvents(List<TransferEventDTO> events) { this.events = events; }
}
