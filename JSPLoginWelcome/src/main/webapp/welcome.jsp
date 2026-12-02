<%@ page contentType="text/html;charset=UTF-8" %>

<%!
    public String escapeHtml(String value) {
        if (value == null) return "";

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#x27;");
    }
%>

<%
    String username = (String) session.getAttribute("username");

    // Check whether the user is logged in
    if (username == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Welcome | My Website</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/style.css">
</head>

<body>

    <div class="container">

        <div class="welcome-icon">🎉</div>

        <h1>Login Successful!</h1>

        <h2 class="welcome-name">
            Hello, <%= escapeHtml(username) %>!
        </h2>

        <p class="message">
            Welcome to our website.<br>
            You have successfully logged in.<br>
            We are glad to have you here!
        </p>

        <a href="logout.jsp" class="logout-btn">
            Logout
        </a>

        <p class="footer">
            Thank you for visiting!
        </p>

    </div>

</body>
</html>
