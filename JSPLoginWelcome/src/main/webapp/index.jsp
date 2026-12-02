<%@ page contentType="text/html;charset=UTF-8" %>

<%!
    // Escape special HTML characters before displaying user input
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
    String error = "";

    if ("POST".equalsIgnoreCase(request.getMethod())) {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if ("admin".equals(username) && "1234".equals(password)) {

            session.setAttribute("username", username);

            response.sendRedirect("welcome.jsp");
            return;

        } else {
            error = "Invalid username or password!";
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Login | My Website</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/style.css">
</head>

<body>

    <div class="container">

        <div class="logo">L</div>

        <h1>Welcome Back!</h1>

        <p class="subtitle">
            Please login to continue
        </p>

        <% if (!error.isEmpty()) { %>
            <div class="error">
                <%= error %>
            </div>
        <% } %>

        <form action="index.jsp" method="post">

            <div class="input-group">
                <label>Username</label>

                <input type="text"
                       name="username"
                       placeholder="Enter your username"
                       required>
            </div>

            <div class="input-group">
                <label>Password</label>

                <input type="password"
                       name="password"
                       placeholder="Enter your password"
                       required>
            </div>

            <button type="submit">
                Login →
            </button>

        </form>

        <p class="footer">
            JSP Login Authentication System
        </p>

    </div>

</body>
</html>
