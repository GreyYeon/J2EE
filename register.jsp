<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .register-container {
            max-width: 400px;
            margin: 0 auto;
            margin-top: 50px;
            margin-bottom: 50px;
        }
        footer {
            margin-top: 50px;
            padding: 20px 0;
            background-color: #f8f9fa;
            border-top: 1px solid #dee2e6;
        }
    </style>
</head>
<body>
 <%@ include file="/WEB-INF/jsp/navbar.jsp" %>

    <!-- Registration Form -->
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6 col-lg-4">
                <div class="card shadow register-container">
                    <div class="card-body">
                        <h3 class="card-title text-center mb-4">Register</h3>
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger">${error}</div>
                        </c:if>
                        
                        <form:form method="post" action="/Foto1/register" modelAttribute="user" class="needs-validation" novalidate="novalidate">
                            <div class="mb-3">
                                <label for="userName" class="form-label">Full Name</label>
                                <form:input path="userName" class="form-control" id="userName" required="required"/>
                                <form:errors path="userName" cssClass="text-danger small d-block mt-1"/>
                            </div>
                            <div class="mb-3">
                                <label for="userEmail" class="form-label">Email</label>
                                <form:input path="userEmail" type="email" class="form-control" id="userEmail" required="required"/>
                                <form:errors path="userEmail" cssClass="text-danger small d-block mt-1"/>
                            </div>
                            <div class="mb-3">
                                <label for="userPassword" class="form-label">Password</label>
                                <form:password path="userPassword" class="form-control" id="userPassword" required="required"/>
                                <form:errors path="userPassword" cssClass="text-danger small d-block mt-1"/>
                            </div>
                            <div class="d-grid gap-2">
                                <button type="submit" class="btn btn-primary">Register</button>
                            </div>
                        </form:form>
                        <div class="mt-3 text-center">
                            <p>Already have an account? <a href="/Foto1/login">Login here</a></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer (same as login) -->
    <footer class="text-center">
        <div class="container">
            <p class="mb-0">&copy; 2023 Employee Management System. All rights reserved.</p>
        </div>
    </footer>

    <!-- Bootstrap JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    
    <!-- Client-side validation script -->
    <script>
    (function() {
        'use strict';
        window.addEventListener('load', function() {
            var forms = document.getElementsByClassName('needs-validation');
            Array.prototype.filter.call(forms, function(form) {
                form.addEventListener('submit', function(event) {
                    if (form.checkValidity() === false) {
                        event.preventDefault();
                        event.stopPropagation();
                    }
                    form.classList.add('was-validated');
                }, false);
            });
        }, false);
    })();
    </script>
</body>
</html>