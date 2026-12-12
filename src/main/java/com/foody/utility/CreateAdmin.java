
package com.foody.utility;

import java.util.Scanner;

import org.mindrot.jbcrypt.BCrypt;

import com.foody.daoimpl.DAOImpl;
import com.foody.model.User;

public class CreateAdmin {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.println("===== OotaReady Admin Account Creation =====");

        System.out.print("Enter admin name: ");
        String name = sc.nextLine();

        System.out.print("Enter admin email: ");
        String email = sc.nextLine();

        DAOImpl userDAO = new DAOImpl();

        if (userDAO.getUserByEmail(email) != null) {
            System.out.println("An account with this email already exists.");
            sc.close();
            return;
        }

        System.out.print("Enter admin password: ");
        String password = sc.nextLine();

        System.out.print("Enter admin phone: ");
        String phone = sc.nextLine();

        System.out.print("Enter admin address: ");
        String address = sc.nextLine();

        String hashedPassword =
                BCrypt.hashpw(password, BCrypt.gensalt());

        User admin = new User(
                name,
                email,
                hashedPassword,
                phone,
                address,
                "admin"
        );

        int result = userDAO.addUser(admin);

        if (result == 1) {
            System.out.println("Admin account created successfully!");
        } else {
            System.out.println("Admin account creation failed.");
        }

        sc.close();
    }
}
