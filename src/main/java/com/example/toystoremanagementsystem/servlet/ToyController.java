package com.example.toystoremanagementsystem.servlet;

import com.example.toystoremanagementsystem.model.Toy;
import com.example.toystoremanagementsystem.service.CategoryService; // CategoryService එක Import කරගන්න
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@Controller
@RequestMapping("/toys")
public class ToyController {

    // Category ටික ලෝඩ් කරගන්න Service එක මෙතනදී හදාගන්නවා
    private CategoryService categoryService = new CategoryService();

    // 1. Toys පෙන්වන පිටුව (Search සහ Selection Sort සහිතව)
    @GetMapping
    public String listToys(@RequestParam(required = false) String sort,
                           @RequestParam(required = false) String search,
                           Model model) {

        List<Toy> toys = new ArrayList<>();

        try {
            File file = new File("data/toys.txt");
            if (file.exists()) {
                BufferedReader reader = new BufferedReader(new FileReader(file));
                String line;
                while ((line = reader.readLine()) != null) {
                    Toy toy = Toy.fromFileString(line); // Model එකේ තියෙන Method එක
                    if (toy != null) {
                        // Search Logic
                        if (search == null || search.isEmpty() ||
                                toy.getName().toLowerCase().contains(search.toLowerCase())) {
                            toys.add(toy);
                        }
                    }
                }
                reader.close();
            }
        } catch (IOException e) {
            System.err.println("Error reading toys: " + e.getMessage());
        }

        // --- Selection Sort Algorithm for Multiple Criteria ---
        if (sort != null) {
            for (int i = 0; i < toys.size() - 1; i++) {
                int minIndex = i;
                for (int j = i + 1; j < toys.size(); j++) {
                    boolean shouldSwap = false;

                    if ("price".equals(sort)) {
                        // මිල අනුව (අඩුම එක මුලට)
                        if (toys.get(j).getPrice() < toys.get(minIndex).getPrice()) shouldSwap = true;
                    }
                    else if ("age".equals(sort)) {
                        // වයස් සීමාව අනුව (අඩුම එක මුලට)
                        if (toys.get(j).getAgeGroup() < toys.get(minIndex).getAgeGroup()) shouldSwap = true;
                    }
                    else if ("name".equals(sort)) {
                        // නම අනුව (A-Z)
                        if (toys.get(j).getName().compareToIgnoreCase(toys.get(minIndex).getName()) < 0) shouldSwap = true;
                    }

                    if (shouldSwap) {
                        minIndex = j;
                    }
                }
                // Swapping objects
                Toy temp = toys.get(minIndex);
                toys.set(minIndex, toys.get(i));
                toys.set(i, temp);
            }
        }

        model.addAttribute("toys", toys);
        model.addAttribute("toyCount", toys.size());
        model.addAttribute("sortBy", sort);
        model.addAttribute("search", search);

        return "toy/toyList";
    }

    // 2. අලුත් සෙල්ලම් බඩුවක් දාන Form එක පෙන්වීම (Dropdown එක සඳහා Categories යවනවා)
    @GetMapping("/add")
    public String showAddForm(Model model) {
        // වැදගත්ම කොටස: Dropdown එකට අවශ්‍ය Categories ටික මෙතනදී යවනවා
        model.addAttribute("categoryList", categoryService.getAllCategories());
        return "toy/addToy";
    }

    // 3. Form එකෙන් එන දත්ත අරගෙන Save කිරීම (Text File එකට ලිවීම)
    @PostMapping("/add")
    public String saveToy(
            @RequestParam("name") String toyName,
            @RequestParam("category") String category,
            @RequestParam("ageGroup") String minAge,
            @RequestParam("price") double price,
            @RequestParam("quantity") int quantity,
            @RequestParam(value = "description", required = false) String description) {

        String toyId = "T-" + UUID.randomUUID().toString().substring(0, 5).toUpperCase();

        try {
            File file = new File("data/toys.txt");
            if (file.getParentFile() != null) {
                file.getParentFile().mkdirs();
            }

            // CSV Format: ID, Name, Category, Price, Age, Qty, Desc
            String toyData = toyId + "," + toyName + "," + category + "," + price + "," + minAge + "," + quantity + "," + (description != null ? description : "");

            BufferedWriter writer = new BufferedWriter(new FileWriter(file, true));
            writer.write(toyData);
            writer.newLine();
            writer.close();

        } catch (IOException e) {
            System.out.println("Error saving toy: " + e.getMessage());
        }

        return "redirect:/toys";
    }

    // 4. Edit Form එක පෙන්වීම (අනාගතය සඳහා)
    @GetMapping("/edit/{id}")
    public String showEditForm(@org.springframework.web.bind.annotation.PathVariable String id,
                               Model model) {
        return "toy/editToy";
    }
}