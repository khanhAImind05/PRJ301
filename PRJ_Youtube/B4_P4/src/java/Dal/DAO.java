package Dal;

import Controller.*;
import Dal.DBContext;
import Model.Category;
import Model.Products;
import java.util.ArrayList;
import java.util.List;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Date;

public class DAO extends DBContext {

    public List<Category> getCategories() {
        List<Category> list = new ArrayList<>();
        String sql = "SELECT * FROM Categories";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Category c = new Category();
                c.setId(rs.getInt("id"));
                c.setName(rs.getString("name"));
                c.setDescribe("describe");
                list.add(c);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public List<Products> getProductsByCid(int cid) {
        String sql = "SELECT * FROM Products WHERE 1=1";
        List<Products> productList = new ArrayList<>();

        if (cid != 0) {
            sql += " AND cid=" + cid;
        }

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Products p = new Products();

                p.setId(rs.getString("id"));
                p.setName(rs.getString("name"));
                p.setQuantity(rs.getInt("quantity"));
                p.setPrice(rs.getDouble("price"));
                p.setReleaseDate(rs.getString("releaseDate"));
                p.setDescribe(rs.getString("describe"));
                p.setImage(rs.getString("image"));
                Category c = getCategoryById(rs.getInt("cid"));
                p.setCategory(c);
                productList.add(p);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return productList;
    }

    public Category getCategoryById(int id) {
        String sql = "SELECT * FROM Categories WHERE id=?";
        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new Category(rs.getInt("id"), rs.getString("name"), rs.getString("describe"));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return null;
    }

    public List<Products> search(String key, Date from, Date to, Double price1, Double price2, int cid) {
        List<Products> productsList = new ArrayList<>();

        String sql = "SELECT * FROM Products WHERE 1=1";
        if (key != null && !key.equals("")) {
            sql += " AND name like '%" + key + "%' OR describe LIKE '%" + key + "%'";
        }
        if (from != null) {
            sql += " AND releaseDate >= '" + from + "'";
        }
        if (to != null) {
            sql += " AND releaseDate <= '" + to + "'";
        }
        if (price1 != null) {
            sql += " AND price >= " + price1;
        }
        if (price2 != null) {
            sql += " AND price <= " + price2;
        }
        if (cid != 0) {
            sql += " AND cid = " + cid;
        }

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Products p = new Products();

                p.setId(rs.getString("id"));
                p.setName(rs.getString("name"));
                p.setQuantity(rs.getInt("quantity"));
                p.setPrice(rs.getDouble("price"));
                p.setReleaseDate(rs.getString("releaseDate"));
                p.setDescribe(rs.getString("describe"));
                p.setImage(rs.getString("image"));
                Category c = getCategoryById(rs.getInt("cid"));
                p.setCategory(c);
                productsList.add(p);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return productsList;
    }

    public static void main(String[] args) {
        DAO d = new DAO();

        List<Category> list = d.getCategories();
        Category c = d.getCategoryById(1);
        System.out.println(c.toString());
    }

}
