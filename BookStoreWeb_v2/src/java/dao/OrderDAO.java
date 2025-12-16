package dao;

import java.sql.*;
import java.util.*;
import model.Book;
import model.Order;
import model.OrderDetail;

public class OrderDAO {

    // 1. Lưu đơn hàng (Đã có từ trước)
    public boolean createOrder(Order order, List<Book> cart) {
        Connection conn = DBConnect.getConnection();
        boolean result = false;
        PreparedStatement psOrder = null;
        PreparedStatement psDetail = null;
        PreparedStatement psStock = null;

        try {
            conn.setAutoCommit(false); 

            // Tạo đơn hàng
            String sqlOrder = "INSERT INTO orders (user_id, fullname, phone, address, total_money, status) VALUES (?, ?, ?, ?, ?, ?)";
            psOrder = conn.prepareStatement(sqlOrder, Statement.RETURN_GENERATED_KEYS);
            psOrder.setInt(1, order.getUserId());
            psOrder.setString(2, order.getFullname());
            psOrder.setString(3, order.getPhone());
            psOrder.setString(4, order.getAddress());
            psOrder.setDouble(5, order.getTotalMoney());
            psOrder.setString(6, "Đang xử lý");
            
            if (psOrder.executeUpdate() > 0) {
                ResultSet rsKey = psOrder.getGeneratedKeys();
                int orderId = 0;
                if (rsKey.next()) orderId = rsKey.getInt(1);

                String sqlDetail = "INSERT INTO order_details (order_id, book_id, price, quantity) VALUES (?, ?, ?, ?)";
                psDetail = conn.prepareStatement(sqlDetail);

                String sqlUpdateStock = "UPDATE books SET quantity = quantity - ? WHERE id = ?";
                psStock = conn.prepareStatement(sqlUpdateStock);

                for (Book b : cart) {
                    // Lưu chi tiết
                    psDetail.setInt(1, orderId);
                    psDetail.setInt(2, b.getId());
                    psDetail.setDouble(3, b.getPrice());
                    psDetail.setInt(4, b.getQuantity());
                    psDetail.addBatch();

                    // Trừ kho
                    psStock.setInt(1, b.getQuantity());
                    psStock.setInt(2, b.getId());
                    psStock.addBatch();
                }

                psDetail.executeBatch();
                psStock.executeBatch();
                
                conn.commit();
                result = true;
            }
        } catch (Exception e) {
            try { conn.rollback(); } catch (SQLException ex) {}
            e.printStackTrace();
        } finally {
            try { if(conn!=null) conn.close(); } catch (Exception e) {}
        }
        return result;
    }

    // 2. Lấy danh sách đơn hàng
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date DESC";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setUserId(rs.getInt("user_id"));
                o.setFullname(rs.getString("fullname"));
                o.setPhone(rs.getString("phone"));
                o.setAddress(rs.getString("address"));
                o.setTotalMoney(rs.getDouble("total_money"));
                o.setOrderDate(rs.getTimestamp("order_date"));
                o.setStatus(rs.getString("status"));
                list.add(o);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 3. Lấy chi tiết đơn hàng
    public List<OrderDetail> getOrderDetailsById(int orderId) {
        List<OrderDetail> list = new ArrayList<>();
        String sql = "SELECT d.*, b.title, b.image FROM order_details d JOIN books b ON d.book_id = b.id WHERE d.order_id = ?";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                OrderDetail d = new OrderDetail();
                d.setId(rs.getInt("id"));
                d.setOrderId(rs.getInt("order_id"));
                d.setBookId(rs.getInt("book_id"));
                d.setPrice(rs.getDouble("price"));
                d.setQuantity(rs.getInt("quantity"));
                d.setBookTitle(rs.getString("title"));
                d.setBookImage(rs.getString("image"));
                list.add(d);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 4. 👇 HÀM MỚI: Hủy đơn hàng & Hoàn kho 👇
    public boolean cancelOrder(int orderId) {
        Connection conn = DBConnect.getConnection();
        try {
            conn.setAutoCommit(false);

            // Bước 1: Cập nhật trạng thái thành "Đã hủy" (Chỉ áp dụng cho đơn "Đang xử lý")
            String sqlUpdateOrder = "UPDATE orders SET status = 'Đã hủy' WHERE id = ? AND status = 'Đang xử lý'";
            PreparedStatement psOrder = conn.prepareStatement(sqlUpdateOrder);
            psOrder.setInt(1, orderId);
            
            int rowsAffected = psOrder.executeUpdate();
            
            // Nếu không có dòng nào được update (do đơn không tồn tại hoặc đã bị hủy/giao hàng rồi)
            if (rowsAffected == 0) {
                conn.rollback();
                return false; 
            }

            // Bước 2: Lấy danh sách sách đã mua trong đơn này để hoàn kho
            String sqlGetDetail = "SELECT book_id, quantity FROM order_details WHERE order_id = ?";
            PreparedStatement psDetail = conn.prepareStatement(sqlGetDetail);
            psDetail.setInt(1, orderId);
            ResultSet rs = psDetail.executeQuery();

            // Bước 3: Cộng lại số lượng vào kho
            String sqlRestoreStock = "UPDATE books SET quantity = quantity + ? WHERE id = ?";
            PreparedStatement psStock = conn.prepareStatement(sqlRestoreStock);

            while (rs.next()) {
                int bookId = rs.getInt("book_id");
                int qtyBought = rs.getInt("quantity");
                
                psStock.setInt(1, qtyBought); // Cộng lại
                psStock.setInt(2, bookId);
                psStock.addBatch();
            }
            psStock.executeBatch();

            conn.commit(); // Xác nhận
            return true;

        } catch (Exception e) {
            try { conn.rollback(); } catch (SQLException ex) {}
            e.printStackTrace();
            return false;
        } finally {
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}