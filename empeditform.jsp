<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Employee</title>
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
        footer {
            margin-top: 50px;
            padding: 20px 0;
            background-color: #f8f9fa;
            border-top: 1px solid #dee2e6;
        }
        .current-photo {
            max-width: 100px;
            max-height: 100px;
            margin-right: 15px;
            border: 1px solid #dee2e6;
            border-radius: 4px;
        }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/jsp/navbar.jsp" %>

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <h1 class="mb-4">Edit Employee</h1>
                
               <form:form method="POST" action="/Foto1/editsave" modelAttribute="emp" enctype="multipart/form-data" class="needs-validation" novalidate="novalidate">
                    <form:hidden path="id"/>
                    <form:hidden path="fileName"/>
                   <div class="mb-3">
    <label class="form-label">Name:</label>
    <form:input path="name" class="form-control" required="required"/>
    <form:errors path="name" cssClass="text-danger small d-block mt-1"/>
</div>

<div class="mb-3">
    <label class="form-label">Salary:</label>
    <form:input path="salary" class="form-control" required="required"/>
    <form:errors path="salary" cssClass="text-danger small d-block mt-1"/>
</div>

<div class="mb-4">
    <label class="form-label">Photo:</label>
    <div class="d-flex align-items-center mb-2">
        <c:if test="${not empty emp.fileName}">
            <img src="/Foto1/${emp.fileName}" class="current-photo" alt="Current photo">
        </c:if>
        <input type="file" name="file" class="form-control"/>
    </div>
    <form:errors path="file" cssClass="text-danger small d-block mt-1"/>
    <small class="text-muted">Leave blank to keep current photo</small>
</div>
                    <div class="mt-4">
                        <button type="submit" class="btn btn-primary px-4">Save Changes</button>
                        <a href="/Foto1/viewemp" class="btn btn-secondary ms-2">Cancel</a>
                    </div>
                </form:form>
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
    
   
</body>
</html>