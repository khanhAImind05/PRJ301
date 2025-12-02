package Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/calculate")
public class CalculateServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String widthRaw = request.getParameter("width");
        String lengthRaw = request.getParameter("length");
        String parameterRaw = request.getParameter("parameter");
        String areaRaw = request.getParameter("area");

        PrintWriter out = response.getWriter();
        try {
            double width = Double.parseDouble(widthRaw);
            double length = Double.parseDouble(lengthRaw);

            if (parameterRaw == null && areaRaw == null) {
                out.println("Please choose one of them");
            } else if (parameterRaw != null && areaRaw == null) {
                double result = (width + length) / 2;
                out.println("<h2 style='color: blue'>Parameter: " + result + "</h2>");
            } else if (parameterRaw == null && areaRaw != null) {
                double result = width * length;
                out.println("<h2 style='color: blue'>Area: " + result + "</h2>");
            } else if (parameterRaw != null && areaRaw != null) {
                double resultP = (width + length) * 2;
                double resultA = width * length;
                 out.println("<h2 style='color: blue'>Parameter: " + resultP + " Area: " + resultA + "</h2>");
            }
        } catch (Exception e) {
            out.println("error input");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("index.html").forward(request, response);
    }

}
