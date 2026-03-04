package model;

import java.sql.Timestamp;

public class User {

    private int id;
    private String username;
    private String email;
    private String password;
    private boolean isVerified;
    private String verificationToken;
    private Timestamp createdAt;

    // 🔥 AJOUT IMPORTANT
    private String role;
    
    // Login tracking
    private java.sql.Timestamp lastLogin;
    private int loginCount;

    // =========================
    // GETTERS & SETTERS
    // =========================

    public int getId() { 
        return id; 
    }

    public void setId(int id) { 
        this.id = id; 
    }

    public String getUsername() { 
        return username; 
    }

    public void setUsername(String username) { 
        this.username = username; 
    }

    public String getEmail() { 
        return email; 
    }

    public void setEmail(String email) { 
        this.email = email; 
    }

    public String getPassword() { 
        return password; 
    }

    public void setPassword(String password) { 
        this.password = password; 
    }

    public boolean isVerified() { 
        return isVerified; 
    }

    public void setVerified(boolean verified) { 
        isVerified = verified; 
    }

    public String getVerificationToken() { 
        return verificationToken; 
    }

    public void setVerificationToken(String verificationToken) { 
        this.verificationToken = verificationToken; 
    }

    public Timestamp getCreatedAt() { 
        return createdAt; 
    }

    public void setCreatedAt(Timestamp createdAt) { 
        this.createdAt = createdAt; 
    }

    // =========================
    // ROLE
    // =========================

    public String getRole() { 
        return role; 
    }

    public void setRole(String role) { 
        this.role = role; 
    }

    // =========================
    // HELPER METHODS
    // =========================

    public boolean isAdmin() {
        return "ADMIN".equalsIgnoreCase(role);
    }

    public boolean isMember() {
        return "MEMBER".equalsIgnoreCase(role);
    }
    
    // =========================
    // LOGIN TRACKING
    // =========================
    
    public Timestamp getLastLogin() {
        return lastLogin;
    }
    
    public void setLastLogin(Timestamp lastLogin) {
        this.lastLogin = lastLogin;
    }
    
    public int getLoginCount() {
        return loginCount;
    }
    
    public void setLoginCount(int loginCount) {
        this.loginCount = loginCount;
    }
}
