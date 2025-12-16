<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.Book, dao.BookDAO, model.User" %>

<%
    // 1. Kiểm tra Login
    User user = (User) session.getAttribute("user");
    String ajaxMode = request.getParameter("ajax");

    if (user == null) {
        if ("true".equals(ajaxMode)) {
            out.print("login_required");
            return;
        }
        response.sendRedirect(request.getContextPath() + "/account/login.jsp?msg=login_required");
        return;
    }

    // 2. Lấy dữ liệu
    try {
        int id = Integer.parseInt(request.getParameter("id"));
        
        // KIỂM TRA TỒN KHO NGAY LẬP TỨC
        BookDAO dao = new BookDAO();
        Book bookFromDB = dao.getBookById(id);
        int stockAvailable = (bookFromDB != null) ? bookFromDB.getQuantity() : 0; // getQuantity() là tồn kho

        // 🛑 NẾU HẾT HÀNG -> CHẶN LUÔN
        if (stockAvailable <= 0) {
            if ("true".equals(ajaxMode)) {
                out.print("error_stock:0");
                return;
            }
            session.setAttribute("cartError", "Sản phẩm này đã hết hàng!");
            String referer = request.getHeader("Referer");
            response.sendRedirect(referer != null ? referer : request.getContextPath() + "/index.jsp");
            return;
        }

        // ... (Các đoạn code lấy param khác giữ nguyên) ...
        String title = request.getParameter("title");
        double price = Double.parseDouble(request.getParameter("price"));
        String author = request.getParameter("author");
        String image = request.getParameter("image");
        int quantityToAdd = Integer.parseInt(request.getParameter("quantity"));

        List<Book> cart = (List<Book>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();

        boolean found = false;
        for (Book b : cart) {
            if (b.getId() == id) {
                int newQty = b.getQuantity() + quantityToAdd;
                // Kiểm tra nếu mua quá tồn kho
                if (newQty > stockAvailable) {
                    if ("true".equals(ajaxMode)) {
                        out.print("error_stock:" + stockAvailable);
                        return;
                    }
                    session.setAttribute("cartError", "Kho chỉ còn " + stockAvailable + " cuốn!");
                    response.sendRedirect(request.getContextPath() + "/index.jsp");
                    return;
                }
                b.setQuantity(newQty);
                found = true;
                break;
            }
        }

        if (!found) {
            if (quantityToAdd > stockAvailable) {
                if ("true".equals(ajaxMode)) {
                    out.print("error_stock:" + stockAvailable);
                    return;
                }
                return;
            }
            Book newBook = new Book();
            newBook.setId(id);
            newBook.setTitle(title);
            newBook.setPrice(price);
            newBook.setAuthor(author);
            newBook.setImage(image);
            newBook.setQuantity(quantityToAdd); // Chỉ lưu số lượng mua
            cart.add(newBook);
        }

        session.setAttribute("cart", cart);

        if ("true".equals(ajaxMode)) {
            out.print("success");
        } else {
            session.setAttribute("cartSuccess", "Đã thêm thành công!");
            String referer = request.getHeader("Referer");
            response.sendRedirect(referer != null ? referer : request.getContextPath() + "/index.jsp");
        }

    } catch (Exception e) {
        if ("true".equals(ajaxMode)) out.print("error: " + e.getMessage());
        e.printStackTrace();
    }
%>