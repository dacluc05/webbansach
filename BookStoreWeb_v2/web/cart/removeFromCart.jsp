<%@ page import="java.util.*, model.Book" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    List<Book> cart = (List<Book>) session.getAttribute("cart");

    if (cart != null) {
        Iterator<Book> it = cart.iterator();
        while (it.hasNext()) {
            Book b = it.next();
            if (b.getId() == id) {
                it.remove();
                break;
            }
        }
        session.setAttribute("cart", cart);
    }

    response.sendRedirect("cart.jsp");
%>

