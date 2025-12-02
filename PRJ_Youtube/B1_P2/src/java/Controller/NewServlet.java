/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 *
 * @author DELL
 */
@WebServlet(name = "NewServlet", urlPatterns = {"/NewServlet"})
public class NewServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet NewServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet NewServlet at " + request.getContextPath() + "</h1>");
            String name = "Le Nguyen Quoc Khanh";
            out.println("<h2 style = 'color: red'>Hello world, I'm " + name + "</h2>");
            SimpleDateFormat dmy = new SimpleDateFormat("dd/MM/yyyy hh:mm");
            Date date = new Date();
            out.println("current date: " + dmy.format(date).toString());
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        //processRequest(request, response);
        //response.sendRedirect("https://www.youtube.com/watch?v=F4OC5kTyFaQ&list=PLD8zSU7U1L2HJR6ti3WflVvEqBHRAro2h&index=2");
        response.sendRedirect("index.html");
        //request.getRequestDispatcher("index.html").forward(request, response);
        
        /*
        String number = request.getParameter("number");
        String name = request.getParameter("name");
        PrintWriter out = response.getWriter();
        try{
            int n = Integer.parseInt(number);
          
            if(n % 2 == 0)out.write("even number");
            else out.write("odd number");
        }catch(NumberFormatException e){
           out.write("error input");
        }
        
        out.println("name: " + name);
        */
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        //processRequest(request, response);
        String widthRaw = request.getParameter("width");
        String lengthRaw = request.getParameter("length");
        double witdh, lenght;
        PrintWriter out = response.getWriter();
        try{
            witdh = Double.parseDouble(widthRaw);
            lenght = Double.parseDouble(lengthRaw);
            double result = calculate(witdh, lenght);
            out.println("Area: " + result);
        }catch(Exception e){
            out.println("error input");
        }
        
    }
    private double calculate(double width, double length){
        return width * length;
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
