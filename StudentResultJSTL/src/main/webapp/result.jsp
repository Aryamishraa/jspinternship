<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="name" value="${param.studentName}" />
<c:set var="roll" value="${param.rollNo}" />

<c:set var="m1" value="${param.mark1}" />
<c:set var="m2" value="${param.mark2}" />
<c:set var="m3" value="${param.mark3}" />

<c:choose>

    <%-- Check whether all fields are provided --%>
    <c:when test="${empty name or empty roll
                    or empty m1 or empty m2 or empty m3}">

        <c:set var="valid" value="false" />

    </c:when>

    <%-- Check whether marks are within the valid range --%>
    <c:when test="${m1 < 0 or m1 > 100
                    or m2 < 0 or m2 > 100
                    or m3 < 0 or m3 > 100}">

        <c:set var="valid" value="false" />

    </c:when>

    <c:otherwise>

        <c:set var="valid" value="true" />

        <c:set var="total" value="${m1 + m2 + m3}" />

        <c:set var="percentage" value="${total / 3}" />

    </c:otherwise>

</c:choose>

<!DOCTYPE html>
<html>
<head>
    <title>Student Result</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<div class="container result-container">

    <div class="icon">📘</div>

    <h1>Student Marksheet</h1>

    <p class="subtitle">
        Academic Performance Report
    </p>

    <c:choose>

        <c:when test="${valid}">

            <div class="student-details">
                <p><strong>Student Name:</strong>
                    <c:out value="${name}" />
                </p>

                <p><strong>Roll Number:</strong>
                    <c:out value="${roll}" />
                </p>
            </div>

            <h3>Subject-wise Marks</h3>

            <table>
                <tr>
                    <th>Subject</th>
                    <th>Marks</th>
                </tr>

                <tr>
                    <td>Java Programming</td>
                    <td><c:out value="${m1}" /> / 100</td>
                </tr>

                <tr>
                    <td>Database Management</td>
                    <td><c:out value="${m2}" /> / 100</td>
                </tr>

                <tr>
                    <td>Web Technology</td>
                    <td><c:out value="${m3}" /> / 100</td>
                </tr>
            </table>

            <div class="summary">
                <p>Total Marks:
                    <strong><c:out value="${total}" /> / 300</strong>
                </p>

                <p>Percentage:
                    <strong>
                        <c:out value="${percentage}" />%
                    </strong>
                </p>
            </div>

            <%-- Conditional result using c:choose --%>
            <c:choose>

                <c:when test="${m1 >= 35 and m2 >= 35 and m3 >= 35}">
                    <div class="pass">
                        <h2>🎉 PASS</h2>
                        <p>Congratulations! You passed all subjects.</p>
                    </div>
                </c:when>

                <c:otherwise>
                    <div class="fail">
                        <h2>RESULT: FAIL</h2>
                        <p>You need to improve in one or more subjects.</p>
                    </div>
                </c:otherwise>

            </c:choose>

            <%-- Grade using nested conditional tags --%>
            <c:choose>

                <c:when test="${m1 >= 35 and m2 >= 35 and m3 >= 35}">

                    <h3>Your Grade</h3>

                    <c:choose>
                        <c:when test="${percentage >= 75}">
                            <p class="grade">Distinction</p>
                        </c:when>

                        <c:when test="${percentage >= 60}">
                            <p class="grade">First Class</p>
                        </c:when>

                        <c:when test="${percentage >= 50}">
                            <p class="grade">Second Class</p>
                        </c:when>

                        <c:otherwise>
                            <p class="grade">Pass Class</p>
                        </c:otherwise>
                    </c:choose>

                </c:when>

            </c:choose>

        </c:when>

        <c:otherwise>
            <div class="fail">
                <h2>Invalid Details</h2>
                <p>Please enter all details and marks between 0 and 100.</p>
            </div>
        </c:otherwise>

    </c:choose>

    <a href="index.jsp" class="back-btn">
        ← Calculate Another Result
    </a>

</div>

</body>
</html>
