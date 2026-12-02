<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student Result Portal</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<div class="container">

    <div class="icon">🎓</div>

    <h1>Student Result Portal</h1>

    <p class="subtitle">
        Enter student details to generate the marksheet
    </p>

    <form action="result.jsp" method="post">

        <div class="form-group">
            <label>Student Name</label>
            <input type="text"
                   name="studentName"
                   placeholder="Enter student name"
                   required>
        </div>

        <div class="form-group">
            <label>Roll Number</label>
            <input type="text"
                   name="rollNo"
                   placeholder="Enter roll number"
                   required>
        </div>

        <div class="form-group">
            <label>Java Programming Marks</label>
            <input type="number"
                   name="mark1"
                   min="0"
                   max="100"
                   placeholder="Enter marks out of 100"
                   required>
        </div>

        <div class="form-group">
            <label>Database Management Marks</label>
            <input type="number"
                   name="mark2"
                   min="0"
                   max="100"
                   placeholder="Enter marks out of 100"
                   required>
        </div>

        <div class="form-group">
            <label>Web Technology Marks</label>
            <input type="number"
                   name="mark3"
                   min="0"
                   max="100"
                   placeholder="Enter marks out of 100"
                   required>
        </div>

        <button type="submit">
            Generate Result →
        </button>

    </form>

    <p class="footer">
        Student Academic Management System
    </p>

</div>

</body>
</html>
