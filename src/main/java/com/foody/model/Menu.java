package com.foody.model;

import java.sql.Timestamp;

public class Menu {
	
	private int menuID;
	private int restId;
	private String itemName;
	private String description;
	private double price;
	private boolean isAvailable;
	private String category;
	private Timestamp createdAt;
	private Timestamp updatedAt;
	private Timestamp deletedAt;
	private String imagePath;
	private boolean isPopular;
	
	public Menu() {
		// TODO Auto-generated constructor stub
	}

	

	public Menu(int menuID, int restId, String itemName, String description, double price, boolean isAvailable,
			String category, Timestamp createdAt, Timestamp updatedAt, Timestamp deletedAt, String imagePath,boolean isPopular) {
		super();
		this.menuID = menuID;
		this.restId = restId;
		this.itemName = itemName;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.category = category;
		this.createdAt = createdAt;
		this.updatedAt = updatedAt;
		this.deletedAt = deletedAt;
		this.imagePath = imagePath;
		this.isPopular = isPopular;
	}



	public Menu(int restId, String itemName, String description, double price, boolean isAvailable, String category,
			Timestamp createdAt, Timestamp updatedAt, Timestamp deletedAt,String imagePath,boolean isPopular) {
		super();
		this.restId = restId;
		this.itemName = itemName;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.category = category;
		this.createdAt = createdAt;
		this.updatedAt = updatedAt;
		this.deletedAt = deletedAt;
		this.imagePath = imagePath;
		this.isPopular = isPopular;
	}

	

	public Menu(int restId, String itemName, String description, double price, boolean isAvailable, String category,
			String imagePath,boolean isPopular) {
		super();
		this.restId = restId;
		this.itemName = itemName;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.category = category;
		this.imagePath = imagePath;
		this.isPopular = isPopular;
	}



	public int getMenuID() {
		return menuID;
	}

	public void setMenuID(int menuID) {
		this.menuID = menuID;
	}

	public int getRestId() {
		return restId;
	}

	public void setRestId(int restId) {
		this.restId = restId;
	}

	public String getItemName() {
		return itemName;
	}

	public void setItemName(String itemName) {
		this.itemName = itemName;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public boolean getIsAvailable() {
		return isAvailable;
	}

	public void setAvailable(boolean isAvailable) {
		this.isAvailable = isAvailable;
	}

	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}

	public Timestamp getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}

	public Timestamp getUpdatedAt() {
		return updatedAt;
	}

	public void setUpdatedAt(Timestamp updatedAt) {
		this.updatedAt = updatedAt;
	}

	public Timestamp getDeletedAt() {
		return deletedAt;
	}

	public void setDeletedAt(Timestamp deletedAt) {
		this.deletedAt = deletedAt;
	}
	
	

	public String getImagePath() {
		return imagePath;
	}



	public void setImagePath(String imagePath) {
		this.imagePath = imagePath;
	}

	


	public boolean isPopular() {
		return isPopular;
	}



	public void setPopular(boolean isPopular) {
		this.isPopular = isPopular;
	}



	@Override
	public String toString() {
		return "Menu [menuID=" + menuID + ", restId=" + restId + ", itemName=" + itemName + ", description="
				+ description + ", price=" + price + ", isAvailable=" + isAvailable + ", category=" + category
				+ ", createdAt=" + createdAt + ", updatedAt=" + updatedAt + ", deletedAt=" + deletedAt + ", imagePath="
				+ imagePath + ", isPopular=" + isPopular + "]";
	}



	


	
	
	
	

}
