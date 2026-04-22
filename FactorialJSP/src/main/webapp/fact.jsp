<%@page import="java.util.InputMismatchException"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" errorPage="error.jsp"%>
<%
	String name = request.getParameter("name");
	int number = Integer.parseInt(request.getParameter("number"));
	if(number < 0){
		throw new InputMismatchException("Don't Enter Negative Number...");
	}
	int fact = getFact(number);
%>
<%!
	public static int getFact(int number) {
		if(number == 0 || number ==1) {
			return 1;
		}else {
			return number * getFact(number - 1);
		}
	}
%>
<h1>Hello <%=name %> Factorial is <%=fact %></h1>