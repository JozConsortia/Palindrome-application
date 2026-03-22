package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import za.ac.tut.model.bl.PalindromeCheckSbLocal;
import za.ac.tut.model.bl.NumberException;

public class PalindromeServlet extends HttpServlet {

    @EJB 
    PalindromeCheckSbLocal cl;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        
        // Check if session exists
        if (session == null || session.getAttribute("name") == null) {
            response.sendRedirect("index.html");
            return;
        }
        
        try {
            // Get parameter
            String numberParam = request.getParameter("number");
            Integer number = Integer.parseInt(numberParam);
            
            // Perform operations
            String results = cl.resultsCheck(number);
            Integer reversed = cl.reverseedNumber(number);
            
            // Update session
            updateSession(session, number, results);
            
            // Set request attributes
            request.setAttribute("number", number);
            request.setAttribute("reversed", reversed);
            request.setAttribute("results", results);
            
            // Forward to outcome page
            RequestDispatcher disp = request.getRequestDispatcher("outcome.jsp");
            disp.forward(request, response);
            
        } catch (NumberException e) {
            // Handle business logic exception (invalid number)
            request.setAttribute("errorMessage", e.getMessage());
            RequestDispatcher disp = request.getRequestDispatcher("number_not_valid.jsp");
            disp.forward(request, response);
        } catch (NumberFormatException e) {
            // Handle invalid number format
            request.setAttribute("errorMessage", "Please enter a valid number");
            RequestDispatcher disp = request.getRequestDispatcher("number_not_valid.jsp");
            disp.forward(request, response);
        }
    }

    private void updateSession(HttpSession session, Integer number, String results) {
        // Initialize session attributes if they don't exist
        Integer totalNumbersCnt = (Integer) session.getAttribute("totalNumbersCnt");
        Integer numberOfPalindromesCnt = (Integer) session.getAttribute("numberOfPalindromesCnt");
        Integer numberOfNonPalindromesCnt = (Integer) session.getAttribute("numberOfNonPalindromesCnt");
        
        // Initialize if null
        if (totalNumbersCnt == null) totalNumbersCnt = 0;
        if (numberOfPalindromesCnt == null) numberOfPalindromesCnt = 0;
        if (numberOfNonPalindromesCnt == null) numberOfNonPalindromesCnt = 0;
        
        // Update counters
        if (results.equals("Palindrome")) {
            numberOfPalindromesCnt++;
        } else {
            numberOfNonPalindromesCnt++;
        }
        
        totalNumbersCnt++;
        
        // Save to session
        session.setAttribute("totalNumbersCnt", totalNumbersCnt);
        session.setAttribute("numberOfPalindromesCnt", numberOfPalindromesCnt);
        session.setAttribute("numberOfNonPalindromesCnt", numberOfNonPalindromesCnt);
    }
}