<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard">
            <i class="bi bi-people-fill me-2"></i>Employee Management
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNavbar">
            <span class="navbar-toggler-icon"></span>
        </button>
        
        <div class="collapse navbar-collapse" id="mainNavbar">
            <ul class="navbar-nav">
                <li class="nav-item">
                    <a class="nav-link ${param.active eq 'dashboard' ? 'active' : ''}" 
                       href="${pageContext.request.contextPath}/dashboard">
                       <i class="bi bi-speedometer2 me-1"></i> Dashboard
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${param.active eq 'empform' ? 'active' : ''}" 
                       href="${pageContext.request.contextPath}/empform">
                       <i class="bi bi-person-plus me-1"></i> Add Employee
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${param.active eq 'viewemp' ? 'active' : ''}" 
                       href="${pageContext.request.contextPath}/viewemp">
                       <i class="bi bi-people me-1"></i> View Employees
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${param.active eq 'contact' ? 'active' : ''}" 
                       href="${pageContext.request.contextPath}/contact">
                       <i class="bi bi-envelope me-1"></i> Contact
                    </a>
                </li>
                 <li class="nav-item">
                    <a class="nav-link ${param.active eq 'chart' ? 'active' : ''}" 
                       href="${pageContext.request.contextPath}/chart">
                       <i class="bi bi-envelope me-1"></i> Chart
                    </a>
                </li>
                 <li class="nav-item">
                    <a class="nav-link ${param.active eq 'chat' ? 'active' : ''}" 
                       href="${pageContext.request.contextPath}/chat">
                       <i class="bi bi-envelope me-1"></i> Chat
                    </a>
                </li>
            </ul>
            
            <div class="ms-auto d-flex align-items-center">
                <c:if test="${not empty user}">
                    <span class="navbar-text text-light me-3">
                        <i class="bi bi-person-circle me-1"></i> ${user.userName}
                    </span>
                    <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light btn-sm">
                        <i class="bi bi-box-arrow-right"></i> Logout
                    </a>
                </c:if>
            </div>
        </div>
    </div>
</nav>