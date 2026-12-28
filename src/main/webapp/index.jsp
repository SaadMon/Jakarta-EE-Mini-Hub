<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>JSP - Hello World</title>
</head>
<body>
<h1><%= "welcome to my page!" %></h1>
<br/>

<a href="InfoPerso.jsp"> <h1> GO TO THE PAGE FOR INFOS ENTRY </h1> </a>


<%
String name = request.getParameter("nom");
if (name != null) {
    String age  = request.getParameter("age");
    String sex  = request.getParameter("sex");
    String[] langs = request.getParameterValues("lang");

    out.print("<p>Your name is : " + name + " and you are " + age + " years old, you are ");
    if ("female".equals(sex)) {
        out.print("a woman");
    } else {
        out.print("a man");
    }
    out.print(" and your languages are : ");
    if (langs != null) {
        for (String l : langs) out.print(l + " ");
    } else {
        out.print("none");
    }
    out.print("</p>");
}
%>

<br/><br/><br/>
<a href="calculator.jsp"> <h1> GO TO THE calculator </h1> </a>

<br/>
<%
String sa = request.getParameter("a");
String sb = request.getParameter("b");
String option = request.getParameter("calcul");
if(sa != null && sb != null){
    int a = Integer.parseInt(sa);
    int b = Integer.parseInt(sb);
    out.print("<p>a = " + a + ", b = " + b + "</p>");
    if("plus".equals(option))
        out.println("<p>a + b = " + (a + b) + "</p>");
    else if("minus".equals(option))
        out.println("<p>a + b = " + (a - b) + "</p>");
    else if("multiply".equals(option))
        out.println("<p>a + b = " + (a * b) + "</p>");
}else{
        out.println("<p>No values received. <a href='index.jsp'>Try again</a></p>");
}
%>







<br/>
<br/>
<br/>

<a href="hello-servlet">click to go to sevelet !</a>
</body>
</html>