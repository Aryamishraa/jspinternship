package com.tcet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/calculate")

public class MarksServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String roll = request.getParameter("roll");

        try {

            int m1 = Integer.parseInt(
                request.getParameter("m1"));

            int m2 = Integer.parseInt(
                request.getParameter("m2"));

            int m3 = Integer.parseInt(
                request.getParameter("m3"));

            // Validate marks
            if (m1 < 0 || m1 > 100 ||
                m2 < 0 || m2 > 100 ||
                m3 < 0 || m3 > 100) {

                request.setAttribute(
                    "error",
                    "Marks must be between 0 and 100.");

                request.getRequestDispatcher("/marks.jsp")
                       .forward(request, response);

                return;
            }

            // Create Model object
            Student student =
                new Student(name, roll, m1, m2, m3);

            // Send data to View
            request.setAttribute("student", student);

            // Display result
            request.getRequestDispatcher("/result.jsp")
                   .forward(request, response);

        } catch (NumberFormatException ex) {

            request.setAttribute(
                "error",
                "Please enter valid numeric marks.");

            request.getRequestDispatcher("/marks.jsp")
                   .forward(request, response);
        }
    }
}
