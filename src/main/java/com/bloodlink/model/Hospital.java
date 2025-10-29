package com.bloodlink.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import java.io.Serializable;
import java.time.LocalDateTime;
import java.util.List;

@Entity
@Table(name = "hospital")
public class Hospital implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "hospital_id")
    private Long id;

    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 200)
    @Column(name = "name")
    private String name;

    @Column(name = "user_id")
    private Long userId;

    @Size(max = 300)
    @Column(name = "address")
    private String address;

    @Column(name = "contact")
    private String contact;

    @Column(name = "region")
    private String region;

    @Basic(optional = false)
    @NotNull
    @Column(name = "created_at")
    private LocalDateTime createdAt;

    // No relationships in minimal schema

    public Hospital() {}

    public Hospital(String name) { this.name = name; this.createdAt = LocalDateTime.now(); }

    @PrePersist
    protected void onCreate() {
        createdAt = LocalDateTime.now();
    }

    // No updated_at column in current schema; skip @PreUpdate

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public String getContact() { return contact; }
    public void setContact(String contact) { this.contact = contact; }

    public String getRegion() { return region; }
    public void setRegion(String region) { this.region = region; }

    // no relationship accessors

    @Override
    public int hashCode() {
        return id != null ? id.hashCode() : 0;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Hospital other)) return false;
        if (id == null || other.id == null) return false;
        return id.equals(other.id);
    }

    @Override
    public String toString() {
        return "Hospital{id=" + id + ", name=" + name + "}";
    }
}
