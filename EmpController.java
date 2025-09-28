package com.javatpoint.controllers;   
import java.io.*;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.sql.Blob;
import java.util.List;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;  
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
//import org.springframework.util.FileCopyUtils;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
//import org.springframework.web.bind.annotation.PathVariable;  
import org.springframework.web.bind.annotation.RequestMapping;  
import org.springframework.web.bind.annotation.RequestMethod;

import org.springframework.web.multipart.MultipartFile;

import com.javatpoint.beans.Emp;
import com.javatpoint.dao.EmpDao;
@Controller  
public class EmpController {  
    @Autowired  
    EmpDao dao;//will inject dao from xml file  
    
    private boolean isAuthenticated(HttpSession session) {
        return session.getAttribute("user") != null;
    }
    
    @RequestMapping("/empform")  
    public String showform(Model m, HttpSession session){  
    	if (!isAuthenticated(session)) {
    	    return "redirect:/login";
    	}
    	m.addAttribute("emp", new Emp());
    	return "empform"; 
    }  
    protected void doPost(HttpServletRequest request, HttpServletResponse response , HttpSession session) throws ServletException, IOException {
        
    	// The usage within doPost would be similar to doGet
        ServletContext context = request.getServletContext();
        String path = context.getRealPath("/index.jsp");
        // Use 'path' as needed
    }
   
    @RequestMapping(value="/save",method = RequestMethod.POST)  
    public String save(@Valid @ModelAttribute("emp") Emp emp,BindingResult result, HttpServletRequest request, HttpSession session) throws IOException{  	
    	 // Handle file upload if a new file is provided
    	if (result.hasErrors()) {
            return "empform";
        }
    	  InputStream inputStream=null;
		  FileOutputStream  outputStream=null;
		  
		  MultipartFile file = emp.getFile();
		  
		  String fileName = file.getOriginalFilename();
		 
		  try { inputStream =file.getInputStream();	
		  
		  //System.out.println("NNNNNNNNNNNN1111"+inputStream);
		 		  	      
	     ServletContext sc = request.getSession().getServletContext();
	      
		//String absolutePath = sc.getRealPath("/"); 
	     
	     String absolutePath = "C:\\FE\\Java Note\\J2EE\\Foto1\\src\\main\\webapp\\WEB-INF\\";
		
		//System.out.println("NNNNNNNNNNNN222"+absolutePath);
		
		File dir = new File(absolutePath + File.separator + "images"); 
		
		//System.out.println("NNNNNNNNNNNN333"+dir);
		
		File newFile = new File(dir.getAbsolutePath() +File.separator + fileName); 
		outputStream = new FileOutputStream(newFile); 
		
		//sSystem.out.println("NNNNNNNNNNNN"+newFile);
		int read = 0; 
		byte[] bytes = new byte[1024];
		  
		 while ((read = inputStream.read(bytes)) != -1) 
		  	{ 
			 	outputStream.write(bytes);
		  	} } 
		 catch (IOException e) { // TODO Auto-generated catch block
		  e.printStackTrace(); }
		  
		  if (file.getSize()<1) {
		  emp.setFileName(emp.getFileName()); } 
		  else { 
			 String saveFile="images" +"/" + fileName; 
			 emp.setFileName(saveFile); 
			 }
		 	
		 dao.save(emp);
       //dao.save1(file); // for excel file 
       
       // String uploadPath = emp.getRealPath("") + File.separator + "temp" + File.separator;
        //Now do something with file...
       // FileCopyUtils.copy(file.getFile().getBytes(), new File(uploadPath+file.getFile().getOriginalFilename()));
        
        return "redirect:/viewemp";
    }  
    @RequestMapping("/viewemp")  
    public String viewemp(Model m, HttpSession session){ 
    	if (!isAuthenticated(session)) {
    	    return "redirect:/login";
    	}
        List<Emp> list=dao.getEmployees();  
        m.addAttribute("list",list);
        return "viewemp";  
    } 
   
 // Add these methods to your EmpController

    @RequestMapping(value="/editemp/{id}")
    public String edit(@PathVariable int id, Model m) {
        Emp emp = dao.getEmpById(id);
        m.addAttribute("emp", emp);
        return "empeditform";
    }

    @RequestMapping(value="/editsave", method = RequestMethod.POST)
    public String editsave(@Valid @ModelAttribute("emp") Emp emp,BindingResult result,  Model model, HttpServletRequest request) throws IOException {
    	// Validate before processing
        if (result.hasErrors()) {
        	model.addAttribute("emp", emp);
            return "empeditform"; // Return to form if validation fails
        }
        if(emp.getFile() != null && !emp.getFile().isEmpty()) {
            InputStream inputStream = null;
            FileOutputStream outputStream = null;
            MultipartFile file = emp.getFile();
            String fileName = file.getOriginalFilename();

            try {
                inputStream = file.getInputStream();
                String absolutePath = "C:\\FE\\Java Note\\J2EE\\Foto1\\src\\main\\webapp\\WEB-INF\\";
                File dir = new File(absolutePath + File.separator + "images");
                
                if (!dir.exists()) {
                    dir.mkdirs();
                }
                
                File newFile = new File(dir.getAbsolutePath() + File.separator + fileName);
                outputStream = new FileOutputStream(newFile);
                
                int read = 0;
                byte[] bytes = new byte[1024];
                
                while ((read = inputStream.read(bytes)) != -1) {
                    outputStream.write(bytes, 0, read);
                }
                
                String saveFile = "images" + "/" + fileName;
                emp.setFileName(saveFile);
            } catch (IOException e) {
                e.printStackTrace();
            } finally {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                }
                if (outputStream != null) {
                    try {
                        outputStream.close();
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                }
            }
        }
        
        dao.update(emp);
        return "redirect:/viewemp";
    }

    @RequestMapping(value="/deleteemp/{id}", method = RequestMethod.GET)
    public String delete(@PathVariable int id) {
        dao.delete(id);
        return "redirect:/viewemp";
    }
   
    
}  