package com.javatpoint.controllers;

import java.util.List;
import java.util.LinkedHashMap;
import java.util.Map;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.javatpoint.beans.Emp;
import com.javatpoint.dao.EmpDao;

@Controller
public class Chartcontroller {

    @Autowired
    private EmpDao empDao;
    
    private boolean isAuthenticated(HttpSession session) {
        return session.getAttribute("user") != null;
    }
    
    @GetMapping("/chart")
    public String showChart(Model model, HttpSession session) {
        if (!isAuthenticated(session)) {
            return "redirect:/login";
        }
        
        // Get employee data from database
        List<Emp> employees = empDao.getEmployees();
        
        // Create data for chart - employee names and salaries
        Map<String, Double> employeeSalaryData = new LinkedHashMap<>();
        
        for (Emp emp : employees) {
            employeeSalaryData.put(emp.getName(), emp.getSalary());
        }
        
        model.addAttribute("employeeData", employeeSalaryData);
        
        return "chart"; // resolves to chart.jsp
    }
}