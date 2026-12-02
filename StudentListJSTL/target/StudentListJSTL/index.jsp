<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%
    // Create a list to store student records
    List<Map<String, Object>> students = new ArrayList<>();

    // Student 1
    Map<String, Object> s1 = new HashMap<>();
    s1.put("roll", 101);
    s1.put("name", "Rahul Sharma");
    s1.put("department", "Computer Engineering");
    s1.put("marks", 85);
    students.add(s1);

    // Student 2
    Map<String, Object> s2 = new HashMap<>();
    s2.put("roll", 102);
    s2.put("name", "Priya Patil");
    s2.put("department", "Information Technology");
    s2.put("marks", 92);
    students.add(s2);

    // Student 3
    Map<String, Object> s3 = new HashMap<>();
    s3.put("roll", 103);
    s3.put("name", "Aarav Mehta");
    s3.put("department", "Computer Engineering");
    s3.put("marks", 68);
    students.add(s3);

    // Student 4
    Map<String, Object> s4 = new HashMap<>();
    s4.put("roll", 104);
    s4.put("name", "Sneha Joshi");
    s4.put("department", "Electronics");
    s4.put("marks", 76);
    students.add(s4);

    // Student 5
    Map<String, Object> s5 = new HashMap<>();
    s5.put("roll", 105);
    s5.put("name", "Karan Shah");
    s5.put("department", "Information Technology");
    s5.put("marks", 45);
    students.add(s5);

    // Make the list available to JSTL
    request.setAttribute("students", students);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Student Records Dashboard</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<div class="container">

    <div class="header">
        <div class="icon">🎓</div>

        <h1>Student Records</h1>

        <p>Student Academic Management Dashboard</p>
    </div>

    <div class="summary">
        <div class="summary-card">
            <h2><c:out value="${students.size()}" /></h2>
            <p>Total Students</p>
        </div>

        <div class="summary-card">
            <h2>2026</h2>
            <p>Academic Year</p>
        </div>
    </div>

    <h2 class="section-title">Student Details</h2>

    <div class="table-container">

        <table>

            <thead>
                <tr>
                    <th>Sr. No.</th>
                    <th>Roll No.</th>
                    <th>Student Name</th>
                    <th>Department</th>
                    <th>Marks</th>
                    <th>Status</th>
                </tr>
            </thead>

            <tbody>

                <%-- Iterate through the student list --%>
                <c:forEach var="student"
                           items="${students}"
                           varStatus="loop">

                    <tr>
                        <td><c:out value="${loop.count}" /></td>

                        <td><c:out value="${student.roll}" /></td>

                        <td class="student-name">
                            <c:out value="${student.name}" />
                        </td>

                        <td>
                            <c:out value="${student.department}" />
                        </td>

                        <td>
                            <c:out value="${student.marks}" /> / 100
                        </td>

                        <td>
                            <c:if test="${student.marks >= 35}">
                                <span class="pass">Pass</span>
                            </c:if>

                            <c:if test="${student.marks < 35}">
                                <span class="fail">Fail</span>
                            </c:if>
                        </td>
                    </tr>

                </c:forEach>

            </tbody>

        </table>

    </div>

    <div class="footer">
        Student Academic Management System
    </div>

</div>

</body>
</html>
