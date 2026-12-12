
package com.foody.dao;

import java.util.List;

import com.foody.model.Address;

public interface AddressDAO {

    // Add a new customer address
    int addAddress(Address address);

    // Update an existing address
    void updateAddress(Address address);

    // Retrieve one address belonging to a customer
    Address getAddressById(int addressId, int userId);

    // Retrieve all saved addresses of a customer
    List<Address> getAddressesByUserId(int userId);

    // Retrieve the customer's default address
    Address getDefaultAddress(int userId);

    // Set an address as the customer's default
    boolean setDefaultAddress(int addressId, int userId);

    // Delete an address belonging to a customer
    boolean deleteAddress(int addressId, int userId);
}
