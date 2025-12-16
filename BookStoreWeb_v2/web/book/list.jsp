<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, model.Book" %>

<h2>Danh sách sách</h2>
<table border="1" cellpadding="5">
  <tr><th>ID</th><th>Tên sách</th><th>Tác giả</th><th>Giá</th></tr>
  <%
    List<Book> books = (List<Book>) request.getAttribute("books");
    if (books != null) {
      for (Book b : books) {
  %>
        <tr>
          <td><%= b.getId() %></td>
          <td><%= b.getTitle() %></td>
          <td><%= b.getAuthor() %></td>
          <td><%= b.getPrice() %></td>
        </tr>
  <%
      }
    }
  %>
</table>

