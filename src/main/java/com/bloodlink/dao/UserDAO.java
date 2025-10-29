package com.bloodlink.dao;

import com.bloodlink.config.JPAUtil;
import com.bloodlink.model.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;

public class UserDAO {

    public User findById(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(User.class, id);
        } finally {
            em.close();
        }
    }

    public User findByEmail(String emailLower) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "select u from User u where lower(u.email) = :email",
                    User.class
            ).setParameter("email", emailLower)
             .getSingleResult();
        } catch (NoResultException ex) {
            return null;
        } finally {
            em.close();
        }
    }

    public User save(User u) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            if (u.getId() == null) em.persist(u); else u = em.merge(u);
            em.getTransaction().commit();
            return u;
        } finally {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            em.close();
        }
    }
}
