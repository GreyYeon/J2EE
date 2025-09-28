package com.javatpoint.controllers;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.apache.http.client.methods.*;
import org.apache.http.entity.StringEntity;
import org.apache.http.impl.client.*;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.io.BufferedReader;
import java.io.InputStreamReader;

import javax.servlet.http.HttpSession;

@Controller
public class ChatController {

    // 🔐 Use your real OpenRouter API key here
    private final String OPENROUTER_API_KEY = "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";
    private final String OPENROUTER_API_URL = "https://openrouter.ai/api/v1/chat/completions";

    @GetMapping("/chat")
    public String chatPage(HttpSession session) {
    	 if (!isAuthenticated(session)) {
             return "redirect:/login";
         }
        return "chat";
    }
    private boolean isAuthenticated(HttpSession session) {
        return session.getAttribute("user") != null;
    }

    @PostMapping("/chat")
    public String getChatReply(@RequestParam("userMessage") String userMessage, Model model) {
        String aiResponse = callOpenRouter(userMessage);

        model.addAttribute("userMessage", userMessage);
        model.addAttribute("aiResponse", aiResponse);

        return "chat";
    }

    private String callOpenRouter(String message) {
        try (CloseableHttpClient client = HttpClients.createDefault()) {
            HttpPost request = new HttpPost(OPENROUTER_API_URL);

            // Set headers
            request.addHeader("Authorization", "Bearer " + OPENROUTER_API_KEY);
            request.addHeader("Content-Type", "application/json");

            // Request body
            String jsonBody = "{\n" +
                    "  \"model\": \"openai/gpt-3.5-turbo\",\n" +
                    "  \"messages\": [\n" +
                    "    {\"role\": \"user\", \"content\": \"" + message.replace("\"", "\\\"") + "\"}\n" +
                    "  ]\n" +
                    "}";

            request.setEntity(new StringEntity(jsonBody));

            try (CloseableHttpResponse response = client.execute(request)) {
                BufferedReader reader = new BufferedReader(new InputStreamReader(response.getEntity().getContent()));
                StringBuilder responseText = new StringBuilder();
                String line;
                while ((line = reader.readLine()) != null) {
                    responseText.append(line);
                }

                ObjectMapper mapper = new ObjectMapper();
                JsonNode json = mapper.readTree(responseText.toString());

                if (json.has("choices")) {
                    return json.get("choices").get(0).get("message").get("content").asText();
                } else if (json.has("error")) {
                    return "Error: " + json.get("error").get("message").asText();
                } else {
                    return "Unexpected response: " + json.toPrettyString();
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            return "Exception: " + e.getMessage();
        }
    }
}
