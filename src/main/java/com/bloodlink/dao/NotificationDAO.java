package com.bloodlink.dao;

import com.bloodlink.config.JPAUtil;
import com.bloodlink.model.Notification;
import jakarta.persistence.EntityManager;
import java.util.List;

public class NotificationDAO {

    public Notification findById(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Notification.class, id);
        } finally {
            em.close();
        }
    }

    public List<Notification> findByUser(Long userId, Boolean unreadOnly) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            if (Boolean.TRUE.equals(unreadOnly)) {
                return em.createQuery(
                        "SELECT n FROM Notification n WHERE n.userId = :uid AND n.isRead = false ORDER BY n.createdAt DESC",
                        Notification.class
                ).setParameter("uid", userId).getResultList();
            }
            return em.createQuery(
                    "SELECT n FROM Notification n WHERE n.userId = :uid ORDER BY n.createdAt DESC",
                    Notification.class
            ).setParameter("uid", userId).getResultList();
        } finally {
            em.close();
        }
    }

    public Notification save(Notification n) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            if (n.getId() == null) em.persist(n); else n = em.merge(n);
            em.getTransaction().commit();
            return n;
        } finally {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            em.close();
        }
    }
}


