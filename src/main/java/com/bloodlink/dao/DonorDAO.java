package com.bloodlink.dao;

import com.bloodlink.config.JPAUtil;
import com.bloodlink.model.Donor;
import jakarta.persistence.EntityManager;
import java.util.List;

public class DonorDAO {

    public Donor findById(Long donorId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Donor.class, donorId);
        } finally {
            em.close();
        }
    }

    public Donor findByUserId(Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<Donor> list = em.createQuery(
                    "SELECT d FROM Donor d WHERE d.userId = :uid",
                    Donor.class
            ).setParameter("uid", userId).setMaxResults(1).getResultList();
            return list.isEmpty() ? null : list.get(0);
        } finally {
            em.close();
        }
    }

    public List<Donor> findByBloodGroup(String bloodGroup) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT d FROM Donor d WHERE d.bloodGroup = :bg ORDER BY d.createdAt DESC",
                    Donor.class
            ).setParameter("bg", bloodGroup).getResultList();
        } finally {
            em.close();
        }
    }

    public Donor save(Donor donor) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            if (donor.getDonorId() == null) {
                em.persist(donor);
            } else {
                donor = em.merge(donor);
            }
            em.getTransaction().commit();
            return donor;
        } finally {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            em.close();
        }
    }

    public void delete(Long donorId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Donor d = em.find(Donor.class, donorId);
            if (d != null) em.remove(d);
            em.getTransaction().commit();
        } finally {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            em.close();
        }
    }
}


