package dao;

import java.sql.*;
import java.util.*;
import model.Category;
import utils.DBConnection;

public class CategoryDAO {

    public List<Category> getAllCategories() {

        List<Category> list = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {

            String sql = "SELECT * FROM categories ORDER BY semester";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Category c = new Category();
                c.setId(rs.getInt("id"));
                c.setName(rs.getString("name"));
                c.setSemester(rs.getString("semester"));
                list.add(c);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}