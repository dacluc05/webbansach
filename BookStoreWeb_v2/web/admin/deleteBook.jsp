<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");
%>

<%@ page import="dao.BookDAO" %>
<%
    String idStr = request.getParameter("id");
    if (idStr != null) {
        BookDAO dao = new BookDAO();
        boolean ok = dao.deleteBook(Integer.parseInt(idStr));
        if (ok) {
            response.sendRedirect("dashboard.jsp");
        } else {
            out.print("<div class='alert alert-danger text-center'>❌ Xóa sách thất bại!</div>");
        }
    }
%>
