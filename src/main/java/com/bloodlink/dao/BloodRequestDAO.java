package com.bloodlink.dao;

import com.bloodlink.config.JPAUtil;
import com.bloodlink.model.BloodRequest;
import jakarta.persistence.EntityManager;
import java.util.List;

public class BloodRequestDAO {

    public BloodRequest findById(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(BloodRequest.class, id);
        } finally {
            em.close();
        }
    }

    public List<BloodRequest> findByFromHospital(Long hospitalId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT r FROM BloodRequest r WHERE r.fromHospitalId = :hid ORDER BY r.createdAt DESC",
                    BloodRequest.class
            ).setParameter("hid", hospitalId).getResultList();
        } finally {
            em.close();
        }
    }

    public List<BloodRequest> findByToHospital(Long hospitalId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT r FROM BloodRequest r WHERE r.toHospitalId = :hid ORDER BY r.createdAt DESC",
                    BloodRequest.class
            ).setParameter("hid", hospitalId).getResultList();
        } finally {
            em.close();
        }
    }

    public List<BloodRequest> findPendingBroadcastByRegion(String region) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT r FROM BloodRequest r JOIN r.fromHospital h " +
                    "WHERE r.toHospitalId IS NULL AND r.status = 'PENDING' AND h.address LIKE :region",
                    BloodRequest.class
            ).setParameter("region", "%" + region + "%").getResultList();
        } finally {
            em.close();
        }
    }

    public List<BloodRequest> findPending() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT r FROM BloodRequest r WHERE r.status = 'PENDING' ORDER BY r.createdAt ASC",
                    BloodRequest.class
            ).getResultList();
        } finally {
            em.close();
        }
    }

    public BloodRequest save(BloodRequest req) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            if (req.getRequestId() == null) {
                em.persist(req);
            } else {
                req = em.merge(req);
            }
            em.getTransaction().commit();
            return req;
        } finally {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            em.close();
        }
    }
}


