package com.bloodlink.dao;

import com.bloodlink.config.JPAUtil;
import com.bloodlink.model.Hospital;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import java.util.List;

public class HospitalDAO {

    public List<Hospital> findAll() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT h FROM Hospital h ORDER BY h.name", Hospital.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public Hospital findById(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Hospital.class, id);
        } finally {
            em.close();
        }
    }

    // no code column in minimal schema

    public Hospital save(Hospital hospital) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            if (hospital.getId() == null) {
                em.persist(hospital);
            } else {
                hospital = em.merge(hospital);
            }
            em.getTransaction().commit();
            return hospital;
        } finally {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            em.close();
        }
    }

    public void delete(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Hospital hospital = em.find(Hospital.class, id);
            if (hospital != null) {
                em.remove(hospital);
            }
            em.getTransaction().commit();
        } finally {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            em.close();
        }
    }

    public List<Hospital> findByName(String name) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT h FROM Hospital h WHERE LOWER(h.name) LIKE LOWER(:name) ORDER BY h.name",
                    Hospital.class
            ).setParameter("name", "%" + name + "%")
             .getResultList();
        } finally {
            em.close();
        }
    }
}
