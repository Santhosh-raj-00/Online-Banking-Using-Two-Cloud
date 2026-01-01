/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import static java.lang.System.out;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author ISI-7
 */
public class Login extends HttpServlet {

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
        String s1,s3,s4;
         
          
    String s2 = NewClass.encrypt(request.getParameter("name").trim());
        String p =NewClass.encrypt( request.getParameter("pwd").trim());
        String c = request.getParameter("type");
        String bb=NewClass.encrypt("Admin");
        HttpSession session = request.getSession();
        session.setAttribute("logname", NewClass.decrypt((s2)));
        try {
            if (c.equals("user")) {
                try
		{
		
                Class.forName("com.mysql.jdbc.Driver").newInstance();
                Connection con = (Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/ebank", "root", "");
                
                String sa="select * from info where username='"+s2+"' and password='"+p+"'";
                PreparedStatement pr=con.prepareStatement(sa);
		ResultSet rs=pr.executeQuery();
                
		if(rs.next()){
                     s1=rs.getString(1);
                   String name=NewClass.decrypt(rs.getString(2))+" "+NewClass.decrypt(rs.getString(3))+" "+NewClass.decrypt(rs.getString(4));
                    session.setAttribute("uname",NewClass.decrypt(rs.getString(5)));
                    session.setAttribute("uid", s1);
                                      
                             RequestDispatcher rd=request.getRequestDispatcher("welcome.jsp");
                             response.sendRedirect("welcome.jsp?name="+name);
                           
            rd.forward(request, response);  
                    }
           else
                    {
                      
			RequestDispatcher rd=request.getRequestDispatcher("Login.jsp");	
			request.setAttribute("msg","Please enter valid user name and password" );
			rd.forward(request, response);
		
		
                                        }
                }
		catch(Exception e)
		{
			System.out.println(e);
		}
        
            
            
            }
            else if (s2.equals(bb) && p.equals(bb) && c.equals("admin")) {
                      RequestDispatcher rd = request.getRequestDispatcher("Welcomeadmin.jsp");
                rd.forward(request, response);

            }
          
            else {
                RequestDispatcher rd = request.getRequestDispatcher("Login.jsp");
                request.setAttribute("msg", "INVALID ! Either Username or Password");
                rd.forward(request, response);
            }
            



        } catch (Exception e) {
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
            Logger.getLogger(Login.class.getName()).log(Level.SEVERE, null, ex);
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
            Logger.getLogger(Login.class.getName()).log(Level.SEVERE, null, ex);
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
