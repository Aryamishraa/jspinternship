<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String name = request.getParameter("studentName");

    if (name != null && !name.trim().isEmpty()) {
        session.setAttribute("studentName", name);
    }

    String student = (String) session.getAttribute("studentName");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Student Details</title>
</head>
<body>

    <h2>Student Details</h2>

    <%
        if (student != null) {
    %>

        <p>Welcome, <%= student %>!</p>
        <p>Your name is maintained in session scope.</p>

    <%
        } else {
    %>

        <p>No student name found in session.</p>

    <%
        }
    %>

    <a href="index.jsp">Go Back</a>

</body>
</html>
