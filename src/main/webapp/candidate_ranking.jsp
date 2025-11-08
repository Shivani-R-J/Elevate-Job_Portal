<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<div>
    <h2>Candidate Ranking for Job</h2>

    <h3>Ranking (Skills + Experience)</h3>
    <table border="1" cellpadding="8">
        <tr>
            <th>Name</th>
            <th>Experience (Years)</th>
            <th>Matching Skills</th>
        </tr>
        <%
            List<Map<String, Object>> ranking = (List<Map<String, Object>>) request.getAttribute("ranking");
            if (ranking != null) {
                for (Map<String, Object> c : ranking) {
        %>
        <tr>
            <td><%= c.get("name") %></td>
            <td><%= c.get("experience_years") %></td>
            <td><%= c.get("matching_skills") %></td>
        </tr>
        <%
                }
            }
        %>
    </table>

    <h3>Skill Match Percentage</h3>
    <table border="1" cellpadding="8">
        <tr>
            <th>Name</th>
            <th>Skill Match %</th>
        </tr>
        <%
            List<Map<String, Object>> skillMatch = (List<Map<String, Object>>) request.getAttribute("skillMatch");
            if (skillMatch != null) {
                for (Map<String, Object> c : skillMatch) {
        %>
        <tr>
            <td><%= c.get("name") %></td>
            <td><%= c.get("skillMatchPercent") %>%</td>
        </tr>
        <%
                }
            }
        %>
    </table>
</div>
