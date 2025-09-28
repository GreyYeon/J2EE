package com.javatpoint.controllers;

import java.io.IOException;


import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.io.FileSystemResource;
import org.springframework.web.multipart.commons.CommonsMultipartResolver;

@Configuration
public class resoulverconfig{
    @Bean
    public CommonsMultipartResolver multipartResolver() {
        CommonsMultipartResolver multipartResolver = new CommonsMultipartResolver();
        multipartResolver.setMaxUploadSize(50000000); // Set max upload size
        multipartResolver.setDefaultEncoding("utf-8");
        try {
			multipartResolver.setUploadTempDir(new FileSystemResource("/WEB-INF/images/"));
		} catch (IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
        return multipartResolver;
    }
}
