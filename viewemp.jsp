<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employees List</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <!-- Custom CSS -->
    <style>
        :root {
            --bs-primary-rgb: 13, 110, 253;
            --bs-body-bg: #f8f9fa;
        }
        
        body {
            background-color: var(--bs-body-bg);
        }
        
        .card {
            border-radius: 0.5rem;
            box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
            border: none;
        }
        
        .table-responsive {
            border-radius: 0.5rem;
            overflow: hidden;
        }
        
        .table thead th {
            background-color: rgba(var(--bs-primary-rgb), 0.8);
            color: white;
            font-weight: 500;
            vertical-align: middle;
        }
        
        .employee-avatar {
            width: 50px;
            height: 50px;
            object-fit: cover;
            border-radius: 50%;
        }
        
        .badge-salary {
            background-color: rgba(25, 135, 84, 0.1);
            color: #198754;
            font-weight: 500;
        }
        
        .action-btn {
            width: 40px;
            height: 40px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
        }
        
        .page-title {
            position: relative;
            padding-bottom: 0.5rem;
        }
        
        .page-title:after {
            content: '';
            position: absolute;
            left: 0;
            bottom: 0;
            width: 50px;
            height: 3px;
            background: linear-gradient(90deg, rgba(var(--bs-primary-rgb), 1), transparent);
        }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/jsp/navbar.jsp" %>
    <div class="container py-5">
        <div class="row mb-4">
            <div class="col">
                <h1 class="page-title display-5 fw-bold">Employee Directory</h1>
                <p class="text-muted">Manage your organization's workforce</p>
            </div>
            <div class="col-auto">
                <a href="empform" class="btn btn-primary px-4">
                    <i class="bi bi-person-plus"></i> Add Employee
                </a>
            </div>
        </div>

        <div class="card">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead>
                            <tr>
                                <th style="width: 5%">ID</th>
                                <th style="width: 25%">Employee</th>
                                <th style="width: 15%">Salary</th>
                                <th style="width: 15%">Photo</th>
                                <th style="width: 20%" class="text-end">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="emp" items="${list}">
                            <tr>
                                <td class="fw-bold">#${emp.id}</td>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <img src="<c:url value='${emp.fileName}'/>" 
                                             class="employee-avatar me-3"
                                             onerror="this.src='https://ui-avatars.com/api/?name=${emp.name}&background=random'">
                                        <div>
                                            <h6 class="mb-0">${emp.name}</h6>
                                            <small class="text-muted">Employee ID: ${emp.id}</small>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <span class="badge badge-salary rounded-pill p-2">
                                        $${emp.salary}
                                    </span>
                                </td>
                                <td>
                                    <img src="<c:url value='${emp.fileName}'/>" 
                                         class="img-thumbnail" 
                                         style="width: 60px; height: 60px; object-fit: cover;"
                                         onerror="this.src='https://via.placeholder.com/60?text=No+Photo'">
                                </td>
                               
                                <td class="text-end">
                                    <div class="btn-group" role="group">
                                        <a href="editemp/${emp.id}" class="btn btn-sm btn-outline-primary action-btn"
                                           data-bs-toggle="tooltip" data-bs-placement="top" title="Edit">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        <a href="deleteemp/${emp.id}" 
                                           class="btn btn-sm btn-outline-danger action-btn"
                                           data-bs-toggle="tooltip" data-bs-placement="top" title="Delete"
                                           onclick="return confirm('Are you sure you want to delete ${emp.name}?');">
                                            <i class="bi bi-trash"></i>
                                        </a>
                                       
                                    </div>
                                </td>
                            </tr>
                            </c:forEach>
                        </tbody>
                    </table>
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

    <!-- Bootstrap 5 JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Initialize tooltips -->
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
            var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
                return new bootstrap.Tooltip(tooltipTriggerEl);
            });
        });
    </script>
</body>
</html>