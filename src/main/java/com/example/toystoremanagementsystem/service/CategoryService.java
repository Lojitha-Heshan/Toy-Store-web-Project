package com.example.toystoremanagementsystem.service;

import com.example.toystoremanagementsystem.model.Category;
import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class CategoryService {
    private final String filePath = "data/categories.txt";

    // 1. Create
    public void saveCategory(Category category) {
        try (PrintWriter out = new PrintWriter(new BufferedWriter(new FileWriter(filePath, true)))) {
            out.println(category.getCategoryId() + "," + category.getCategoryName());
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    // 2. Read
    public List<Category> getAllCategories() {
        List<Category> categories = new ArrayList<>();
        try (BufferedReader br = new BufferedReader(new FileReader(filePath))) {
            String line;
            while ((line = br.readLine()) != null) {
                String[] data = line.split(",");
                if (data.length >= 2) {
                    categories.add(new Category(Integer.parseInt(data[0]), data[1]));
                }
            }
        } catch (IOException e) {
            System.out.println("No categories found.");
        }
        return categories;
    }

    // 3. Delete
    public void deleteCategory(int id) {
        List<Category> list = getAllCategories();
        try (PrintWriter out = new PrintWriter(new BufferedWriter(new FileWriter(filePath, false)))) {
            for (Category c : list) {
                if (c.getCategoryId() != id) {
                    out.println(c.getCategoryId() + "," + c.getCategoryName());
                }
            }
        } catch (IOException e) { e.printStackTrace(); }
    }
}