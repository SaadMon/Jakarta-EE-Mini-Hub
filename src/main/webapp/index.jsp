<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>Jakarta EE Mini-Hub</title>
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
          .container { width: 100%; max-width: 720px; }
          h1 { text-align: center; margin-bottom: 1.5rem; font-size: 2rem; color: #38bdf8; }
          .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 1.25rem; margin-bottom: 1.5rem; }
          .card {
              background: #1e293b;
              border: 1px solid #334155;
              border-radius: 12px;
              padding: 1.5rem;
              box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
          }
          .card h2 { font-size: 1.2rem; margin-bottom: 0.75rem; color: #e2e8f0; }
          .btn {
              display: inline-block;
              width: 100%;
              text-align: center;
              padding: 0.75rem 1rem;
              background: #0ea5e9;
              color: #fff;
              text-decoration: none;
              border-radius: 8px;
              font-weight: 600;
              margin-top: 0.75rem;
              transition: background 0.2s;
          }
          .btn:hover { background: #0284c7; }
          .btn-secondary { background: #334155; }
          .btn-secondary:hover { background: #475569; }
          .result-box {
              background: #0f172a;
              border-left: 4px solid #38bdf8;
              padding: 0.85rem 1rem;
              border-radius: 6px;
              margin-top: 0.75rem;
              font-size: 0.95rem;
              line-height: 1.5;
          }
          .error { border-left-color: #ef4444; color: #fca5a5; }
          .badge {
              display: inline-block;
              background: #0369a1;
              color: #e0f2fe;
              padding: 0.2rem 0.55rem;
              border-radius: 999px;
              font-size: 0.8rem;
              margin: 0.2rem 0.2rem 0 0;
          }
      </style>

</head>
<body>
<div class="container">
    <h1>Welcome to My JSP Hub</h1>

    <div class="grid">
        <!-- Personal Info Card -->
        <div class="card">
            <h2>Personal Profile</h2>
            <p style="color: #94a3b8; font-size: 0.9rem;">Enter your details and programming languages.</p>
            <a href="InfoPerso.jsp" class="btn">Open Info Form</a>

            <%
                String name = request.getParameter("nom");
                if (name != null && !name.trim().isEmpty()) {
                    String age = request.getParameter("age");
                    String sex = request.getParameter("sex");
                    String[] langs = request.getParameterValues("lang");
            %>
                <div class="result-box">
                    <strong><%= name %></strong> (<%= (age != null && !age.isEmpty()) ? age + " yrs" : "Age N/A" %>)<br>
                    Gender: <%= "femme".equals(sex) ? "Woman" : ("homme".equals(sex) ? "Man" : "Not specified") %><br>
                    Languages:
                    <% if (langs != null) {
                        for (String l : langs) { %>
                            <span class="badge"><%= l %></span>
                        <% }
                    } else { %>
                        <span>None</span>
                    <% } %>
                </div>
            <% } %>
        </div>

        <!-- Calculator Card -->
        <div class="card">
            <h2>Quick Calculator</h2>
            <p style="color: #94a3b8; font-size: 0.9rem;">Perform arithmetic operations server-side.</p>
            <a href="calculator.jsp" class="btn">Open Calculator</a>

            <%
                String sa = request.getParameter("a");
                String sb = request.getParameter("b");
                String option = request.getParameter("calcul");
                if (sa != null && sb != null && !sa.isEmpty() && !sb.isEmpty()) {
                    try {
                        double a = Double.parseDouble(sa);
                        double b = Double.parseDouble(sb);
                        String expr = "";
                        boolean isError = false;

                        if ("plus".equals(option)) expr = a + " + " + b + " = " + (a + b);
                        else if ("minus".equals(option)) expr = a + " - " + b + " = " + (a - b);
                        else if ("multiply".equals(option)) expr = a + " × " + b + " = " + (a * b);
                        else if ("division".equals(option)) {
                            if (b == 0) { expr = "Cannot divide by zero."; isError = true; }
                            else expr = a + " ÷ " + b + " = " + (a / b);
                        } else {
                            expr = "Please select a valid operation.";
                            isError = true;
                        }
            %>
                <div class="result-box <%= isError ? "error" : "" %>">
                    <strong>Result:</strong> <%= expr %>
                </div>
            <%      } catch (NumberFormatException e) { %>
                <div class="result-box error">Invalid number format.</div>
            <%      }
                } %>
        </div>
    </div>

    <div class="card" style="text-align: center;">
        <a href="hello-servlet" class="btn btn-secondary" style="max-width: 280px; margin-top: 0;">Go to Hello Servlet &rarr;</a>
    </div>
</div>
</body>
</html>