<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Marks Dashboard</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <div class="container">

        <h1>Student Marks Portal</h1>

        <p style="text-align:center;">
            Enter student details and academic marks
        </p>

        <form action="calculate" method="post">

            <h2>Student Information</h2>

            <label for="name">Student Name</label>
            <input type="text"
                   id="name"
                   name="name"
                   placeholder="Enter your full name"
                   required>

            <label for="roll">Roll Number</label>
            <input type="text"
                   id="roll"
                   name="roll"
                   placeholder="Enter your roll number"
                   required>

            <h2>Subject Marks</h2>

            <label for="m1">Subject 1 Marks</label>
            <input type="number"
                   id="m1"
                   name="m1"
                   min="0"
                   max="100"
                   placeholder="Enter marks out of 100"
                   required>

            <label for="m2">Subject 2 Marks</label>
            <input type="number"
                   id="m2"
                   name="m2"
                   min="0"
                   max="100"
                   placeholder="Enter marks out of 100"
                   required>

            <label for="m3">Subject 3 Marks</label>
            <input type="number"
                   id="m3"
                   name="m3"
                   min="0"
                   max="100"
                   placeholder="Enter marks out of 100"
                   required>

            <button type="submit">
                Calculate Result
            </button>

        </form>

    </div>

</body>
</html>
