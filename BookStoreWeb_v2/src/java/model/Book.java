package model;

public class Book {
    private int id;
    private String title;
    private String author;
    private double price;
    private String image;
    private int quantity;      // Số lượng (dùng cho cả kho lẫn giỏ hàng)
    private int categoryId;
    private String description;
    
    // Constructor
    public Book() {
    }
    
    public Book(int id, String title, String author, double price, String image, 
                int quantity, int categoryId, String description) {
        this.id = id;
        this.title = title;
        this.author = author;
        this.price = price;
        this.image = image;
        this.quantity = quantity;
        this.categoryId = categoryId;
        this.description = description;
    }
    
    // Getter & Setter
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    
    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }
    
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    
    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }
    
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    
    public int getCategoryId() { return categoryId; }
    public void setCategoryId(int categoryId) { this.categoryId = categoryId; }
    
    public String getDescription() { 
        return description; 
    }
    
    public void setDescription(String description) { 
        this.description = description; 
    }
    
    // ⭐ Stock là alias của quantity (để tương thích)
    public Integer getStock() { 
        return quantity; 
    }
    
    public void setStock(Integer stock) { 
        if (stock != null) {
            this.quantity = stock;
        }
    }
}