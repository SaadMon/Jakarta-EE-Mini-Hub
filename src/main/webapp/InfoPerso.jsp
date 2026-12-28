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
    <title>infos</title>
  </head>
  <body>
  <form action="index.jsp" method="POST">
  <label> Name : </label> <input type="text" name="nom"/>
  <br/>
  <label> Age : </label> <input type="number" name="age" value=""/>
  <br/>
  <label>Sexe :</label>

  <input type="radio" id="homme" name="sex" value="homme" />
  <label for="homme">Homme</label>

  <input type="radio" id="femme" name="sex" value="femme" />
  <label for="femme">Femme</label>
  <br/>
  <label> language : </label> <input type="checkbox" name="lang" value="java"/> java
   <input type="checkbox" name="lang" value="php"/> php
  <input type="checkbox" name="lang" value="python"/> python
   <input type="checkbox" name="lang" value="rust"/>rust

       <br/><br/>

  <button type="submit"> send </button>
  <button type="reset"> reset fields </button>


  </form>
  </body>
</html>
