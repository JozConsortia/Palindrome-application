<%@page isErrorPage="true" contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Invalid Number</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body>
        <div class="container">
            <div class="header">
                <h1>⚠️ Invalid Number</h1>
                <p>Please check your input</p>
            </div>
            
            <div class="content" style="text-align: center;">
                <div class="alert alert-error">
                    <%
                        String errorMessage = (String) request.getAttribute("errorMessage");
                        if (errorMessage == null) {
                            errorMessage = "The entered number is not a valid 3-digit number.";
                        }
                    %>
                    <strong>❌ Error:</strong> <%= errorMessage %><br>
                    Please enter a 3-digit number between <strong>100</strong> and <strong>999</strong>.
                </div>
                
                <div class="card" style="text-align: center;">
                    <h3>💡 Tips:</h3>
                    <p>✓ Enter numbers from 100 to 999 only</p>
                    <p>✓ No letters or special characters</p>
                    <p>✓ Try numbers like: 121, 454, 888</p>
                </div>
                
                <div class="nav-links">
                    <ul>
                        <li><a href="start_session.jsp">← Try Again</a></li>
                        <li><a href="EndsessionServlet.do">🚪 Quit Game</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </body>
</html>