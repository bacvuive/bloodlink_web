package com.bloodlink.dto;

import java.time.LocalDateTime;

public class TransferEventDTO {
    private Long id;
    private Long requestId;
    private String action;
    private Long byUserId;
    private String byUserName;
    private LocalDateTime atTime;
    private String notes;

    public TransferEventDTO() {}

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Long getRequestId() { return requestId; }
    public void setRequestId(Long requestId) { this.requestId = requestId; }

    public String getAction() { return action; }
    public void setAction(String action) { this.action = action; }

    public Long getByUserId() { return byUserId; }
    public void setByUserId(Long byUserId) { this.byUserId = byUserId; }

    public String getByUserName() { return byUserName; }
    public void setByUserName(String byUserName) { this.byUserName = byUserName; }

    public LocalDateTime getAtTime() { return atTime; }
    public void setAtTime(LocalDateTime atTime) { this.atTime = atTime; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }
}
