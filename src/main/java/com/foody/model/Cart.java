package com.foody.model;

import java.util.HashMap;

public class Cart {
	
	HashMap<Integer,CartItem>items;
	
	public Cart() {
		
		items=new HashMap<Integer,CartItem>();
	
	}

	public HashMap<Integer, CartItem> getItems() {
		return items;
	}

	public void setItems(HashMap<Integer, CartItem> items) {
		this.items = items;
	}
	
	
	
	public void addItem(CartItem cartItem) {
		
		int menuId=cartItem.getMenuId();		
		
		if(items.containsKey(menuId))
		{
			CartItem existingItem=items.get(menuId);
			existingItem.setQuantity(existingItem.getQuantity()+1);
		}
		else
		{
			items.put(menuId, cartItem);
		}

	}

	public void updateItem(int menuId, int quantity) {
		
		CartItem existingItem=items.get(menuId);
		
		int updatedQuantity=existingItem.getQuantity()+quantity;
		
		if(updatedQuantity<=0)
		{
			items.remove(menuId);
		}
		else
		{
			existingItem.setQuantity(updatedQuantity);
		}
	
		
	}

	public void deleteItem(int menuId) {
		
		items.remove(menuId);
		
	}
	
	
	
	
	
	
	
	

}
