package com.example.toystoremanagementsystem.model;

public class Toy {

    private String toyId;
    private String name;
    private String category;
    private double price;
    private int ageGroup;
    private int quantity;
    private String description;

    // add images name
    private String Legoset;
    private String RCCar;


    public Toy() {}

    public Toy(String toyId, String name, String category,
               double price, int ageGroup, int quantity, String description) {
        this.toyId = toyId;
        this.name = name;
        this.category = category;
        this.price = price;
        this.ageGroup = ageGroup;
        this.quantity = quantity;
        this.description = description;
    }

    public String getToyId() { return toyId; }
    public void setToyId(String toyId) { this.toyId = toyId; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    public int getAgeGroup() { return ageGroup; }
    public void setAgeGroup(int ageGroup) { this.ageGroup = ageGroup; }
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String toFileString() {
        return toyId + "," + name + "," + category + "," +
                price + "," + ageGroup + "," + quantity + "," + (description != null ? description : "");
    }

    public static Toy fromFileString(String line) {
        // -1 දැම්මාම Description එක හිස් වුණත් අතහරින්නේ නැතුව හරියටම කියවනවා
        String[] parts = line.split(",", -1);

        if (parts.length >= 7) {
            try {
                return new Toy(
                        parts[0], // ID
                        parts[1], // Name
                        parts[2], // Category
                        Double.parseDouble(parts[3]), // Price
                        Integer.parseInt(parts[4]),   // Age
                        Integer.parseInt(parts[5]),   // Quantity
                        parts[6]  // Description
                );
            } catch (NumberFormatException e) {
                System.out.println("Data error: " + e.getMessage());
            }
        }
        return null;
    }

    @Override
    public String toString() {
        return "Toy{toyId=" + toyId + ", name=" + name + "}";
    }
}