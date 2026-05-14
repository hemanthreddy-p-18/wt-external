package com.productapp.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.productapp.model.Product;

public class ProductDAO {
    private String jdbcURL = "jdbc:h2:mem:productdb;DB_CLOSE_DELAY=-1";
    private String jdbcUsername = "sa";
    private String jdbcPassword = "";

    private static final String INSERT_PRODUCTS_SQL = "INSERT INTO products (name, description, category, price, stock) VALUES (?, ?, ?, ?, ?)";
    private static final String SELECT_PRODUCT_BY_ID = "SELECT id, name, description, category, price, stock FROM products WHERE id =?";
    private static final String SELECT_ALL_PRODUCTS = "SELECT * FROM products ORDER BY category, id ASC";
    private static final String DELETE_PRODUCTS_SQL = "DELETE FROM products WHERE id = ?";
    private static final String UPDATE_PRODUCTS_SQL = "UPDATE products SET name = ?, description = ?, category = ?, price = ?, stock = ? WHERE id = ?";

    public ProductDAO() {
        initDatabase();
    }

    private void initDatabase() {
        try {
            Class.forName("org.h2.Driver");
            try (Connection con = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
                 Statement stmt = con.createStatement()) {
                String createTableSql = "CREATE TABLE IF NOT EXISTS products (" +
                        "id INT AUTO_INCREMENT PRIMARY KEY, " +
                        "name VARCHAR(120) NOT NULL, " +
                        "description VARCHAR(250), " +
                        "category VARCHAR(100) NOT NULL, " +
                        "price DECIMAL(10, 2) NOT NULL, " +
                        "stock INT NOT NULL" +
                        ")";
                stmt.execute(createTableSql);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected Connection getConnection() throws Exception {
        Class.forName("org.h2.Driver");
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    public void insertProduct(Product product) throws Exception {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_PRODUCTS_SQL)) {
            ps.setString(1, product.getName());
            ps.setString(2, product.getDescription());
            ps.setString(3, product.getCategory());
            ps.setDouble(4, product.getPrice());
            ps.setInt(5, product.getStock());
            ps.executeUpdate();
        }
    }

    public Product selectProduct(int id) throws Exception {
        Product product = null;
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_PRODUCT_BY_ID)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                String name = rs.getString("name");
                String description = rs.getString("description");
                String category = rs.getString("category");
                double price = rs.getDouble("price");
                int stock = rs.getInt("stock");
                product = new Product(id, name, description, category, price, stock);
            }
        }
        return product;
    }

    public List<Product> selectAllProducts() throws Exception {
        List<Product> products = new ArrayList<>();
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_ALL_PRODUCTS)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String description = rs.getString("description");
                String category = rs.getString("category");
                double price = rs.getDouble("price");
                int stock = rs.getInt("stock");
                products.add(new Product(id, name, description, category, price, stock));
            }
        }
        return products;
    }

    public boolean deleteProduct(int id) throws Exception {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE_PRODUCTS_SQL)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean updateProduct(Product product) throws Exception {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE_PRODUCTS_SQL)) {
            ps.setString(1, product.getName());
            ps.setString(2, product.getDescription());
            ps.setString(3, product.getCategory());
            ps.setDouble(4, product.getPrice());
            ps.setInt(5, product.getStock());
            ps.setInt(6, product.getId());
            return ps.executeUpdate() > 0;
        }
    }
}
