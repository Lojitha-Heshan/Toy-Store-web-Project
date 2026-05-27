package com.example.toystoremanagementsystem.servlet;
import com.example.toystoremanagementsystem.model.Category;
import com.example.toystoremanagementsystem.service.CategoryService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class CategoryController {
    private CategoryService categoryService = new CategoryService();

    @GetMapping("/categories")
    public String showCategories(Model model) {
        model.addAttribute("categoryList", categoryService.getAllCategories());
        return "category/category_management";
    }

    @PostMapping("/addCategory")
    public String addCategory(@RequestParam("catId") int id, @RequestParam("catName") String name) {
        categoryService.saveCategory(new Category(id, name));
        return "redirect:/categories";
    }

    @GetMapping("/deleteCategory")
    public String deleteCategory(@RequestParam("id") int id) {
        categoryService.deleteCategory(id);
        return "redirect:/categories";
    }
}
