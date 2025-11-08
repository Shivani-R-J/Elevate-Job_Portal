<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, java.text.DecimalFormat" %>
<!DOCTYPE html>
<html>
<head>
    <title>Job Analytics Dashboard</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; background: #f4f4f9; }
        h2 { text-align: center; margin-bottom: 30px; }
        .chart-container { width: 80%; margin: 0 auto 50px auto; }
    </style>
</head>
<body>

<h2>Job Analytics Dashboard</h2>

<%
    List<Map<String, Object>> analytics = (List<Map<String, Object>>) request.getAttribute("analytics");

    if (analytics == null || analytics.isEmpty()) {
%>
<p style="text-align:center;">No analytics data available.</p>
<%
} else {
    List<String> jobTitles = new ArrayList<>();
    List<Integer> numApplicants = new ArrayList<>();
    List<Double> avgExperience = new ArrayList<>();
    DecimalFormat df = new DecimalFormat("#.##");

    for (Map<String, Object> map : analytics) {
        jobTitles.add((String) map.get("title"));
        numApplicants.add((Integer) map.get("num_applicants"));
        avgExperience.add((Double) map.get("avg_experience"));
    }
%>

<div class="chart-container">
    <canvas id="applicantsChart"></canvas>
</div>

<div class="chart-container">
    <canvas id="experienceChart"></canvas>
</div>

<script>
    const jobTitles = <%= jobTitles.toString() %>;
    const applicants = <%= numApplicants.toString() %>;
    const experience = <%= avgExperience.toString() %>;

    // Bar chart for number of applicants
    new Chart(document.getElementById('applicantsChart'), {
        type: 'bar',
        data: {
            labels: jobTitles,
            datasets: [{
                label: 'Number of Applicants',
                data: applicants,
                backgroundColor: 'rgba(54, 162, 235, 0.6)',
                borderColor: 'rgba(54, 162, 235, 1)',
                borderWidth: 1
            }]
        },
        options: {
            responsive: true,
            plugins: { legend: { display: true, position: 'top' } },
            scales: {
                y: { beginAtZero: true, ticks: { stepSize: 1 } }
            }
        }
    });

    // Line chart for average experience
    new Chart(document.getElementById('experienceChart'), {
        type: 'line',
        data: {
            labels: jobTitles,
            datasets: [{
                label: 'Average Experience (years)',
                data: experience,
                backgroundColor: 'rgba(255, 99, 132, 0.2)',
                borderColor: 'rgba(255, 99, 132, 1)',
                borderWidth: 2,
                tension: 0.3,
                fill: true,
                pointRadius: 5
            }]
        },
        options: {
            responsive: true,
            plugins: { legend: { display: true, position: 'top' } },
            scales: {
                y: { beginAtZero: true }
            }
        }
    });
</script>

<%
    }
%>

</body>
</html>