package controller;

import dao.OrderDAO;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Book;
import model.Order;
import model.User;

@WebServlet(name = "OrderController", urlPatterns = {"/cart-buy"})
public class OrderController extends HttpServlet {

    // XỬ LÝ ĐẶT HÀNG (POST)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        // Kiểm tra login
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/account/login.jsp");
            return;
        }

        // 1. Xác định loại hành động: Mua ngay hay Mua từ giỏ
        String action = request.getParameter("action");
        List<Book> orderItems = new ArrayList<>();

        if ("buyNow".equals(action)) {
            // --- TRƯỜNG HỢP MUA NGAY ---
            Book buyNowItem = (Book) session.getAttribute("buyNowItem");
            if (buyNowItem != null) {
                orderItems.add(buyNowItem); // Tạo danh sách chỉ có 1 món
            }
        } else {
            // --- TRƯỜNG HỢP MUA TỪ GIỎ HÀNG ---
            List<Book> cart = (List<Book>) session.getAttribute("cart");
            if (cart != null) {
                orderItems.addAll(cart);
            }
        }

        // Kiểm tra nếu không có sản phẩm nào để mua
        if (orderItems.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        // 2. Lấy thông tin người nhận
        String fullname = request.getParameter("fullname");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        
        // 3. Tính tổng tiền
        double totalMoney = 0;
        for (Book b : orderItems) {
            totalMoney += b.getPrice() * b.getQuantity();
        }

        // 4. Tạo đối tượng Order
        Order order = new Order();
        order.setUserId(user.getId());
        order.setFullname(fullname);
        order.setPhone(phone);
        order.setAddress(address);
        order.setTotalMoney(totalMoney);

        // 5. Gọi DAO lưu vào Database
        OrderDAO dao = new OrderDAO();
        boolean success = dao.createOrder(order, orderItems);

        if (success) {
            // Nếu mua từ giỏ hàng -> Xóa giỏ hàng
            if (!"buyNow".equals(action)) {
                session.removeAttribute("cart");
            }
            // Nếu mua ngay -> Xóa session tạm
            if ("buyNow".equals(action)) {
                session.removeAttribute("buyNowItem");
            }
            
            // Chuyển hướng sang trang danh sách đơn hàng
            response.sendRedirect(request.getContextPath() + "/account/myOrders.jsp");
        } else {
            response.sendRedirect(request.getContextPath() + "/cart/cart.jsp?error=fail");
        }
    }

    // XỬ LÝ HỦY ĐƠN (GET) - (Giữ nguyên như cũ)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("cancel".equals(action)) {
            String idStr = request.getParameter("id");
            if (idStr != null) {
                try {
                    int orderId = Integer.parseInt(idStr);
                    OrderDAO dao = new OrderDAO();
                    dao.cancelOrder(orderId);
                    response.sendRedirect(request.getContextPath() + "/account/myOrders.jsp");
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}