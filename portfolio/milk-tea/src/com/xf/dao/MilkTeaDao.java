package com.xf.dao;

import com.xf.entity.MilkTea;
import com.xf.utill.DBUtill;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class MilkTeaDao {
    public List<MilkTea> getAll() {
        List<MilkTea> list = new ArrayList<>();
        String sql = "SELECT mid, mname, price, image FROM milktea ORDER BY mid";
        try (Connection conn = DBUtill.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                MilkTea m = new MilkTea();
                m.mid = rs.getString("mid");
                m.mname = rs.getString("mname");
                m.price = rs.getDouble("price");
                m.image = rs.getString("image");
                list.add(m);
            }
        } catch (SQLException e) {
            throw new IllegalStateException("读取奶茶列表失败", e);
        }
        return list;
    }

    public static void main(String[] args) {
        for (MilkTea m : new MilkTeaDao().getAll()) {
            System.out.printf("%s  %s  %.2f  %s%n", m.mid, m.mname, m.price, m.image);
        }
    }
}
