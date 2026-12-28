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
    <title>Title</title>
  </head>
  <body>

<form action="index.jsp" method="post">
    <select id="calcul" name="calcul">
      <option value="">--Please choose an option--</option>
      <option value="plus" selected>addition</option>
      <option value="minus">substraction</option>
      <option value="multiply">multiplication</option>
      <option value="division" disabled>devision</option>
    </select>
    <br/><br/>
    Enter 1st value: <input type="number" name="a" required><br><br>
    Enter 2nd value: <input type="number" name="b" required><br><br>
    <button type="submit">Calculate</button>
</form>


  </body>
</html>
