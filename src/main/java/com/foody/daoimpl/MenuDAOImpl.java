
package com.foody.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;

import com.foody.dao.MenuDAO;
import com.foody.model.Menu;
import com.foody.utility.DBConnection;

public class MenuDAOImpl implements MenuDAO {

    @Override
    public void addMenu(Menu menu) {

        String INSERT_QUERY = "INSERT INTO `menu` "
                + "(restaurent_id,item_name,description,price,is_available, "
                + "category,created_at,updated_at,deleted_at,imagepath,ispopular) "
                + "values(?,?,?,?,?,?,?,?,?,?,?)";

        Connection con = DBConnection.getConnection();

        try {

            PreparedStatement ps = con.prepareStatement(INSERT_QUERY);

            ps.setInt(1, menu.getRestId());
            ps.setString(2, menu.getItemName());
            ps.setString(3, menu.getDescription());
            ps.setDouble(4, menu.getPrice());
            ps.setBoolean(5, menu.getIsAvailable());
            ps.setString(6, menu.getCategory());

            Timestamp currentTime = new Timestamp(System.currentTimeMillis());

            ps.setTimestamp(7, currentTime);
            ps.setTimestamp(8, currentTime);

            // New menu items should not be marked as deleted
            ps.setNull(9, Types.TIMESTAMP);

            ps.setString(10, menu.getImagePath());
            ps.setBoolean(11, menu.isPopular());

            ps.executeUpdate();

        } catch (SQLException e) {

            e.printStackTrace();
        }
    }

    @Override
    public void updateMenu(Menu menu) {

        String UPDATE_QUERY = "UPDATE `menu` SET "
                + "restaurent_id=?,item_name=?,description=?,price=?,"
                + "is_available=?,category=?,updated_at=?,imagepath=?,ispopular=? "
                + "WHERE menu_id=? AND deleted_at IS NULL";

        Connection con = DBConnection.getConnection();

        try {

            PreparedStatement ps = con.prepareStatement(UPDATE_QUERY);

            ps.setInt(1, menu.getRestId());
            ps.setString(2, menu.getItemName());
            ps.setString(3, menu.getDescription());
            ps.setDouble(4, menu.getPrice());
            ps.setBoolean(5, menu.getIsAvailable());
            ps.setString(6, menu.getCategory());

            ps.setTimestamp(7,
                    new Timestamp(System.currentTimeMillis()));

            ps.setString(8, menu.getImagePath());
            ps.setBoolean(9, menu.isPopular());
            ps.setInt(10, menu.getMenuID());

            ps.executeUpdate();

        } catch (SQLException e) {

            e.printStackTrace();
        }
    }

    @Override
    public Menu getMenu(int menuId) {

        String SELECT_QUERY =
                "select * from `menu` where menu_id=? AND deleted_at IS NULL";

        Connection con = DBConnection.getConnection();
        Menu menu = null;

        try {

            PreparedStatement ps = con.prepareStatement(SELECT_QUERY);

            ps.setInt(1, menuId);

            ResultSet res = ps.executeQuery();

            while (res.next()) {

                menu = getMenuResult(res);
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return menu;
    }

    @Override
    public List<Menu> getAllMenu(int restId) {

        String SELECT_QUERY =
                "select * from `menu` "
                + "where restaurent_id=? AND deleted_at IS NULL";

        Connection con = DBConnection.getConnection();

        List<Menu> menus = new ArrayList<Menu>();

        Menu menu = null;

        try {

            PreparedStatement ps = con.prepareStatement(SELECT_QUERY);

            ps.setInt(1, restId);

            ResultSet res = ps.executeQuery();

            while (res.next()) {

                menu = getMenuResult(res);
                menus.add(menu);
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return menus;
    }

    @Override
    public void deleteMenu(int menuId) {

        String DELETE_QUERY =
                "delete from `menu` where menu_id=?";

        Connection con = DBConnection.getConnection();

        try {

            PreparedStatement ps = con.prepareStatement(DELETE_QUERY);

            ps.setInt(1, menuId);

            ps.executeUpdate();

        } catch (SQLException e) {

            e.printStackTrace();
        }
    }

    @Override
    public List<Menu> getPopularItems() {

        String SELECT_QUERY =
                "select * from `menu` "
                + "where ispopular=1 "
                + "AND is_available=1 "
                + "AND deleted_at IS NULL "
                + "AND restaurent_id IN ("
                + "SELECT restaurant_id FROM restaurent WHERE isActive=1)";

        Connection con = DBConnection.getConnection();

        List<Menu> popularItems = new ArrayList<Menu>();

        try {

            Statement s = con.createStatement();

            ResultSet res = s.executeQuery(SELECT_QUERY);

            while (res.next()) {

                Menu menu = getMenuResult(res);
                popularItems.add(menu);
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return popularItems;
    }
    
    @Override
    public List<Menu> getMenuByCategory(String category) {

        String SELECT_QUERY =
                "select * from `menu` "
                + "where category=? "
                + "AND is_available=1 "
                + "AND deleted_at IS NULL "
                + "AND restaurent_id IN ("
                + "SELECT restaurant_id FROM restaurent WHERE isActive=1)";

        Connection con = DBConnection.getConnection();

        List<Menu> menus = new ArrayList<Menu>();

        try {

            PreparedStatement ps = con.prepareStatement(SELECT_QUERY);

            ps.setString(1, category);

            ResultSet res = ps.executeQuery();

            while (res.next()) {

                Menu menu = getMenuResult(res);
                menus.add(menu);
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return menus;
    }
    
    @Override
    public List<Menu> searchAvailableMenu(String keyword) {

        String SELECT_QUERY =
                "SELECT * FROM `menu` "
                + "WHERE (item_name LIKE ? "
                + "OR description LIKE ? "
                + "OR category LIKE ?) "
                + "AND is_available=1 "
                + "AND deleted_at IS NULL "
                + "AND restaurent_id IN ("
                + "SELECT restaurant_id FROM restaurent WHERE isActive=1)";

        List<Menu> menus = new ArrayList<Menu>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_QUERY)) {

            String searchValue = "%" + keyword.trim() + "%";

            ps.setString(1, searchValue);
            ps.setString(2, searchValue);
            ps.setString(3, searchValue);

            try (ResultSet res = ps.executeQuery()) {

                while (res.next()) {

                    Menu menu = getMenuResult(res);
                    menus.add(menu);
                }
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return menus;
    }
    
    public static Menu getMenuResult(ResultSet res) throws SQLException {

        Menu menu = null;

        int menuId = res.getInt("menu_id");
        int restId = res.getInt("restaurent_id");
        String itemName = res.getString("item_name");
        String desc = res.getString("description");
        double price = res.getDouble("price");
        boolean isAvailable = res.getBoolean("is_available");
        String category = res.getString("category");
        Timestamp createdAt = res.getTimestamp("created_at");
        Timestamp updatedAt = res.getTimestamp("updated_at");
        Timestamp deletedAt = res.getTimestamp("deleted_at");
        String imagePath = res.getString("imagepath");
        boolean popularItem = res.getBoolean("ispopular");

        menu = new Menu(
                menuId,
                restId,
                itemName,
                desc,
                price,
                isAvailable,
                category,
                createdAt,
                updatedAt,
                deletedAt,
                imagePath,
                popularItem
        );

        return menu;
    }
}
