<%@ tag body-content="empty" %>

<%@ attribute name="collegeName" required="true" %>
<%@ attribute name="address" required="true" %>
<%@ attribute name="department" required="true" %>
<%@ attribute name="contact" required="true" %>
<%@ attribute name="email" required="true" %>

<div class="college-card">

    <div class="college-icon">🎓</div>

    <h2>${collegeName}</h2>

    <p class="tagline">College Information</p>

    <div class="info">
        <strong>Address:</strong>
        <span>${address}</span>
    </div>

    <div class="info">
        <strong>Department:</strong>
        <span>${department}</span>
    </div>

    <div class="info">
        <strong>Contact:</strong>
        <span>${contact}</span>
    </div>

    <div class="info">
        <strong>Email:</strong>
        <span>${email}</span>
    </div>

    <p class="footer">Learning Today, Leading Tomorrow</p>

</div>
