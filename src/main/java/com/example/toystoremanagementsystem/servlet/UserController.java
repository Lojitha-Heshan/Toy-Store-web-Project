package com.example.toystoremanagementsystem.servlet;

import com.example.toystoremanagementsystem.model.User;
import com.example.toystoremanagementsystem.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.UUID;

@Controller
public class UserController {

    @Autowired
    private UserService userService;

    // 1. Login Page එක පෙන්වීම
    @GetMapping("/login")
    public String showLoginPage() {
        return "user/login";
    }

    // 2. Login Logic එක handle කිරීම
    @PostMapping("/login")
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        HttpSession session,
                        Model model) {

        User user = userService.login(username, password);

        if (user != null) {
            // ලොග් වුණාම යූසර්ගේ Object එකම Session එකේ සේව් කරනවා
            session.setAttribute("loggedInUser", user);

            // ADMIN ද USER ද කියලා බලලා වෙනම පේජ් වලට යවන්න පුළුවන්
            if ("ADMIN".equals(user.getRole())) {
                return "redirect:/orders"; // ඇඩ්මින්ව ඕඩර් ලිස්ට් එකට යවනවා
            }
            return "redirect:/toys"; // සාමාන්‍ය යූසර්ව ටෝයි ලිස්ට් එකට යවනවා
        }

        model.addAttribute("error", "Invalid Username or Password!");
        return "user/login";
    }

    // 3. Register Page එක පෙන්වීම
    @GetMapping("/register")
    public String showRegisterPage() {
        return "user/register";
    }

    // 4. Register Logic එක
    @PostMapping("/register")
    public String register(@RequestParam String fullName,
                           @RequestParam String username,
                           @RequestParam String password) {

        String userId = "U-" + UUID.randomUUID().toString().substring(0, 5).toUpperCase();

        // අලුත් යූසර් කෙනෙක් හදද්දී default "USER" role එක දෙනවා
        User newUser = new User(userId, fullName, username, password, "USER");

        userService.register(newUser);
        return "redirect:/login?success=registered";
    }

    // 5. Logout Logic
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate(); // Session එක ක්ලියර් කරනවා
        return "redirect:/login";
    }
    @GetMapping("/admin/users")
    public String viewUsers(Model model, HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser != null && "ADMIN".equals(loggedInUser.getRole())) {
            model.addAttribute("users", userService.getAllUsers());
            return "admin/userList"; // මේ JSP එක /WEB-INF/views/admin/userList.jsp විය යුතුයි
        }
        return "redirect:/login";
    }
}