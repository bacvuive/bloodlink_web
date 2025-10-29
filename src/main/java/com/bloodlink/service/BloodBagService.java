package com.bloodlink.service;

import com.bloodlink.dao.BloodBagDAO;
import com.bloodlink.model.BloodBag;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class BloodBagService {
    private final BloodBagDAO bagDAO = new BloodBagDAO();

    public BloodBag addBag(String bagCode, Long hospitalId, String bloodGroup, String component, int volumeMl, LocalDate collectionDate, LocalDate expiryDate, Long actorUserId) {
        BloodBag bag = new BloodBag();
        bag.setBagCode(bagCode);
        bag.setHospitalId(hospitalId);
        bag.setBloodGroup(bloodGroup);
        bag.setComponent(component);
        bag.setVolumeMl(volumeMl);
        bag.setCollectionDate(collectionDate);
        bag.setExpiryDate(expiryDate);
        bag.setStatus("AVAILABLE");
        bag.setCreatedAt(LocalDateTime.now());
        bag.setUpdatedAt(LocalDateTime.now());
        return bagDAO.save(bag);
    }

    public BloodBag setStatus(Long bagId, String status, Long actorUserId, String note) {
        BloodBag bag = bagDAO.findById(bagId);
        if (bag == null) return null;
        bag.setStatus(status);
        bag.setUpdatedAt(LocalDateTime.now());
        return bagDAO.save(bag);
    }

    public int autoExpireBags(int daysPast) {
        List<BloodBag> expiring = bagDAO.findExpiringSoon(0);
        int count = 0;
        for (BloodBag bag : expiring) {
            if (bag.getExpiryDate().isBefore(LocalDate.now().minusDays(daysPast)) || !bag.getExpiryDate().isAfter(LocalDate.now().minusDays(0))) {
                bag.setStatus("EXPIRED");
                bag.setUpdatedAt(LocalDateTime.now());
                bagDAO.save(bag);
                count++;
            }
        }
        return count;
    }

    public List<BloodBag> splitWholeBlood(Long bagId, int rbcVol, int pltVol, int ffpVol, Long actorUserId) {
        BloodBag wb = bagDAO.findById(bagId);
        if (wb == null || !"WB".equalsIgnoreCase(wb.getComponent()) || !"AVAILABLE".equals(wb.getStatus())) {
            return List.of();
        }
        List<BloodBag> components = new ArrayList<>();
        components.add(createComponentFrom(wb, "RBC", rbcVol));
        components.add(createComponentFrom(wb, "PLT", pltVol));
        components.add(createComponentFrom(wb, "FFP", ffpVol));
        bagDAO.saveAll(components);
        setStatus(wb.getBagId(), "IN_USE", actorUserId, "Split WB into components");
        return components;
    }

    private BloodBag createComponentFrom(BloodBag source, String component, int volume) {
        BloodBag bag = new BloodBag();
        bag.setBagCode(source.getBagCode() + "_" + component);
        bag.setHospitalId(source.getHospitalId());
        bag.setRecordId(source.getRecordId());
        bag.setBloodGroup(source.getBloodGroup());
        bag.setComponent(component);
        bag.setVolumeMl(volume);
        bag.setCollectionDate(source.getCollectionDate());
        bag.setExpiryDate(calcExpiry(source.getCollectionDate(), component));
        bag.setStatus("AVAILABLE");
        bag.setCreatedAt(LocalDateTime.now());
        bag.setUpdatedAt(LocalDateTime.now());
        return bag;
    }

    private LocalDate calcExpiry(LocalDate collectionDate, String component) {
        int life;
        switch (component.toUpperCase()) {
            case "WB":
            case "RBC": life = 42; break;
            case "PLT": life = 5; break;
            case "FFP": life = 365; break;
            default: life = 0;
        }
        return collectionDate.plusDays(life);
    }
}


