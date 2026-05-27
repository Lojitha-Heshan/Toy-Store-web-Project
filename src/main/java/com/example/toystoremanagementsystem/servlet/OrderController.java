package com.example.toystoremanagementsystem.servlet;

import com.example.toystoremanagementsystem.model.Order;
import com.example.toystoremanagementsystem.model.Toy;
import com.example.toystoremanagementsystem.model.User;
import com.example.toystoremanagementsystem.service.OrderService;
import com.example.toystoremanagementsystem.service.ToyService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Controller
@RequestMapping("/orders")
public class OrderController {

    @Autowired
    private OrderService orderService;

    @Autowired
    private ToyService toyService;

    // 1. ඇණවුම් කළමනාකරණ පුවරුව (ADMIN ONLY)
    @GetMapping
    public String viewOrders(@RequestParam(required = false) String sort, Model model, HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");

        // 1. ලොග් වෙලා නැත්නම් ලොගින් පේජ් එකට
        if (loggedInUser == null) {
            return "redirect:/login";
        }

        // 2. ඇඩ්මින් නම් - Dashboard එකට (cart.jsp)
        if ("ADMIN".equals(loggedInUser.getRole())) {
            List<Order> orders = orderService.getAllOrders();

            // පරණ Sorting Logic එක (මිල අනුව)
            if ("price".equals(sort)) {
                for (int i = 0; i < orders.size() - 1; i++) {
                    int minIdx = i;
                    for (int j = i + 1; j < orders.size(); j++) {
                        if (orders.get(j).getTotalPrice() < orders.get(minIdx).getTotalPrice()) {
                            minIdx = j;
                        }
                    }
                    Order temp = orders.get(minIdx);
                    orders.set(minIdx, orders.get(i));
                    orders.set(i, temp);
                }
            }

            model.addAttribute("orders", orders);
            model.addAttribute("totalOrders", orders.size());

            // Dashboard එකට අවශ්‍ය Counts
            long pendingCount = orders.stream().filter(o -> "PENDING".equals(o.getStatus())).count();
            long completedCount = orders.stream().filter(o -> "COMPLETED".equals(o.getStatus())).count();
            model.addAttribute("pendingCount", pendingCount);
            model.addAttribute("completedCount", completedCount);

            return "order/cart"; // Admin පේජ් එක
        }

        // 3. සාමාන්‍ය යූසර් නම් - එයාගේ ඒව විතරක් පෙන්වන පේජ් එකට (myOrders.jsp)
        else {
            List<Order> myOrders = orderService.getOrdersByUserId(loggedInUser.getUserId());
            model.addAttribute("orders", myOrders);
            return "order/myOrders"; // User පේජ් එක
        }
    }

    // 2. ඇණවුම් පෝරමය පෙන්වීම
    @GetMapping("/place")
    public String placeOrderForm(Model model, HttpSession session) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }
        model.addAttribute("toys", toyService.getAllToys());
        return "order/placeOrder";
    }

    // 3. ඇණවුම සකස් කිරීම සහ රීඩිරෙක්ට් කිරීම
    @PostMapping("/place")
    public String placeOrder(
            @RequestParam String toyId,
            @RequestParam int quantity,
            HttpSession session,
            Model model) {

        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/login";
        }

        Toy toy = toyService.getToyById(toyId);

        if (toy != null && toy.getQuantity() >= quantity) {
            Order newOrder = new Order();
            newOrder.setOrderId("ORD-" + UUID.randomUUID().toString().substring(0, 5).toUpperCase());
            newOrder.setUserId(loggedInUser.getUserId());
            newOrder.setToyId(toyId);
            newOrder.setToyName(toy.getName());
            newOrder.setQuantity(quantity);
            newOrder.setTotalPrice(toy.getPrice() * quantity);
            newOrder.setOrderDate(LocalDate.now().toString());
            newOrder.setStatus("PENDING");

            orderService.placeOrder(newOrder);
            toyService.updateToyStock(toyId, quantity);

            // සාමාන්‍ය යූසර් කෙනෙක් නම් බඩු ලිස්ට් එකට යවනවා (Success message එකක් එක්ක)
            if ("USER".equals(loggedInUser.getRole())) {
                return "redirect:/toys?orderSuccess=true";
            }

            // ඇඩ්මින් කෙනෙක් ඕඩර් එකක් දැම්මා නම් ඕඩර් ලිස්ට් එකටම යවනවා
            return "redirect:/orders?success=true";
        } else {
            model.addAttribute("errorMessage", "Insufficient stock!");
            model.addAttribute("toys", toyService.getAllToys());
            return "order/placeOrder";
        }
    }

    // 4. ඇණවුම අවසන් කිරීම (ADMIN ONLY)
    @GetMapping("/complete/{orderId}")
    public String completeOrder(@PathVariable String orderId, HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser != null && "ADMIN".equals(loggedInUser.getRole())) {
            orderService.updateOrderStatus(orderId, "COMPLETED");
            return "redirect:/orders";
        }
        return "redirect:/toys";
    }

    // 5. ඇණවුම අවලංගු කිරීම (ADMIN ONLY)
    @GetMapping("/cancel/{orderId}")
    public String cancelOrder(@PathVariable String orderId, HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser != null && "ADMIN".equals(loggedInUser.getRole())) {
            orderService.updateOrderStatus(orderId, "CANCELLED");
            return "redirect:/orders";
        }
        return "redirect:/toys";
    }

    // 6. ඇණවුම මකා දැමීම (ADMIN ONLY)
    @GetMapping("/delete/{orderId}")
    public String deleteOrder(@PathVariable String orderId, HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser != null && "ADMIN".equals(loggedInUser.getRole())) {
            orderService.deleteOrder(orderId);
            return "redirect:/orders";
        }
        return "redirect:/toys";
    }
}