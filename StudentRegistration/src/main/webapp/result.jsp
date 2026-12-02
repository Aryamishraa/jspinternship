<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registration Successful</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <div class="container">

        <div class="result-card">

            <h1>Registration Successful!</h1>

            <p style="text-align:center;">
                Your student details have been submitted successfully.
            </p>

            <h2>Student Details</h2>

            <table>
                <tr>
                    <th>Field</th>
                    <th>Information</th>
                </tr>

                <tr>
                    <td>Student Name</td>
                    <td>${param.name}</td>
                </tr>

                <tr>
                    <td>Roll Number</td>
                    <td>${param.roll}</td>
                </tr>

                <tr>
                    <td>Department</td>
                    <td>${param.department}</td>
                </tr>
            </table>

            <p class="success" style="text-align:center;">
                Thank you for registering!
            </p>

            <p style="text-align:center;">
                <a href="register.jsp">Register Another Student</a>
            </p>

        </div>

    </div>

</body>
</html>
