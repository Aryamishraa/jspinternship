<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Registration Portal</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <div class="container">

        <h1>Student Registration</h1>

        <p style="text-align:center;">
            Welcome to our student admission portal
        </p>

        <form action="result.jsp" method="post">

            <h2>Personal Information</h2>

            <label for="name">Full Name</label>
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

            <label for="department">Department</label>
            <select id="department" name="department" required>

                <option value="">Select your department</option>
                <option value="Computer Engineering">
                    Computer Engineering
                </option>
                <option value="Information Technology">
                    Information Technology
                </option>
                <option value="Electronics Engineering">
                    Electronics Engineering
                </option>
                <option value="Mechanical Engineering">
                    Mechanical Engineering
                </option>
                <option value="Civil Engineering">
                    Civil Engineering
                </option>

            </select>

            <button type="submit">
                Submit Registration
            </button>

        </form>

    </div>

</body>
</html>
