<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>

<head>
    <title>Student Information</title>
</head>

<body>

<h2>Student Information</h2>

<%
    // Declare student details

    String name = "Shreya Kalamkar";
    int rollNo = 65;
    String department = "Computer Engineering";
    String course = "B.Tech";
    int year = 3;
    String college = "TCET";
%>

<!-- Display student details -->

<p>Student Name: <%= name %></p>

<p>Roll Number: <%= rollNo %></p>

<p>Department: <%= department %></p>

<p>Course: <%= course %></p>

<p>Year: <%= year %></p>

<p>College: <%= college %></p>

</body>
</html>
