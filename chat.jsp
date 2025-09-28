<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>OpenRouter Chat</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        /* CHANGE 1: Remove flex centering from body. Body is now a simple container. */
        body {
            background-color: #f0f2f5;
        }

        /* CHANGE 2: Add margin to center the chat container on the page below the navbar. */
        .chat-container {
            width: 100%;
            max-width: 700px; /* Slightly wider */
            height: 85vh;     /* Adjusted height */
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            display: flex;
            flex-direction: column;
            margin: 2rem auto; /* Centers the container horizontally and adds top/bottom space */
        }

        /* The rest of the styles are the same */
        .chat-box {
            flex-grow: 1;
            padding: 20px;
            overflow-y: auto;
            border-bottom: 1px solid #ddd;
        }
        .input-container {
            padding: 10px;
            background-color: #f8f9fa;
        }
        .message {
            margin-bottom: 15px;
            padding: 10px 15px;
            border-radius: 18px;
            max-width: 75%;
            line-height: 1.4;
            word-wrap: break-word;
        }
        .bot-message {
            background-color: #e9e9eb;
            color: #333;
            margin-right: auto;
        }
        .user-message {
            background-color: #007bff;
            color: white;
            margin-left: auto;
        }
        .message-label {
            font-weight: bold;
            font-size: 0.9em;
            margin-bottom: 4px;
        }
    </style>
</head>
<body>

<%-- To make the "Chat" link active, pass a parameter to the included file --%>
<c:set var="active" value="chat" scope="request"/>
<%@ include file="/WEB-INF/jsp/navbar.jsp" %>

<div class="chat-container">
    <div class="chat-box">
        <%-- Initial message when the chat is empty --%>
        <c:if test="${empty userMessage and empty aiResponse}">
             <div class="message bot-message">
                <div class="message-label">Bot</div>
                <div>Hello! Say something to start the conversation.</div>
             </div>
        </c:if>

        <%-- Display User's message --%>
        <c:if test="${not empty userMessage}">
            <div class="message user-message">
                 <div class="message-label">You</div>
                 <div><c:out value="${userMessage}" /></div>
            </div>
        </c:if>

        <%-- Display Bot's response --%>
        <c:if test="${not empty aiResponse}">
            <div class="message bot-message">
                <div class="message-label">Bot</div>
                <div><c:out value="${aiResponse}" /></div>
            </div>
        </c:if>
    </div>

    <div class="input-container">
         <form method="post" action="chat">
            <div class="input-group">
                <input type="text" name="userMessage" class="form-control" placeholder="Type a message..." required autofocus />
                <button class="btn btn-primary" type="submit">Send</button>
            </div>
        </form>
    </div>
</div>

</body>
</html>