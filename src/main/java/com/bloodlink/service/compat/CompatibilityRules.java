package com.bloodlink.service.compat;

import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public final class CompatibilityRules {
    private CompatibilityRules() {}

    // Return set of donor blood groups compatible for requested recipient bloodGroup and component
    public static Set<String> compatibleDonorGroups(String recipientGroup, String component) {
        String rg = normalize(recipientGroup);
        String comp = component == null ? "RBC" : component.toUpperCase();
        switch (comp) {
            case "RBC":
                return rbcDonorForRecipient(rg);
            case "PLT":
                return plateletDonorForRecipient(rg);
            case "FFP":
            case "WB":
            default:
                return plasmaDonorForRecipient(rg);
        }
    }

    private static Set<String> rbcDonorForRecipient(String rg) {
        switch (rg) {
            case "O-": return set("O-");
            case "O+": return set("O-","O+");
            case "A-": return set("O-","A-");
            case "A+": return set("O-","O+","A-","A+");
            case "B-": return set("O-","B-");
            case "B+": return set("O-","O+","B-","B+");
            case "AB-": return set("O-","A-","B-","AB-");
            case "AB+": return set("O-","O+","A-","A+","B-","B+","AB-","AB+");
            default: return set();
        }
    }

    private static Set<String> plasmaDonorForRecipient(String rg) {
        // plasma: reverse ABO, Rh factor donor negative preferred but both commonly accepted per policy
        switch (rg) {
            case "O-":
            case "O+": return set("AB-","AB+");
            case "A-":
            case "A+": return set("A-","A+","AB-","AB+");
            case "B-":
            case "B+": return set("B-","B+","AB-","AB+");
            case "AB-":
            case "AB+": return set("AB-","AB+");
            default: return set();
        }
    }

    private static Set<String> plateletDonorForRecipient(String rg) {
        // Simplified: most cross-compatible, prefer same ABO/Rh when possible
        // We'll return same as RBC but allow AB to donate widely
        Set<String> base = rbcDonorForRecipient(rg);
        base.addAll(Arrays.asList("AB-","AB+"));
        return base;
    }

    private static Set<String> set(String... values) {
        return new HashSet<>(List.of(values));
    }

    private static String normalize(String s) {
        return s == null ? "" : s.trim().toUpperCase();
    }
}


