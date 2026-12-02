<%@ page contentType="text/html;charset=UTF-8" %>

<%!
    // Called only once when JSP is initialized
    public void jspInit() {
        System.out.println("JSP Lifecycle: jspInit() called");
    }

    // Called when JSP is destroyed
    public void jspDestroy() {
        System.out.println("JSP Lifecycle: jspDestroy() called");
    }
%>

<%
    // This code runs for every request inside _jspService()
    System.out.println("JSP Lifecycle: _jspService() called");
%>

<!DOCTYPE html>
<html>
<head>
    <title>JSP Life Cycle</title>
</head>
<body>

    <h2>JSP Life Cycle Demonstration</h2>

    <p>JSP page is executing successfully.</p>

    <p>Check the Tomcat console to observe the life cycle methods.</p>

</body>
</html>
