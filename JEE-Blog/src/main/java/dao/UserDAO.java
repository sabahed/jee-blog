package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import model.User;
import utils.DBConnection;

public class UserDAO {

    // ===============================
    // REGISTER USER
    // ===============================
    public String register(User user) {

        try (Connection conn = DBConnection.getConnection()) {

            String checkSql = "SELECT id FROM users WHERE email = ?";
            PreparedStatement checkPs = conn.prepareStatement(checkSql);
            checkPs.setString(1, user.getEmail());
            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {
                return "emailExists";
            }

            String token = UUID.randomUUID().toString();

            // Check if this is the first user - make them admin and auto-verify
            String countSql = "SELECT COUNT(*) FROM users";
            PreparedStatement countPs = conn.prepareStatement(countSql);
            ResultSet countRs = countPs.executeQuery();
            int userCount = 0;
            if (countRs.next()) {
                userCount = countRs.getInt(1);
            }
            
            // First user becomes admin and is verified automatically
            boolean isFirstUser = (userCount == 0);
            String role = isFirstUser ? "ADMIN" : "MEMBER";
            boolean isVerified = isFirstUser; // First user is auto-verified

            String sql;
            if (isVerified) {
                sql = """
                    INSERT INTO users(username, email, password, verification_token, role, is_verified)
                    VALUES(?,?,?,?,?,TRUE)
                """;
            } else {
                sql = """
                    INSERT INTO users(username, email, password, verification_token, role)
                    VALUES(?,?,?,?,?)
                """;
            }

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, token);
            ps.setString(5, role);

            if (ps.executeUpdate() > 0) {
                return token;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    // ===============================
    // VERIFY EMAIL
    // ===============================
    public boolean verifyEmail(String token) {

        try (Connection conn = DBConnection.getConnection()) {

            String sql = """
                UPDATE users 
                SET is_verified = TRUE, verification_token = NULL 
                WHERE verification_token = ?
            """;

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, token);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // ===============================
    // LOGIN
    // ===============================
    
    public User login(String email, String password) {

        try (Connection conn = DBConnection.getConnection()) {

            String sql = """
                SELECT * FROM users
                WHERE email = ? AND password = ? 
            """;

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return extractUserFromResultSet(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    // ===============================
    // GET USER BY ID
    // ===============================
    public User getUserById(int id) {

        try (Connection conn = DBConnection.getConnection()) {

            String sql = "SELECT * FROM users WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return extractUserFromResultSet(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    // ===============================
    // GET ALL USERS (ADMIN)
    // ===============================
    public List<User> getAllUsers() {

        List<User> users = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {

            String sql = "SELECT * FROM users ORDER BY created_at DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                users.add(extractUserFromResultSet(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return users;
    }

    // ===============================
    // UPDATE PROFILE
    // ===============================
    public boolean updateProfile(User user) {

        try (Connection conn = DBConnection.getConnection()) {

            String sql = "UPDATE users SET username = ? WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, user.getUsername());
            ps.setInt(2, user.getId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // ===============================
    // PROMOTE TO ADMIN
    // ===============================
    public boolean promoteToAdmin(int userId) {

        try (Connection conn = DBConnection.getConnection()) {

            String sql = "UPDATE users SET role='ADMIN' WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // ===============================
    // DELETE USER
    // ===============================
    public boolean deleteUser(int userId) {

        try (Connection conn = DBConnection.getConnection()) {

            String sql = "DELETE FROM users WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // ===============================
    // COUNT USERS
    // ===============================
    public int countUsers() {

        try (Connection conn = DBConnection.getConnection()) {

            String sql = "SELECT COUNT(*) FROM users";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return 0;
    }

    // ===============================
    // UPDATE LOGIN INFO
    // ===============================
    public boolean updateLoginInfo(int userId) {
        try (Connection conn = DBConnection.getConnection()) {
            // Check if last_login column exists
            DatabaseMetaData metaData = conn.getMetaData();
            boolean lastLoginExists = false;
            try (ResultSet columns = metaData.getColumns(null, null, "users", "last_login")) {
                lastLoginExists = columns.next();
            } catch (SQLException e) {
                lastLoginExists = false;
            }

            if (!lastLoginExists) {
                // Column doesn't exist, just return true without updating
                return true;
            }

            String sql = "UPDATE users SET last_login = CURRENT_TIMESTAMP, login_count = login_count + 1 WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ===============================
    // PRIVATE EXTRACT METHOD
    // ===============================
    private User extractUserFromResultSet(ResultSet rs) throws SQLException {

        User user = new User();

        user.setId(rs.getInt("id"));
        user.setUsername(rs.getString("username"));
        user.setEmail(rs.getString("email"));
        user.setVerified(rs.getBoolean("is_verified"));
        user.setCreatedAt(rs.getTimestamp("created_at"));
        user.setRole(rs.getString("role"));
        
        // Login tracking
        try {
            user.setLastLogin(rs.getTimestamp("last_login"));
        } catch (Exception e) {
            user.setLastLogin(null);
        }
        try {
            user.setLoginCount(rs.getInt("login_count"));
        } catch (Exception e) {
            user.setLoginCount(0);
        }

        return user;
    }
}
