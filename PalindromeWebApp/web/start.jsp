<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Start - Palindrome Game</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body>
        <div class="container">
            <div class="header">
                <h1>🎮 Let's Get Started</h1>
                <p>Enter your name to begin the palindrome adventure!</p>
            </div>
            
            <div class="content">
                <div class="card" style="text-align: center;">
                    <h3>👋 Welcome Player!</h3>
                    <p style="margin-bottom: 20px;">I'll help you check if numbers are palindromes.</p>
                </div>
                
                <form action="StartSessionServlet.do" method="POST" style="text-align: center;">
                    <div class="form-group">
                        <label for="name" style="text-align: center;">👤 Your Name:</label>
                        <input type="text" name="name" id="name" required 
                               placeholder="Enter your name" 
                               data-tooltip="Please enter your name to start"
                               style="text-align: center; font-size: 1.1em;">
                    </div>
                    
                    <div style="text-align: center; margin-top: 30px;">
                        <button type="submit">Start Game →</button>
                    </div>
                </form>
            </div>
        </div>
    </body>
</html>