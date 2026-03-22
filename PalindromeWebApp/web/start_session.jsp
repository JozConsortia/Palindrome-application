<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Play - Palindrome Game</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body>
        <div class="container">
            <div class="header">
                <h1>🔢 Check a Number</h1>
                <p>Enter a 3-digit number to test if it's a palindrome</p>
            </div>
            
            <div class="content">
                <%
                    String compName = pageContext.getServletContext().getInitParameter("comp_name");
                    String name = (String) session.getAttribute("name");
                    
                    if (name == null) {
                        response.sendRedirect("index.html");
                        return;
                    }
                %>
                
                <div class="alert alert-info" style="text-align: center;">
                    <strong>✨ Hi <%= name %>!</strong> I'm <strong><%= compName %></strong>, your palindrome assistant.<br>
                    Enter a 3-digit number below and I'll check if it's a palindrome!
                </div>
                
                <form action="PalindromeServlet.do" method="POST" style="text-align: center;">
                    <div class="form-group">
                        <label for="number" style="text-align: center;">🔢 Enter a 3-digit number:</label>
                        <input type="number" name="number" id="number" required 
                               min="100" max="999" 
                               placeholder="e.g., 121"
                               style="text-align: center; font-size: 1.2em; font-weight: bold;">
                        <div style="text-align: center; margin-top: 8px;">
                            <small style="color: #666;">💡 Numbers from 100 to 999 only</small>
                        </div>
                    </div>
                    
                    <div style="text-align: center; margin-top: 30px;">
                        <button type="submit">Check Palindrome →</button>
                    </div>
                </form>
                
                <div class="nav-links">
                    <ul>
                        <li><a href="EndsessionServlet.do">🚪 Quit Game</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </body>
</html>