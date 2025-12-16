package dao;

import java.sql.*;
import java.util.*;
import model.Book;

public class BookDAO {

    // 🔹 Lấy tất cả sách
    public List<Book> getAllBooks() {
        List<Book> list = new ArrayList<>();
        String sql = "SELECT id, title, author, price, image, quantity, category_id, description FROM books";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapBook(rs));
            }

        } catch (SQLException e) {
            System.err.println("❌ Lỗi khi lấy tất cả sách: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    // 🔹 Lấy top N sách
    public List<Book> getTopBooks(int limit) {
        List<Book> list = new ArrayList<>();
        String sql = "SELECT id, title, author, price, image, quantity, category_id, description FROM books LIMIT ?";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(mapBook(rs));
            }

        } catch (SQLException e) {
            System.err.println("❌ Lỗi khi lấy top sách: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    // 🔹 Lấy sách theo danh mục
    public List<Book> getBooksByCategory(int categoryId) {
        List<Book> list = new ArrayList<>();
        String sql = "SELECT id, title, author, price, image, quantity, category_id, description FROM books WHERE category_id = ?";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, categoryId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(mapBook(rs));
            }

        } catch (SQLException e) {
            System.err.println("❌ Lỗi khi lấy sách theo danh mục: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    // 🔹 Tìm kiếm sách
    public List<Book> searchBooks(String keyword) {
        List<Book> list = new ArrayList<>();
        if (keyword == null || keyword.trim().isEmpty()) return list;

        String sql = "SELECT id, title, author, price, image, quantity, category_id, description FROM books WHERE title LIKE ? OR author LIKE ?";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            String key = "%" + keyword + "%";
            ps.setString(1, key);
            ps.setString(2, key);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(mapBook(rs));
            }

        } catch (SQLException e) {
            System.err.println("❌ Lỗi khi tìm kiếm sách: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    // 🔹 Lấy sách theo ID
    public Book getBookById(int id) {
        Book book = null;
        String sql = "SELECT id, title, author, price, image, quantity, category_id, description FROM books WHERE id = ?";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                book = mapBook(rs);
            }

        } catch (SQLException e) {
            System.err.println("❌ Lỗi khi lấy sách theo ID: " + e.getMessage());
            e.printStackTrace();
        }
        return book;
    }

    // 🔹 Map dữ liệu từ ResultSet sang Book
    private Book mapBook(ResultSet rs) throws SQLException {
        Book book = new Book();
        book.setId(rs.getInt("id"));
        book.setTitle(rs.getString("title"));
        book.setAuthor(rs.getString("author"));
        book.setPrice(rs.getDouble("price"));
        book.setImage(rs.getString("image"));
        book.setQuantity(rs.getInt("quantity")); // Số lượng tồn kho
        book.setCategoryId(rs.getInt("category_id"));
        
        // Lấy mô tả
        try {
            book.setDescription(rs.getString("description"));
        } catch (SQLException e) {
            book.setDescription(""); 
        }
        
        return book;
    }

    // 🔹 Thêm sách
    public boolean addBook(Book b) {
        String sql = "INSERT INTO books (title, author, price, image, quantity, category_id, description) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, b.getTitle());
            ps.setString(2, b.getAuthor());
            ps.setDouble(3, b.getPrice());
            ps.setString(4, b.getImage());
            ps.setInt(5, b.getQuantity()); // Lưu số lượng tồn kho
            ps.setInt(6, b.getCategoryId());
            ps.setString(7, b.getDescription());
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // 🔹 Cập nhật sách
    public boolean updateBook(Book b) {
        String sql = "UPDATE books SET title=?, author=?, price=?, image=?, quantity=?, category_id=?, description=? WHERE id=?";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, b.getTitle());
            ps.setString(2, b.getAuthor());
            ps.setDouble(3, b.getPrice());
            ps.setString(4, b.getImage());
            ps.setInt(5, b.getQuantity()); // Cập nhật số lượng tồn kho
            ps.setInt(6, b.getCategoryId());
            ps.setString(7, b.getDescription());
            ps.setInt(8, b.getId());
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // 🔹 Xóa sách
    public boolean deleteBook(int id) {
        String sql = "DELETE FROM books WHERE id=?";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // 🔹 Cập nhật số lượng tồn kho sau khi đặt hàng
    public boolean updateStock(int bookId, int quantityOrdered) {
        String sql = "UPDATE books SET quantity = quantity - ? WHERE id = ? AND quantity >= ?";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, quantityOrdered);
            ps.setInt(2, bookId);
            ps.setInt(3, quantityOrdered);
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}