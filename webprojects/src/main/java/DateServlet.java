

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;



//@WebServlet("/DateServlet")
public class DateServlet extends HttpServlet {
		protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 PrintWriter out= response.getWriter();
		 out.println("Date and Time:"+new java.util.Date());
	}

	

}
