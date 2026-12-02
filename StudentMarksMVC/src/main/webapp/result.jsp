<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Result</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <div class="container">

        <h1>Academic Result Dashboard</h1>

        <div class="result-card">

            <h2>Student Result</h2>

            <p>
                <strong>Student Name:</strong>
                ${student.name}
            </p>

            <p>
                <strong>Roll Number:</strong>
                ${student.roll}
            </p>

            <h2>Marks Summary</h2>

            <table>
                <tr>
                    <th>Subject</th>
                    <th>Marks Obtained</th>
                </tr>

                <tr>
                    <td>Subject 1</td>
                    <td>${student.m1}</td>
                </tr>

                <tr>
                    <td>Subject 2</td>
                    <td>${student.m2}</td>
                </tr>

                <tr>
                    <td>Subject 3</td>
                    <td>${student.m3}</td>
                </tr>
            </table>

            <p>
                <strong>Total Marks:</strong>
                ${student.total} / 300
            </p>

            <p>
                <strong>Percentage:</strong>
                ${student.percentage}%
            </p>

            <p>
                <strong>Result:</strong>
                <span class="success">${student.result}</span>
            </p>

            <a href="marks.jsp">Calculate Another Result</a>

        </div>

    </div>

</body>
</html>
