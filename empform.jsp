<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>  
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add New Employee</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        .container {
            max-width: 800px;
            margin-top: 30px;
            margin-bottom: 50px;
        }
        .form-header {
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 1px solid #dee2e6;
        }
        .form-label {
            font-weight: 500;
        }
        footer {
            margin-top: 50px;
            padding: 20px 0;
            background-color: #f8f9fa;
            border-top: 1px solid #dee2e6;
        }
        /* Updated navbar styling */
        .navbar-nav {
            margin-left: 0 !important;
            padding-left: 0 !important;
        }
        .navbar-collapse {
            justify-content: flex-start !important;
        }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/jsp/navbar.jsp" %>

   <div class="container">
    <div class="form-header">
        <h1 class="display-5">Add New Employee</h1>
        <p class="text-muted">Fill in the employee details below</p>
    </div>
    
    <form:form method="post" action="save" enctype="multipart/form-data" modelAttribute="emp">
        <!-- Name Field -->
        <div class="mb-3 row">
            <label for="name" class="col-sm-3 col-form-label form-label">Name:</label>
            <div class="col-sm-9">
                <form:input path="name" class="form-control" id="name" />
                <form:errors path="name" cssClass="text-danger" />
            </div>
        </div>
        
        <!-- Salary Field -->
        <div class="mb-3 row">
            <label for="salary" class="col-sm-3 col-form-label form-label">Salary:</label>
            <div class="col-sm-9">
                <form:input path="salary" class="form-control" id="salary" />
                <form:errors path="salary" cssClass="text-danger" />
            </div>
        </div>
        
        <!-- File Upload Field -->
        <div class="mb-4 row">
            <label for="file" class="col-sm-3 col-form-label form-label">Upload Photo:</label>
            <div class="col-sm-9">
                <input type="file" class="form-control" id="file" name="file" />
                <form:errors path="file" cssClass="text-danger" />
            </div>
        </div>
        
        <div class="row">
            <div class="col-sm-9 offset-sm-3">
                <button type="submit" class="btn btn-primary px-4">Save Employee</button>
                <a href="viewemp" class="btn btn-outline-secondary ms-2">Cancel</a>
            </div>
        </div>
    </form:form>
</div>
   <!-- Footer -->
    <footer class="text-center">
        <div class="container">
            <p class="mb-0">&copy; 2023 Employee Management System. All rights reserved.</p>
        </div>
    </footer>

    <!-- Bootstrap JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
   
</body>
</html>