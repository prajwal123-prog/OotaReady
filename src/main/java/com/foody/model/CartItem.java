package com.foody.model;

public class CartItem {

	private int menuId;
	private int restId;
	private String itemName;
	private double price;
	private int quantity;
	private String imagePath;
	
	public CartItem() {
		// TODO Auto-generated constructor stub
	}

	public CartItem(int menuId, int restId, String itemName, double price, int quantity, String imagePath) {
		super();
		this.menuId = menuId;
		this.restId = restId;
		this.itemName = itemName;
		this.price = price;
		this.quantity = quantity;
		this.imagePath = imagePath;
	}
	
	
	public double getTotalPrice()
	{
		return price*quantity;
	}
	


	public int getMenuId() {
		return menuId;
	}

	public void setMenuId(int menuId) {
		this.menuId = menuId;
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

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}
	
	public String getImagePath() {
	    return imagePath;
	}

	public void setImagePath(String imagePath) {
	    this.imagePath = imagePath;
	}

	@Override
	public String toString() {
		return "CartItem [menuId=" + menuId + ", restId=" + restId + ", itemName=" + itemName + ", price=" + price
				+ ", quantity=" + quantity + "]";
	}
	
	
	

		
}


