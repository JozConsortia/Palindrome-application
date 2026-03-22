<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Result - Palindrome Check</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body>
        <div class="container">
            <div class="header">
                <h1>✨ Result ✨</h1>
                <p>Here's what I discovered!</p>
            </div>
            
            <div class="content">
                <%
                    String compName = pageContext.getServletContext().getInitParameter("comp_name");
                    String name = (String) session.getAttribute("name");
                    
                    if (name == null) {
                        response.sendRedirect("index.html");
                        return;
                    }
                    
                    Integer number = (Integer) request.getAttribute("number");
                    Integer reversed = (Integer) request.getAttribute("reversed");
                    String results = (String) request.getAttribute("results");
                    
                    if (number == null) {
                        response.sendRedirect("start_session.jsp");
                        return;
                    }
                    
                    boolean isPalindrome = results.equals("Palindrome");
                %>
                
                <div class="alert alert-info" style="text-align: center;">
                    <strong>Hey <%= name %>!</strong> It's <strong><%= compName %></strong> here. 
                    I've checked your number!
                </div>
                
                <div class="table-wrapper">
                    <table style="margin: 0 auto;">
                        <thead>
                            <tr>
                                <th>🔢 Original Number</th>
                                <th>🔄 Reversed Number</th>
                                <th>✨ Result</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td style="font-size: 1.3em; font-weight: bold;"><%= number %></td>
                                <td style="font-size: 1.3em; font-weight: bold;"><%= reversed %></td>
                                <td>
                                    <% if (isPalindrome) { %>
                                        <span class="badge badge-success" style="font-size: 1.1em;">🎉 PALINDROME! 🎉</span>
                                    <% } else { %>
                                        <span class="badge badge-error" style="font-size: 1.1em;">❌ NOT a Palindrome ❌</span>
                                    <% } %>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                
                <% if (isPalindrome) { %>
                    <div class="alert alert-success" style="text-align: center;">
                        🎊 <strong>Congratulations!</strong> <%= number %> reads the same forwards and backwards! 🎊<br>
                        You found a palindrome!
                    </div>
                <% } else { %>
                    <div class="alert alert-error" style="text-align: center;">
                        😅 <strong>Oh no!</strong> <%= number %> reversed is <%= reversed %>.<br>
                        That's not a palindrome. Keep trying! 😅
                    </div>
                <% } %>
                
                <div class="nav-links">
                    <ul>
                        <li><a href="start_session.jsp">🔄 Try Another Number</a></li>
                        <li><a href="EndsessionServlet.do">🚪 Quit Game</a></li>
                        <li><a href="summary.jsp">📊 View Summary</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </body>
</html>