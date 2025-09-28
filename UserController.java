package com.javatpoint.controllers;

import java.util.HashMap;
import java.util.Map;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.javatpoint.beans.User;
import com.javatpoint.dao.UserDao;

@Controller
public class UserController {
    
    @Autowired
    UserDao userDao;

   
    
    @RequestMapping(value = "/", method = RequestMethod.GET)
    public String showLoginForm1(Model model) {
        return "login"; // This must match the Tiles definition name
    }
    
    // Show login form - GET request
    @RequestMapping(value = "/login", method = RequestMethod.GET)
    public String showLoginForm(Model model) {
        return "login"; // Refers to Tiles definition
    }

    // Process login - POST request
    @RequestMapping(value = "/login", method = RequestMethod.POST)
    public String processLogin(
            @RequestParam("userEmail") String email,
            @RequestParam("userPassword") String password,
            HttpSession session,
            Model model) {
        
        User user = userDao.validateUser(email, password);
        
        if (user != null) {
            session.setAttribute("user", user);
            return "redirect:/dashboard";
        } else {
            model.addAttribute("error", "Invalid email or password");
            return "login";
        }
    }
    private boolean isAuthenticated(HttpSession session) {
        return session.getAttribute("user") != null;
    }
    // Dashboard page - GET request
    @RequestMapping(value = "/dashboard", method = RequestMethod.GET)
    public String showDashboard(HttpSession session) {
    	if (!isAuthenticated(session)) {
    	    return "redirect:/login";
    	}
        return "dashboard"; // Refers to Tiles definition
    }
    
    
    @RequestMapping(value = "/contact", method = RequestMethod.GET)
    public String showContact(HttpSession session) {
    	if (!isAuthenticated(session)) {
    	    return "redirect:/login";
    	}
        return "contact"; // Refers to Tiles definition
    }
    
    @RequestMapping(value = "/logout", method = RequestMethod.GET)
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
    
    // Show registration form - GET request
    @RequestMapping(value = "/register", method = RequestMethod.GET)
    public String showRegisterForm(Model model) {
        model.addAttribute("user", new User());
        return "register";
    }

    // Process registration - POST request
    @RequestMapping(value = "/register", method = RequestMethod.POST)
    public String processRegistration(
            @Valid @ModelAttribute("user") User user,
            BindingResult result,
            Model model) {
        
        // Check if email already exists
        if (userDao.emailExists(user.getUserEmail())) {
            result.rejectValue("userEmail", "user.email.exists", "Email already registered");
        }

        if (result.hasErrors()) {
            return "register";
        }

        int rowsAffected = userDao.registerUser(user);
        if (rowsAffected > 0) {
            return "redirect:/login?registered=true";
        } else {
            model.addAttribute("error", "Registration failed. Please try again.");
            return "register";
        }
    }

    
}