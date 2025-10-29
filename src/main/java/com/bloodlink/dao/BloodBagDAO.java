package com.bloodlink.dao;

import com.bloodlink.config.JPAUtil;
import com.bloodlink.model.BloodBag;
import com.bloodlink.service.compat.CompatibilityRules;
import jakarta.persistence.EntityManager;
import java.time.LocalDate;
import java.util.List;

public class BloodBagDAO {

    public BloodBag findById(Long bagId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(BloodBag.class, bagId);
        } finally {
            em.close();
        }
    }

    public BloodBag findByCode(String bagCode) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<BloodBag> list = em.createQuery(
                    "SELECT b FROM BloodBag b WHERE b.bagCode = :bagCode",
                    BloodBag.class
            ).setParameter("bagCode", bagCode).setMaxResults(1).getResultList();
            return list.isEmpty() ? null : list.get(0);
        } finally {
            em.close();
        }
    }

    public List<BloodBag> findAvailableByHospital(Long hospitalId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT b FROM BloodBag b WHERE b.hospitalId = :hid AND b.status = 'AVAILABLE' ORDER BY b.expiryDate ASC",
                    BloodBag.class
            ).setParameter("hid", hospitalId).getResultList();
        } finally {
            em.close();
        }
    }

    public List<BloodBag> findAvailableCompatible(Long hospitalId, String bloodGroup, String component, int limit) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT b FROM BloodBag b WHERE b.hospitalId = :hid AND b.status = 'AVAILABLE' AND b.component = :comp AND b.bloodGroup IN :groups ORDER BY b.expiryDate ASC",
                    BloodBag.class
            ).setParameter("hid", hospitalId)
             .setParameter("comp", component)
             .setParameter("groups", CompatibilityRules.compatibleDonorGroups(bloodGroup, component))
             .setMaxResults(limit)
             .getResultList();
        } finally {
            em.close();
        }
    }

    public List<BloodBag> findExpiringSoon(int days) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            LocalDate threshold = LocalDate.now().plusDays(days);
            return em.createQuery(
                    "SELECT b FROM BloodBag b WHERE b.status = 'AVAILABLE' AND b.expiryDate <= :th ORDER BY b.expiryDate ASC",
                    BloodBag.class
            ).setParameter("th", threshold).getResultList();
        } finally {
            em.close();
        }
    }

    public BloodBag save(BloodBag bag) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            if (bag.getBagId() == null) {
                em.persist(bag);
            } else {
                bag = em.merge(bag);
            }
            em.getTransaction().commit();
            return bag;
        } finally {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            em.close();
        }
    }

    public void saveAll(List<BloodBag> bags) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            for (BloodBag bag : bags) {
                if (bag.getBagId() == null) em.persist(bag); else em.merge(bag);
            }
            em.getTransaction().commit();
        } finally {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            em.close();
        }
    }
}


