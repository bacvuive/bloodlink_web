package com.bloodlink.service;

import com.bloodlink.dao.BloodBagDAO;
import com.bloodlink.dao.BloodRequestDAO;
import com.bloodlink.model.BloodBag;
import com.bloodlink.model.BloodRequest;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class BloodRequestService {
    private final BloodRequestDAO requestDAO = new BloodRequestDAO();
    private final BloodBagDAO bagDAO = new BloodBagDAO();

    public BloodRequest createRequest(Long fromHospitalId, Long toHospitalId, String bloodGroup, String component, int quantity) {
        BloodRequest req = new BloodRequest();
        req.setFromHospitalId(fromHospitalId);
        req.setToHospitalId(toHospitalId);
        req.setBloodGroup(bloodGroup);
        req.setComponent(component);
        req.setQuantity(quantity);
        req.setStatus("PENDING");
        req.setCreatedAt(LocalDateTime.now());
        return requestDAO.save(req);
    }

    public BloodRequest accept(Long requestId, Long toHospitalId, Long actorUserId, String note) {
        BloodRequest req = requestDAO.findById(requestId);
        if (req == null || !"PENDING".equals(req.getStatus())) return null;
        String old = req.getStatus();
        req.setToHospitalId(toHospitalId);
        req.setStatus("ACCEPTED");
        req.setUpdatedAt(LocalDateTime.now());
        BloodRequest saved = requestDAO.save(req);
        return saved;
    }

    public BloodRequest reject(Long requestId, Long actorUserId, String note) {
        BloodRequest req = requestDAO.findById(requestId);
        if (req == null || !"PENDING".equals(req.getStatus())) return null;
        String old = req.getStatus();
        req.setStatus("REJECTED");
        req.setUpdatedAt(LocalDateTime.now());
        BloodRequest saved = requestDAO.save(req);
        return saved;
    }

    public BloodRequest complete(Long requestId, Long actorUserId, String note) {
        BloodRequest req = requestDAO.findById(requestId);
        if (req == null || !("ACCEPTED".equals(req.getStatus()) || "PENDING".equals(req.getStatus()))) return null;
        String old = req.getStatus();
        req.setStatus("COMPLETED");
        req.setUpdatedAt(LocalDateTime.now());
        BloodRequest saved = requestDAO.save(req);
        return saved;
    }

    public List<BloodBag> reserveBagsForRequest(Long requestId) {
        BloodRequest req = requestDAO.findById(requestId);
        if (req == null || !("PENDING".equals(req.getStatus()) || "ACCEPTED".equals(req.getStatus()))) return List.of();
        Long hospitalId = req.getToHospitalId() != null ? req.getToHospitalId() : req.getFromHospitalId();
        List<BloodBag> candidates = bagDAO.findAvailableCompatible(hospitalId, req.getBloodGroup(), req.getComponent(), req.getQuantity());
        List<BloodBag> reserved = new ArrayList<>();
        for (BloodBag bag : candidates) {
            if (reserved.size() >= req.getQuantity()) break;
            bag.setStatus("RESERVED");
            bag.setUpdatedAt(LocalDateTime.now());
            reserved.add(bagDAO.save(bag));
        }
        return reserved;
    }

    public void releaseReservation(List<Long> bagIds) {
        for (Long id : bagIds) {
            BloodBag bag = bagDAO.findById(id);
            if (bag != null && "RESERVED".equals(bag.getStatus())) {
                bag.setStatus("AVAILABLE");
                bag.setUpdatedAt(LocalDateTime.now());
                bagDAO.save(bag);
            }
        }
    }

    public List<BloodRequest> listPending() {
        return requestDAO.findPending();
    }

    public List<BloodRequest> listBroadcastByRegion(String region) {
        return requestDAO.findPendingBroadcastByRegion(region);
    }

    // Audit removed in minimal schema
}


