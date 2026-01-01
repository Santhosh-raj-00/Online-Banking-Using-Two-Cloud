/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Random;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author ISI
 */
@WebServlet(urlPatterns = {"/NewUser"})
public class NewUser extends HttpServlet {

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
            throws ServletException, IOException, Exception {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession();
      String fname = NewClass.encrypt(request.getParameter("fname"));
           String mname = NewClass.encrypt(request.getParameter("mname"));
              String lname = NewClass.encrypt(request.getParameter("lname"));
                String sa = request.getParameter("sa"); 
        String username =NewClass.encrypt( request.getParameter("uname"));
        String password = NewClass.encrypt(request.getParameter("pwd"));
        String gender = (request.getParameter("gender"));
        String mno = NewClass.encrypt(request.getParameter("mno"));
     
        String nation = (request.getParameter("country"));
        String email = NewClass.encrypt(request.getParameter("email"));
           String ano = NewClass.encrypt(request.getParameter("ano"));
              String nname = (request.getParameter("nname"));
                 String fd = NewClass.encrypt(request.getParameter("ft"));
       
       Random rand = new Random();
             int  n = rand.nextInt(999999999) + 1;
             int n1=rand.nextInt(99)+1;
                 String idTemp=(String.valueOf(n));
                  String idTemp1=(String.valueOf(n1));
                 int rid=n;
                 String accno =idTemp;
                 String otp=idTemp1;
                 double amount=0;
session.setAttribute("name",username);


        try {

   
            Class.forName("com.mysql.jdbc.Driver").newInstance();
            Connection con = (Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/ebank", "root", "");
  
            String sql = "insert into info(fname,mname,lname,username,password,accno,amount,otp,email,mno,fd) values('"+fname+"','"+mname+"' , '"+lname+"', '"+username+"','"+password+"','"+ano+"','"+amount+"','"+otp+"','"+email+"','"+mno+"','"+fd+"')";
                 
            System.out.println(sql);
            PreparedStatement ps = con.prepareStatement(sql);
               ps.executeUpdate();
                String sql1 = "insert into deposit values('"+fname+"','"+username+"','"+ano+"','"+amount+"')";
                 PreparedStatement ps1 = con.prepareStatement(sql1);
               ps1.executeUpdate();
               
                con.close();
                ps.close();     ps1.close();
            request.setAttribute("msg1", "Registered Successfully! Account number: "+NewClass.decrypt(ano)+" "+"and OTP : "+otp+"");
                RequestDispatcher rd = request.getRequestDispatcher("register.jsp");
                
                  con = (Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/ebankserver2", "root", "");
  
                sql = "insert into info(gender,nname,nation,sa) values('"+gender+"','"+nname+"','"+nation+"','"+sa+"')";
             ps = con.prepareStatement(sql);
               ps.executeUpdate();
               con.close();

                rd.forward(request, response);

           
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println(e);
        } finally {
            out.close();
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
        try {
            processRequest(request, response);
        } catch (Exception ex) {
            Logger.getLogger(NewUser.class.getName()).log(Level.SEVERE, null, ex);
        }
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
        try {
            processRequest(request, response);
        } catch (Exception ex) {
            Logger.getLogger(NewUser.class.getName()).log(Level.SEVERE, null, ex);
        }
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
