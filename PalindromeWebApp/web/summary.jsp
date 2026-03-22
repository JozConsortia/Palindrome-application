<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Summary Page</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body>
        <div class="container">
            <div class="header">
                <h1>📊 Game Summary</h1>
                <p>Your palindrome checking statistics</p>
            </div>
            
            <div class="content">
                <%
                    String compName = pageContext.getServletContext().getInitParameter("comp_name");
                    String name = (String) session.getAttribute("name");
                    
                    if (name == null) {
                        response.sendRedirect("index.html");
                        return;
                    }
                    
                    Integer totalNumbersCnt = (Integer) session.getAttribute("totalNumbersCnt");
                    Integer numberOfPalindromesCnt = (Integer) session.getAttribute("numberOfPalindromesCnt");
                    Integer numberOfNonPalindromesCnt = (Integer) session.getAttribute("numberOfNonPalindromesCnt");
                    
                    if (totalNumbersCnt == null) totalNumbersCnt = 0;
                    if (numberOfPalindromesCnt == null) numberOfPalindromesCnt = 0;
                    if (numberOfNonPalindromesCnt == null) numberOfNonPalindromesCnt = 0;
                %>
                
                <div class="card" style="text-align: center;">
                    <h3>👋 Welcome back, <%= name %>!</h3>
                    <p>It's <strong><%= compName %></strong> here.</p>
                    <p>Here's your complete game summary:</p>
                </div>
                
                <div class="table-wrapper">
                    <table style="margin: 0 auto;">
                        <thead>
                            <tr>
                                <th>📊 Total Numbers Checked</th>
                                <th>🎯 Total Palindromes</th>
                                <th>❌ Total Non-Palindromes</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td style="font-size: 1.3em; font-weight: bold;"><%= totalNumbersCnt %></td>
                                <td style="font-size: 1.3em; font-weight: bold; color: #4caf50;"><%= numberOfPalindromesCnt %></td>
                                <td style="font-size: 1.3em; font-weight: bold; color: #f44336;"><%= numberOfNonPalindromesCnt %></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                
                <% if (totalNumbersCnt > 0) { %>
                    <div class="card" style="text-align: center;">
                        <h3>🎯 Success Rate</h3>
                        <%
                            double successRate = (numberOfPalindromesCnt * 100.0) / totalNumbersCnt;
                            String performanceMessage = "";
                            if (successRate >= 80) {
                                performanceMessage = "🏆 Excellent! You're a palindrome master! 🏆";
                            } else if (successRate >= 50) {
                                performanceMessage = "👍 Good job! Keep practicing! 👍";
                            } else if (successRate >= 20) {
                                performanceMessage = "📚 You're getting there! Try more numbers! 📚";
                            } else {
                                performanceMessage = "💪 Keep trying! You'll find more palindromes! 💪";
                            }
                        %>
                        <div class="number"><%= String.format("%.1f", successRate) %>%</div>
                        <p><%= performanceMessage %></p>
                        <p style="margin-top: 10px; font-size: 0.9em;">
                            You've found <%= numberOfPalindromesCnt %> palindrome(s) out of <%= totalNumbersCnt %> numbers!
                        </p>
                    </div>
                <% } else { %>
                    <div class="alert alert-info" style="text-align: center;">
                        📝 You haven't checked any numbers yet!<br>
                        Click below to start playing!
                    </div>
                <% } %>
                
                <div class="nav-links">
                    <ul>
                        <li><a href="start_session.jsp">🎮 Play Again</a></li>
                        <li><a href="EndsessionServlet.do">🚪 Quit Game</a></li>
                        <li><a href="summary.jsp">🔄 Refresh Summary</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </body>
</html>