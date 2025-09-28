<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Salary Chart - Employee Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        body {
            background-color: #f8f9fa;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .container {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            max-width: 900px;
        }
        .chart-card {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            padding: 30px;
            margin: 20px 0;
        }
        .chart-title {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 20px;
            font-weight: 600;
        }
        .chart-controls {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }
        .chart-btn {
            padding: 8px 16px;
            border: 1px solid #0d6efd;
            background-color: white;
            color: #0d6efd;
            border-radius: 5px;
            cursor: pointer;
            transition: all 0.3s;
        }
        .chart-btn:hover, .chart-btn.active {
            background-color: #0d6efd;
            color: white;
        }
        .chart-wrapper {
            display: flex;
            justify-content: center;
            margin: 20px 0;
        }
        .chart-container {
            width: 100%;
            max-width: 700px;
            height: 400px;
        }
        footer {
            margin-top: auto;
            padding: 20px 0;
            background-color: #f8f9fa;
            border-top: 1px solid #dee2e6;
            text-align: center;
        }
    </style>
</head>
<body>
    <%@ include file="/WEB-INF/jsp/navbar.jsp" %>

    <!-- Main Chart Content -->
    <div class="container">
        <div class="chart-card">
            <h2 class="chart-title">Employee Salary Distribution</h2>
            
            <div class="chart-controls">
                <button class="chart-btn active" data-type="bar">Bar Chart</button>
                <button class="chart-btn" data-type="line">Line Chart</button>
                <button class="chart-btn" data-type="pie">Pie Chart</button>
                <button class="chart-btn" data-type="doughnut">Doughnut Chart</button>
                <button class="chart-btn" data-type="polarArea">Polar Area</button>
            </div>
            
            <div class="chart-wrapper">
                <div class="chart-container">
                    <canvas id="salaryChart"></canvas>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <div class="container">
            <p class="mb-0">&copy; 2023 Employee Management System. All rights reserved.</p>
        </div>
    </footer>

    <!-- Bootstrap JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">

    <script>
        // Get employee data from JSP
        const employeeData = {
            <c:forEach items="${employeeData}" var="entry">
                "${entry.key}": ${entry.value},
            </c:forEach>
        };
        
        // Extract labels (employee names) and data (salaries) values
        const labels = Object.keys(employeeData);
        const data = Object.values(employeeData);
        
        // Get the canvas element
        const ctx = document.getElementById('salaryChart').getContext('2d');
        
        // Define chart options
        const chartOptions = {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                title: {
                    display: true,
                    text: 'Employee Salary Distribution',
                    font: {
                        size: 18
                    }
                },
                legend: {
                    position: 'top',
                },
                tooltip: {
                    callbacks: {
                        label: function(context) {
                            return `Salary: $${context.raw}`;
                        }
                    }
                }
            }
        };
        
        // Add scales for bar and line charts
        const scalesOptions = {
            y: {
                beginAtZero: true,
                title: {
                    display: true,
                    text: 'Salary Amount ($)'
                }
            },
            x: {
                title: {
                    display: true,
                    text: 'Employee Names'
                }
            }
        };
        
        // Create the initial chart
        let myChart = new Chart(ctx, {
            type: 'bar',
            data: {
                labels: labels,
                datasets: [{
                    label: 'Employee Salary',
                    data: data,
                    backgroundColor: [
                        'rgba(54, 162, 235, 0.7)',
                        'rgba(75, 192, 192, 0.7)',
                        'rgba(153, 102, 255, 0.7)',
                        'rgba(255, 159, 64, 0.7)',
                        'rgba(255, 99, 132, 0.7)',
                        'rgba(255, 205, 86, 0.7)',
                        'rgba(201, 203, 207, 0.7)',
                        'rgba(0, 128, 128, 0.7)',
                        'rgba(220, 20, 60, 0.7)',
                        'rgba(0, 100, 0, 0.7)'
                    ],
                    borderColor: [
                        'rgb(54, 162, 235)',
                        'rgb(75, 192, 192)',
                        'rgb(153, 102, 255)',
                        'rgb(255, 159, 64)',
                        'rgb(255, 99, 132)',
                        'rgb(255, 205, 86)',
                        'rgb(201, 203, 207)',
                        'rgb(0, 128, 128)',
                        'rgb(220, 20, 60)',
                        'rgb(0, 100, 0)'
                    ],
                    borderWidth: 1
                }]
            },
            options: {
                ...chartOptions,
                scales: scalesOptions
            }
        });
        
        // Function to update chart type
        function updateChartType(type) {
            // Destroy the current chart
            myChart.destroy();
            
            // Create new options based on chart type
            let options = {...chartOptions};
            
            // Only add scales for bar and line charts
            if (type === 'bar' || type === 'line') {
                options.scales = scalesOptions;
            }
            
            // Create the new chart
            myChart = new Chart(ctx, {
                type: type,
                data: {
                    labels: labels,
                    datasets: [{
                        label: 'Employee Salary',
                        data: data,
                        backgroundColor: [
                            'rgba(54, 162, 235, 0.7)',
                            'rgba(75, 192, 192, 0.7)',
                            'rgba(153, 102, 255, 0.7)',
                            'rgba(255, 159, 64, 0.7)',
                            'rgba(255, 99, 132, 0.7)',
                            'rgba(255, 205, 86, 0.7)',
                            'rgba(201, 203, 207, 0.7)',
                            'rgba(0, 128, 128, 0.7)',
                            'rgba(220, 20, 60, 0.7)',
                            'rgba(0, 100, 0, 0.7)'
                        ],
                        borderColor: [
                            'rgb(54, 162, 235)',
                            'rgb(75, 192, 192)',
                            'rgb(153, 102, 255)',
                            'rgb(255, 159, 64)',
                            'rgb(255, 99, 132)',
                            'rgb(255, 205, 86)',
                            'rgb(201, 203, 207)',
                            'rgb(0, 128, 128)',
                            'rgb(220, 20, 60)',
                            'rgb(0, 100, 0)'
                        ],
                        borderWidth: 1
                    }]
                },
                options: options
            });
        }
        
        // Add event listeners to chart type buttons
        document.querySelectorAll('.chart-btn').forEach(button => {
            button.addEventListener('click', function() {
                // Remove active class from all buttons
                document.querySelectorAll('.chart-btn').forEach(btn => {
                    btn.classList.remove('active');
                });
                
                // Add active class to clicked button
                this.classList.add('active');
                
                // Update chart type
                updateChartType(this.dataset.type);
            });
        });
    </script>
</body>
</html>