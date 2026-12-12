
package com.foody.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.foody.dao.AddressDAO;
import com.foody.model.Address;
import com.foody.utility.DBConnection;

public class AddressDAOImpl implements AddressDAO {

    @Override
    public int addAddress(Address address) {

        String COUNT_QUERY =
                "SELECT COUNT(*) FROM address WHERE user_id=?";

        String RESET_DEFAULT_QUERY =
                "UPDATE address SET is_default=0 WHERE user_id=?";

        String INSERT_QUERY =
                "INSERT INTO address "
                + "(user_id, full_name, mobile, house, street, landmark, "
                + "city, state, pincode, address_type, instructions, is_default) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        int addressId = 0;

        try (Connection con = DBConnection.getConnection()) {

            con.setAutoCommit(false);

            try {

                int existingCount = 0;

                try (PreparedStatement countPS =
                        con.prepareStatement(COUNT_QUERY)) {

                    countPS.setInt(1, address.getUserId());

                    try (ResultSet rs = countPS.executeQuery()) {
                        if (rs.next()) {
                            existingCount = rs.getInt(1);
                        }
                    }
                }

                // First address becomes default automatically.
                boolean makeDefault =
                        existingCount == 0 || address.isDefault();

                // Clear previous default when required.
                if (makeDefault) {

                    try (PreparedStatement resetPS =
                            con.prepareStatement(RESET_DEFAULT_QUERY)) {

                        resetPS.setInt(1, address.getUserId());
                        resetPS.executeUpdate();
                    }
                }

                try (PreparedStatement ps =
                        con.prepareStatement(
                                INSERT_QUERY,
                                PreparedStatement.RETURN_GENERATED_KEYS)) {

                    ps.setInt(1, address.getUserId());
                    ps.setString(2, address.getFullName());
                    ps.setString(3, address.getMobile());
                    ps.setString(4, address.getHouse());
                    ps.setString(5, address.getStreet());
                    ps.setString(6, address.getLandmark());
                    ps.setString(7, address.getCity());
                    ps.setString(8, address.getState());
                    ps.setString(9, address.getPincode());
                    ps.setString(10, address.getAddressType());
                    ps.setString(11, address.getInstructions());
                    ps.setBoolean(12, makeDefault);

                    ps.executeUpdate();

                    try (ResultSet keys = ps.getGeneratedKeys()) {
                        if (keys.next()) {
                            addressId = keys.getInt(1);
                        }
                    }
                }

                con.commit();

            } catch (SQLException e) {

                con.rollback();
                throw e;

            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return addressId;
    }


    @Override
    public void updateAddress(Address address) {

        String UPDATE_QUERY =
                "UPDATE address SET "
                + "full_name=?, mobile=?, house=?, street=?, landmark=?, "
                + "city=?, state=?, pincode=?, address_type=?, instructions=? "
                + "WHERE address_id=? AND user_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE_QUERY)) {

            ps.setString(1, address.getFullName());
            ps.setString(2, address.getMobile());
            ps.setString(3, address.getHouse());
            ps.setString(4, address.getStreet());
            ps.setString(5, address.getLandmark());
            ps.setString(6, address.getCity());
            ps.setString(7, address.getState());
            ps.setString(8, address.getPincode());
            ps.setString(9, address.getAddressType());
            ps.setString(10, address.getInstructions());
            ps.setInt(11, address.getAddressId());
            ps.setInt(12, address.getUserId());

            ps.executeUpdate();

        } catch (SQLException e) {

            e.printStackTrace();
        }
    }


    @Override
    public Address getAddressById(int addressId, int userId) {

        String SELECT_QUERY =
                "SELECT * FROM address WHERE address_id=? AND user_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_QUERY)) {

            ps.setInt(1, addressId);
            ps.setInt(2, userId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return getAddressResult(rs);
                }
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return null;
    }


    @Override
    public List<Address> getAddressesByUserId(int userId) {

        String SELECT_QUERY =
                "SELECT * FROM address "
                + "WHERE user_id=? "
                + "ORDER BY is_default DESC, created_at DESC, address_id DESC";

        List<Address> addresses = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_QUERY)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    addresses.add(getAddressResult(rs));
                }
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return addresses;
    }


    @Override
    public Address getDefaultAddress(int userId) {

        String SELECT_QUERY =
                "SELECT * FROM address "
                + "WHERE user_id=? AND is_default=1 "
                + "LIMIT 1";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_QUERY)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return getAddressResult(rs);
                }
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return null;
    }


    @Override
    public boolean setDefaultAddress(int addressId, int userId) {

        String CHECK_QUERY =
                "SELECT address_id FROM address "
                + "WHERE address_id=? AND user_id=?";

        String RESET_QUERY =
                "UPDATE address SET is_default=0 WHERE user_id=?";

        String UPDATE_QUERY =
                "UPDATE address SET is_default=1 "
                + "WHERE address_id=? AND user_id=?";

        try (Connection con = DBConnection.getConnection()) {

            con.setAutoCommit(false);

            try {

                // Verify that the address belongs to this customer.
                try (PreparedStatement checkPS =
                        con.prepareStatement(CHECK_QUERY)) {

                    checkPS.setInt(1, addressId);
                    checkPS.setInt(2, userId);

                    try (ResultSet rs = checkPS.executeQuery()) {

                        if (!rs.next()) {
                            con.rollback();
                            return false;
                        }
                    }
                }

                // Remove the previous default selection.
                try (PreparedStatement resetPS =
                        con.prepareStatement(RESET_QUERY)) {

                    resetPS.setInt(1, userId);
                    resetPS.executeUpdate();
                }

                // Set the selected address as default.
                int updatedRows;

                try (PreparedStatement updatePS =
                        con.prepareStatement(UPDATE_QUERY)) {

                    updatePS.setInt(1, addressId);
                    updatePS.setInt(2, userId);

                    updatedRows = updatePS.executeUpdate();
                }

                con.commit();

                return updatedRows > 0;

            } catch (SQLException e) {

                con.rollback();
                throw e;
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return false;
    }


    @Override
    public boolean deleteAddress(int addressId, int userId) {

        String CHECK_QUERY =
                "SELECT is_default FROM address "
                + "WHERE address_id=? AND user_id=?";

        String DELETE_QUERY =
                "DELETE FROM address "
                + "WHERE address_id=? AND user_id=?";

        String NEXT_DEFAULT_QUERY =
                "SELECT address_id FROM address "
                + "WHERE user_id=? "
                + "ORDER BY created_at DESC, address_id DESC "
                + "LIMIT 1";

        String SET_DEFAULT_QUERY =
                "UPDATE address SET is_default=1 "
                + "WHERE address_id=? AND user_id=?";

        try (Connection con = DBConnection.getConnection()) {

            con.setAutoCommit(false);

            try {

                boolean wasDefault = false;

                // Verify ownership and check default status.
                try (PreparedStatement checkPS =
                        con.prepareStatement(CHECK_QUERY)) {

                    checkPS.setInt(1, addressId);
                    checkPS.setInt(2, userId);

                    try (ResultSet rs = checkPS.executeQuery()) {

                        if (!rs.next()) {
                            con.rollback();
                            return false;
                        }

                        wasDefault = rs.getBoolean("is_default");
                    }
                }

                int deletedRows;

                try (PreparedStatement deletePS =
                        con.prepareStatement(DELETE_QUERY)) {

                    deletePS.setInt(1, addressId);
                    deletePS.setInt(2, userId);

                    deletedRows = deletePS.executeUpdate();
                }

                if (deletedRows == 0) {
                    con.rollback();
                    return false;
                }

                // Promote another saved address if the default was deleted.
                if (wasDefault) {

                    try (PreparedStatement nextPS =
                            con.prepareStatement(NEXT_DEFAULT_QUERY)) {

                        nextPS.setInt(1, userId);

                        try (ResultSet rs = nextPS.executeQuery()) {

                            if (rs.next()) {

                                try (PreparedStatement defaultPS =
                                        con.prepareStatement(SET_DEFAULT_QUERY)) {

                                    defaultPS.setInt(1, rs.getInt("address_id"));
                                    defaultPS.setInt(2, userId);

                                    defaultPS.executeUpdate();
                                }
                            }
                        }
                    }
                }

                con.commit();

                return true;

            } catch (SQLException e) {

                con.rollback();
                throw e;
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return false;
    }


    // Convert database result into Address model.
    public static Address getAddressResult(ResultSet rs)
            throws SQLException {

        Address address = new Address();

        address.setAddressId(rs.getInt("address_id"));
        address.setUserId(rs.getInt("user_id"));

        address.setFullName(rs.getString("full_name"));
        address.setMobile(rs.getString("mobile"));

        address.setHouse(rs.getString("house"));
        address.setStreet(rs.getString("street"));
        address.setLandmark(rs.getString("landmark"));

        address.setCity(rs.getString("city"));
        address.setState(rs.getString("state"));
        address.setPincode(rs.getString("pincode"));

        address.setAddressType(rs.getString("address_type"));
        address.setInstructions(rs.getString("instructions"));

        address.setDefault(rs.getBoolean("is_default"));

        address.setCreatedAt(rs.getTimestamp("created_at"));
        address.setUpdatedAt(rs.getTimestamp("updated_at"));

        return address;
    }
}
