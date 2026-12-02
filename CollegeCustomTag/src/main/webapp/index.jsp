<%@ page contentType="text/html;charset=UTF-8" %>

<%@ taglib prefix="college" tagdir="/WEB-INF/tags" %>

<!DOCTYPE html>
<html>
<head>
    <title>College Information</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <div class="container">

        <h1>College Information Portal</h1>

        <p class="subtitle">
            Details of our college and academic department
        </p>

        <college:collegeInfo
            collegeName="Thakur College of Engineering and Technology"
            address="Kandivali East, Mumbai, Maharashtra"
            department="Computer Engineering"
            contact="+91 9876543210"
            email="info@tcetmumbai.in" />

    </div>

</body>
</html>
