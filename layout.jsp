<%@ taglib uri="http://tiles.apache.org/tags-tiles" prefix="tiles" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><tiles:insertAttribute name="title" /></title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .main-content {
            min-height: calc(100vh - 120px);
            padding: 20px 0;
        }
        .btn-action {
            margin: 5px;
            min-width: 200px;
        }
    </style>
</head>
<body>
    <div class="d-flex flex-column min-vh-100">
        <!-- Header -->
        <tiles:insertAttribute name="header" />
        
        <!-- Menu -->
        <tiles:insertAttribute name="menu" />
        
        <!-- Main Content -->
        <main class="flex-grow-1 main-content">
            <div class="container">
                <tiles:insertAttribute name="body" />
            </div>
        </main>
        
        <!-- Footer -->
        <tiles:insertAttribute name="footer" />
    </div>

    <!-- Bootstrap JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>