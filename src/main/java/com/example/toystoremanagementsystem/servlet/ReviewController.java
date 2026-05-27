package com.example.toystoremanagementsystem.servlet;

import com.example.toystoremanagementsystem.model.Review;
import com.example.toystoremanagementsystem.service.ReviewService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class ReviewController {

    // වැදගත්ම කොටස: මෙන්න මේ පේළිය අනිවාර්යයෙන්ම තියෙන්න ඕනේ
    private ReviewService reviewService = new ReviewService();

    @GetMapping("/review")
    public String showReviewPage(Model model) {
        model.addAttribute("reviews", reviewService.getAllReviewsFromFile());
        return "review/review";
    }

    @PostMapping("/addReview")
    public String addReview(@RequestParam("rating") int rating,
                            @RequestParam("comment") String comment) {

        Review newReview = new Review();
        newReview.setRating(rating);
        newReview.setComment(comment);

        reviewService.saveReviewToFile(newReview);
        return "redirect:/review";
    }

    // Delete කිරීම සඳහා
    @GetMapping("/deleteReview")
    public String deleteReview(@RequestParam("id") int id) {
        reviewService.deleteReviewFromFile(id);
        return "redirect:/review";
    }

    // Update කිරීම සඳහා
    @PostMapping("/updateReview")
    public String updateReview(@RequestParam("id") int id,
                               @RequestParam("rating") int rating,
                               @RequestParam("comment") String comment) {
        reviewService.updateReviewInFile(id, rating, comment);
        return "redirect:/review";
    }
}