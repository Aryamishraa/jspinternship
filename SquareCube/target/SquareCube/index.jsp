<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Square and Cube Calculator</title>
</head>
<body>

    <h2>Square and Cube Calculator</h2>

    <form method="post" action="index.jsp">
        Enter a Number:
        <input type="number" name="num" step="any" required>
        <input type="submit" value="Calculate">
    </form>

    <%
        String number = request.getParameter("num");

        if (number != null && !number.trim().isEmpty()) {
            try {
                double n = Double.parseDouble(number);

                double square = n * n;
                double cube = n * n * n;
    %>

                <h3>Results</h3>
                <p>Number: <%= n %></p>
                <p>Square: <%= square %></p>
                <p>Cube: <%= cube %></p>

    <%
            } catch (NumberFormatException e) {
    %>
                <p>Please enter a valid number.</p>
    <%
            }
        }
    %>

</body>
</html>
