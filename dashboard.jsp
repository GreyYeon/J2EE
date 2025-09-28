<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .btn-action {
            margin: 5px;
            min-width: 200px;
        }
        .header {
            padding-bottom: 20px;
            border-bottom: 1px solid #eee;
            margin-bottom: 30px;
        }
        .navbar-brand {
            font-weight: bold;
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

    <!-- Main Content -->
    <div class="container mt-4">
        <div class="text-center">
            <div class="header mb-5">
                <h1 class="display-4">Welcome to Employee Management System</h1>
                <p class="lead">Manage your employee records efficiently</p>
            </div>
            
            <div class="d-flex flex-column align-items-center">
                <div class="mb-3">
                    <a href="/Foto1/empform" class="btn btn-primary btn-lg btn-action">Add New Employee</a>
                </div>
                
                <div class="mb-3">
                    <a href="/Foto1/viewemp" class="btn btn-success btn-lg btn-action">View All Employees</a>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="text-center">
        <div class="container">
            <p class="mb-0">&copy; 2023 Employee Management System. All rights reserved.</p>
        </div>
    </footer>

    <!-- Bootstrap JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
</body>
</html>