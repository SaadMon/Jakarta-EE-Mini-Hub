<%--
  Created by IntelliJ IDEA.
  User: monsa
  Date: 28/12/2026
  Time: 10:43
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
  <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>Personal Info</title>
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
              max-width: 460px;
              box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
          }
          h1 { font-size: 1.5rem; margin-bottom: 1.25rem; color: #38bdf8; text-align: center; }
          .form-group { margin-bottom: 1.1rem; }
          label.field-label { display: block; margin-bottom: 0.4rem; font-size: 0.9rem; color: #cbd5e1; font-weight: 500; }
          input[type="text"], input[type="number"] {
              width: 100%;
              padding: 0.7rem;
              border-radius: 8px;
              border: 1px solid #475569;
              background: #0f172a;
              color: #f8fafc;
              font-size: 1rem;
          }
          input:focus { outline: none; border-color: #38bdf8; }
          .options-row { display: flex; flex-wrap: wrap; gap: 0.75rem; margin-top: 0.25rem; }
          .option-pill {
              display: flex;
              align-items: center;
              gap: 0.4rem;
              background: #0f172a;
              border: 1px solid #334155;
              padding: 0.45rem 0.8rem;
              border-radius: 8px;
              cursor: pointer;
              font-size: 0.9rem;
          }
          .btn-group { display: flex; gap: 0.75rem; margin-top: 1.25rem; }
          button {
              flex: 1;
              padding: 0.75rem;
              border: none;
              border-radius: 8px;
              font-size: 0.95rem;
              font-weight: 600;
              cursor: pointer;
              transition: background 0.2s;
          }
          button[type="submit"] { background: #0ea5e9; color: #fff; }
          button[type="submit"]:hover { background: #0284c7; }
          button[type="reset"] { background: #334155; color: #e2e8f0; }
          button[type="reset"]:hover { background: #475569; }
          .back-link { display: block; text-align: center; margin-top: 1rem; color: #94a3b8; text-decoration: none; font-size: 0.9rem; }
          .back-link:hover { color: #f8fafc; }
      </style>
  </head>
  <body>
  <div class="card">
      <h1>Personal Information</h1>
      <form action="index.jsp" method="POST">
          <div class="form-group">
              <label class="field-label" for="nom">Full Name</label>
              <input type="text" id="nom" name="nom" placeholder="e.g. ahmed alami" required />
          </div>
          <div class="form-group">
              <label class="field-label" for="age">Age</label>
              <input type="number" id="age" name="age" min="1" max="120" placeholder="Enter your age" required />
          </div>
          <div class="form-group">
              <label class="field-label">Gender</label>
              <div class="options-row">
                  <label class="option-pill"><input type="radio" name="sex" value="homme" required /> Homme</label>
                  <label class="option-pill"><input type="radio" name="sex" value="femme" /> Femme</label>
              </div>
          </div>
          <div class="form-group">
              <label class="field-label">Programming Languages</label>
              <div class="options-row">
                  <label class="option-pill"><input type="checkbox" name="lang" value="Java" /> Java</label>
                  <label class="option-pill"><input type="checkbox" name="lang" value="PHP" /> PHP</label>
                  <label class="option-pill"><input type="checkbox" name="lang" value="Python" /> Python</label>
                  <label class="option-pill"><input type="checkbox" name="lang" value="Rust" /> Rust</label>
              </div>
          </div>
          <div class="btn-group">
              <button type="submit">Send</button>
              <button type="reset">Reset</button>
          </div>
      </form>
      <a href="index.jsp" class="back-link">&larr; Back to Home</a>
  </div>
  </body>
</html>
