package com.example.toystoremanagementsystem.model;

public class User {
    private String userId;
    private String fullName;
    private String username;
    private String password;
    private String role; // ADMIN හෝ USER

    public User() {}

    public User(String userId, String fullName, String username, String password, String role) {
        this.userId = userId;
        this.fullName = fullName;
        this.username = username;
        this.password = password;
        this.role = role;
    }

    // Getters and Setters
    public String getUserId() { return userId; }
    public void setUserId(String userId) { this.userId = userId; }
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    // File එකට ලියන Format එක
    public String toFileString() {
        return userId + "," + fullName + "," + username + "," + password + "," + role;
    }

    public static User fromFileString(String line) {
        String[] parts = line.split(",");
        if (parts.length >= 5) {
            // හැම part එකක්ම trim කරනවා
            return new User(
                    parts[0].trim(),
                    parts[1].trim(),
                    parts[2].trim(),
                    parts[3].trim(),
                    parts[4].trim()
            );
        }
        return null;
    }
}