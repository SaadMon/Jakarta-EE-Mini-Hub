<%--
  Created by IntelliJ IDEA.
  User: monsa
  Date: 28/12/2026
  Time: 11:18
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
  <head>
    <title>Calculator</title>
        <style>
            * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', system-ui, sans-serif; }
            body {
                background: linear-gradient(135deg, #0f172a, #1e293b);
                color: #f8fafc;
                min-height: 100vh;
                display: flex;
                justify-content: center;
                align-items: center;
                padding: 2rem;
            }
            .card {
                background: #1e293b;
                border: 1px solid #334155;
                border-radius: 12px;
                padding: 2rem;
                width: 100%;
                max-width: 420px;
                box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
            }
            h1 { font-size: 1.5rem; margin-bottom: 1.25rem; color: #38bdf8; text-align: center; }
            .form-group { margin-bottom: 1rem; }
            label { display: block; margin-bottom: 0.4rem; font-size: 0.9rem; color: #cbd5e1; }
            input, select {
                width: 100%;
                padding: 0.7rem;
                border-radius: 8px;
                border: 1px solid #475569;
                background: #0f172a;
                color: #f8fafc;
                font-size: 1rem;
            }
            input:focus, select:focus { outline: none; border-color: #38bdf8; }
            button {
                width: 100%;
                padding: 0.8rem;
                background: #0ea5e9;
                color: #fff;
                border: none;
                border-radius: 8px;
                font-size: 1rem;
                font-weight: 600;
                cursor: pointer;
                margin-top: 0.5rem;
                transition: background 0.2s;
            }
            button:hover { background: #0284c7; }
            .back-link { display: block; text-align: center; margin-top: 1rem; color: #94a3b8; text-decoration: none; font-size: 0.9rem; }
            .back-link:hover { color: #f8fafc; }
        </style>
  </head>
 <div class="card">
     <h1>JSP Calculator</h1>
     <form action="index.jsp" method="post">
         <div class="form-group">
             <label for="calcul">Operation</label>
             <select id="calcul" name="calcul" required>
                 <option value="plus" selected>Addition (+)</option>
                 <option value="minus">Subtraction (-)</option>
                 <option value="multiply">Multiplication (×)</option>
                 <option value="division">Division (÷)</option>
             </select>
         </div>
         <div class="form-group">
             <label for="a">First Value</label>
             <input type="number" step="any" id="a" name="a" placeholder="Enter first number" required>
         </div>
         <div class="form-group">
             <label for="b">Second Value</label>
             <input type="number" step="any" id="b" name="b" placeholder="Enter second number" required>
         </div>
         <button type="submit">Calculate</button>
     </form>
     <a href="index.jsp" class="back-link">&larr; Back to Home</a>
 </div>
 </body>
</html>
