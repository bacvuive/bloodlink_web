package com.bloodlink.service;

import com.bloodlink.dao.UserDAO;
import com.bloodlink.dto.LoginDTO;
import com.bloodlink.dto.RegisterDTO;
import com.bloodlink.model.User;
import org.mindrot.jbcrypt.BCrypt;

import java.util.Set;
import java.util.regex.Pattern;

public class AuthService {

    private static final Pattern EMAIL_RE = Pattern.compile("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$");
    private static final Pattern PHONE_RE = Pattern.compile("^[0-9+\\-()\\s]{8,20}$");
    private static final Set<String> BLOODS = Set.of("O+","O-","A+","A-","B+","B-","AB+","AB-");

    private static final int MAX_ATTEMPTS = 5;
    private static final int LOCK_MINUTES = 15;

    private final UserDAO userDao = new UserDAO();

    public User login(LoginDTO dto) {
        if (dto == null || isBlank(dto.email) || isBlank(dto.password)) {
            throw new RuntimeException("Vui lòng nhập email và mật khẩu.");
        }
        final String email = normEmail(dto.email);

        User u = userDao.findByEmail(email);
        if (u == null) throw new RuntimeException("Sai email hoặc mật khẩu.");

        if (u.getStatus() != null && !"active".equalsIgnoreCase(u.getStatus())) {
            throw new RuntimeException("Tài khoản đang ở trạng thái không hoạt động.");
        }

        if (!BCrypt.checkpw(dto.password, u.getPasswordHash())) {
            throw new RuntimeException("Sai email hoặc mật khẩu.");
        }
        return u;
    }

    public User register(RegisterDTO dto) {
        if (dto == null) throw new RuntimeException("Thiếu dữ liệu.");
        final String email = normEmail(dto.email);
        if (!EMAIL_RE.matcher(email).matches()) throw new RuntimeException("Email không hợp lệ.");
        if (isBlank(dto.password) || dto.password.length() < 6) throw new RuntimeException("Mật khẩu tối thiểu 6 ký tự.");

        if (userDao.findByEmail(email) != null) throw new RuntimeException("Email đã tồn tại.");

        User u = new User();
        u.setEmail(email);
        u.setPasswordHash(BCrypt.hashpw(dto.password, BCrypt.gensalt(12)));
        u.setUsername(dto.email.split("@")[0].toLowerCase());
        u.setRole("donor");
        u.setStatus("active");

        return userDao.save(u);
    }

    public User findUserById(Long id) {
        return userDao.findById(id);
    }

    public User findUserByEmail(String email) {
        if (isBlank(email)) return null;
        return userDao.findByEmail(normEmail(email));
    }

    public boolean isEmailExists(String email) {
        if (isBlank(email)) return false;
        return userDao.findByEmail(normEmail(email)) != null;
    }

    public boolean changePassword(Long userId, String oldPassword, String newPassword) {
        if (isBlank(oldPassword) || isBlank(newPassword) || newPassword.length() < 6) {
            throw new RuntimeException("Mật khẩu mới phải có ít nhất 6 ký tự.");
        }

        User user = userDao.findById(userId);
        if (user == null) {
            throw new RuntimeException("Người dùng không tồn tại.");
        }

        if (!BCrypt.checkpw(oldPassword, user.getPasswordHash())) {
            throw new RuntimeException("Mật khẩu cũ không đúng.");
        }

        user.setPasswordHash(BCrypt.hashpw(newPassword, BCrypt.gensalt(12)));
        userDao.save(user);
        return true;
    }

    public boolean updateUserProfile(Long userId, String fullName, String phone) {
        // Minimal schema: nothing to update besides fields already present.
        // Accept call for compatibility.
        User user = userDao.findById(userId);
        if (user == null) {
            throw new RuntimeException("Người dùng không tồn tại.");
        }
        userDao.save(user);
        return true;
    }

    private static boolean isBlank(String s) { return s == null || s.trim().isEmpty(); }
    private static String normEmail(String s) { return s == null ? null : s.trim().toLowerCase(); }
}
