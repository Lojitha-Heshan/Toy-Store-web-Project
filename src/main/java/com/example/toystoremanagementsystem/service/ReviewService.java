package com.example.toystoremanagementsystem.service;

import com.example.toystoremanagementsystem.model.Review;
import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class ReviewService {
    private final String filePath = "data/reviews.txt";

    // 1. Create - රිවීව් එකක් සේව් කිරීම
    public void saveReviewToFile(Review review) {
        try (PrintWriter out = new PrintWriter(new BufferedWriter(new FileWriter(filePath, true)))) {
            // ID එකක් විදිහට Current Time එක පාවිච්චි කරමු (ලේසි වෙන්න)
            long id = System.currentTimeMillis();
            out.println(id + "," + review.getRating() + "," + review.getComment());
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    // 2. Read - සියලුම රිවීව් ලබා ගැනීම
    public List<Review> getAllReviewsFromFile() {
        List<Review> reviews = new ArrayList<>();
        try (BufferedReader br = new BufferedReader(new FileReader(filePath))) {
            String line;
            while ((line = br.readLine()) != null) {
                String[] data = line.split(",");
                if (data.length >= 3) {
                    Review r = new Review();
                    r.setReviewId((int)Long.parseLong(data[0])); // ID එක
                    r.setRating(Integer.parseInt(data[1]));
                    r.setComment(data[2]);
                    reviews.add(r);
                }
            }
        } catch (IOException e) {
            System.out.println("No reviews found.");
        }
        return reviews;
    }

    // 3. Delete - රිවීව් එකක් මකා දැමීම
    public void deleteReviewFromFile(int id) {
        List<Review> allReviews = getAllReviewsFromFile();
        // මකන්න ඕනේ නැති ටික විතරක් අරගෙන ෆයිල් එක ආයෙත් ලියනවා
        try (PrintWriter out = new PrintWriter(new BufferedWriter(new FileWriter(filePath, false)))) {
            for (Review r : allReviews) {
                if (r.getReviewId() != id) {
                    out.println(r.getReviewId() + "," + r.getRating() + "," + r.getComment());
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    // 4. Update - රිවීව් එකක් වෙනස් කිරීම
    public void updateReviewInFile(int id, int newRating, String newComment) {
        List<Review> allReviews = getAllReviewsFromFile();
        try (PrintWriter out = new PrintWriter(new BufferedWriter(new FileWriter(filePath, false)))) {
            for (Review r : allReviews) {
                if (r.getReviewId() == id) {
                    // අලුත් දත්ත ලියනවා
                    out.println(id + "," + newRating + "," + newComment);
                } else {
                    // පරණ දත්තම ලියනවා
                    out.println(r.getReviewId() + "," + r.getRating() + "," + r.getComment());
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}