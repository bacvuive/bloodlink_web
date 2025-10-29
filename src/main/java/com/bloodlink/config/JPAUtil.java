package com.bloodlink.config;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public final class JPAUtil {
    private static final String PU_NAME = "bloodlinkPU";
    private static final EntityManagerFactory emf = build();

    private JPAUtil() {}

    private static EntityManagerFactory build() {
        try {
            return Persistence.createEntityManagerFactory(PU_NAME);
        } catch (Exception ex) {
            throw new IllegalStateException("Cannot init EntityManagerFactory for " + PU_NAME, ex);
        }
    }

    public static EntityManager getEntityManager() {
        return emf.createEntityManager();
    }

    public static void close() {
        if (emf != null && emf.isOpen()) emf.close();
    }
}
