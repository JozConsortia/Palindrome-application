package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Administrator
 */
public class StartSessionServlet extends HttpServlet {


    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        //start session
        HttpSession session = request.getSession(true);
        
        //get parameters
        String name = request.getParameter("name");
        
        //initialise session
        initialiseSession(session, name);
        
        //forward requested.
        RequestDispatcher disp = request.getRequestDispatcher("start_session.jsp");
        disp.forward(request, response);
    }

    private void initialiseSession(HttpSession session, String name) {
        Integer totalNumbersCnt = 0;
        Integer numberOfPalindromesCnt = 0;
        Integer numberOfNonPalindromesCnt = 0;
        
        session.setAttribute("name", name);
        session.setAttribute("totalNumbersCnt", totalNumbersCnt);
        session.setAttribute("numberOfPalindromesCnt", numberOfPalindromesCnt);
        session.setAttribute("numberOfNonPalindromesCnt", numberOfNonPalindromesCnt);
    }
}
