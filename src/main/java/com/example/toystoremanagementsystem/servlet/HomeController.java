package com.example.toystoremanagementsystem.servlet; // පැකේජ් එක නිවැරදිද බලන්න

import com.example.toystoremanagementsystem.service.CategoryService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model; // Model එක import කරන්න ඕනේ
import org.springframework.web.bind.annotation.GetMapping;

@Controller // අනිවාර්යයෙන්ම @ ලකුණ තියෙන්න ඕනේ
public class HomeController {

    private CategoryService categoryService = new CategoryService();

    @GetMapping("/")
    public String showHomePage(Model model) {
        // හෝම් පේජ් එකට යනකොටම කැටගරි ලිස්ට් එක අරගෙන යනවා
        model.addAttribute("categoryList", categoryService.getAllCategories());
        return "index"; // index.jsp එක ලෝඩ් කරනවා
    }
}