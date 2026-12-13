package com.xf.dao;

import com.xf.entity.User;
import com.xf.utill.DBUtill;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDao {
    public boolean login(String username, String password) {
        String sql = "SELECT password_hash FROM demo_users WHERE username = ?";
        try (Connection conn = DBUtill.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && PasswordHash.matches(password, rs.getString("password_hash"));
            }
        } catch (SQLException e) {
            throw new IllegalStateException("登录查询失败", e);
        }
    }

    public int register(User user) {
        String sql = "INSERT INTO demo_users (tel, username, password_hash) VALUES (?, ?, ?)";
        try (Connection conn = DBUtill.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.tel);
            ps.setString(2, user.username);
            ps.setString(3, PasswordHash.encode(user.password));
            return ps.executeUpdate();
        } catch (SQLException e) {
            throw new IllegalStateException("注册失败", e);
        }
    }
}
