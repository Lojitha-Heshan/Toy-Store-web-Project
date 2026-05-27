package com.example.toystoremanagementsystem.service;

import com.example.toystoremanagementsystem.model.User;
import org.springframework.stereotype.Service;
import java.io.*;
import java.util.ArrayList;
import java.util.List;

@Service
public class UserService {
    private final String filePath = "data/users.txt";

    // Login කරන කොට Username සහ Password චෙක් කරනවා
    public User login(String username, String password) {
        try (BufferedReader br = new BufferedReader(new FileReader(filePath))) {
            String line;
            while ((line = br.readLine()) != null) {
                if (line.trim().isEmpty()) continue; // හිස් පේළි මඟහරිනවා

                User user = User.fromFileString(line);

                // වැදගත්ම දේ: .trim() පාවිච්චි කරලා දෙපැත්තේ තියෙන හිස්තැන් අයින් කරනවා
                if (user != null &&
                        user.getUsername().trim().equals(username.trim()) &&
                        user.getPassword().trim().equals(password.trim())) {
                    return user;
                }
            }
        } catch (IOException e) { e.printStackTrace(); }
        return null;
    }

    // අලුතින් Register වෙද්දී සේව් කරනවා
    public void register(User user) {
        try (PrintWriter out = new PrintWriter(new BufferedWriter(new FileWriter(filePath, true)))) {
            out.println(user.toFileString());
        } catch (IOException e) { e.printStackTrace(); }
    }
    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();
        try (BufferedReader br = new BufferedReader(new FileReader(filePath))) {
            String line;
            while ((line = br.readLine()) != null) {
                User user = User.fromFileString(line);
                if (user != null) users.add(user);
            }
        } catch (IOException e) { e.printStackTrace(); }
        return users;
    }
}