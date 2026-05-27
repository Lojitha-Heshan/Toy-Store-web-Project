package com.example.toystoremanagementsystem.model;

    public class Review {
        private int reviewId;
        private int userId;
        private int toyId;
        private int rating; // 1-5 දක්වා තරු ප්‍රමාණය
        private String comment;
        private String reviewDate;

        // Constructors
        public Review() {}

        public Review(int userId, int toyId, int rating, String comment) {
            this.userId = userId;
            this.toyId = toyId;
            this.rating = rating;
            this.comment = comment;
        }

        // Getters and Setters (මෙතැනදී ඔයාගේ සියලුම variables වලට getters/setters දාන්න)


        public int getReviewId() {
            return reviewId;
        }

        public void setReviewId(int reviewId) {
            this.reviewId = reviewId;
        }

        public int getUserId() {
            return userId;
        }

        public void setUserId(int userId) {
            this.userId = userId;
        }

        public int getToyId() {
            return toyId;
        }

        public void setToyId(int toyId) {
            this.toyId = toyId;
        }

        public int getRating() {
            return rating;
        }

        public void setRating(int rating) {
            this.rating = rating;
        }

        public String getComment() {
            return comment;
        }

        public void setComment(String comment) {
            this.comment = comment;
        }

        public String getReviewDate() {
            return reviewDate;
        }

        public void setReviewDate(String reviewDate) {
            this.reviewDate = reviewDate;
        }
    }

