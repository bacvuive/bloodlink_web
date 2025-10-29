/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.bloodlink.config;

import org.mindrot.jbcrypt.BCrypt;

public class GenBcrypt {
    public static void main(String[] args) {
        String pwd = "12345678"; // đặt mật khẩu bạn muốn
        String hash = BCrypt.hashpw(pwd, BCrypt.gensalt(12));
        System.out.println(hash);
    }
}