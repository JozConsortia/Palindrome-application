<%@page isErrorPage="true" contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Page Not Found</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body>
        <div class="container">
            <div class="header">
                <h1>🔍 404 - Page Not Found</h1>
                <p>Oops! Something went wrong</p>
            </div>
            
            <div class="content" style="text-align: center;">
                <div class="alert alert-error">
                    <strong>😕 Oops!</strong> The requested resource could not be found.<br>
                    Please check the URL or go back to the home page.
                </div>
                
                <div class="card" style="text-align: center;">
                    <h3>🔗 Quick Links:</h3>
                    <p>• <a href="index.html" style="color: #667eea;">Return to Home Page</a></p>
                    <p>• <a href="start.jsp" style="color: #667eea;">Start New Game</a></p>
                </div>
                
                <div class="nav-links">
                    <ul>
                        <li><a href="index.html">🏠 Return to Home</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </body>
</html>