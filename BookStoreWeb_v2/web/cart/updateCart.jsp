<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.Book, dao.BookDAO" %>
<%
    // Lấy tham số từ request
    String idStr = request.getParameter("id");
    String qtyStr = request.getParameter("quantity");
    
    if (idStr != null && qtyStr != null) {
        try {
            int bookId = Integer.parseInt(idStr);
            int newQuantity = Integer.parseInt(qtyStr);
            
            // Validate số lượng tối thiểu
            if (newQuantity < 1) newQuantity = 1;
            
            // Kiểm tra số lượng tồn kho
            BookDAO bookDAO = new BookDAO();
            Book bookInDB = bookDAO.getBookById(bookId);
            
            if (bookInDB != null && bookInDB.getStock() != null) {
                if (newQuantity > bookInDB.getStock()) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    out.print("error: not enough stock");
                    return;
                }
            }
            
            // Lấy giỏ hàng từ session
            List<Book> cart = (List<Book>) session.getAttribute("cart");
            
            if (cart != null) {
                // Tìm và cập nhật số lượng sách trong giỏ hàng
                for (Book book : cart) {
                    if (book.getId() == bookId) {
                        book.setQuantity(newQuantity);
                        break;
                    }
                }
                
                // Lưu lại giỏ hàng đã cập nhật vào session
                session.setAttribute("cart", cart);
                
                // Trả về response thành công
                response.setStatus(HttpServletResponse.SC_OK);
                out.print("success");
            }
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print("error: invalid parameters");
        }
    } else {
        response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
        out.print("error: missing parameters");
    }
%>