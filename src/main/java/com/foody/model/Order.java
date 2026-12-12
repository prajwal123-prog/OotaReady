package com.foody.model;

import java.sql.Timestamp;

public class Order {
	
	private int orderId;
	private int userId;
	private int restId;
	private Timestamp orderDate;
	private double amount;
	private String status;
	private String paymentMethod;
	
	private String deliveryFullName;
	private String deliveryMobile;
	private String deliveryHouse;
	private String deliveryStreet;
	private String deliveryLandmark;
	private String deliveryCity;
	private String deliveryState;
	private String deliveryPincode;
	private String deliveryAddressType;
	private String deliveryInstructions;
	
	public Order() {
		// TODO Auto-generated constructor stub
	}

	public Order(int orderId, int userId, int restId, Timestamp orderDate, double amount, String status,
			String paymentMethod) {
		super();
		this.orderId = orderId;
		this.userId = userId;
		this.restId = restId;
		this.orderDate = orderDate;
		this.amount = amount;
		this.status = status;
		this.paymentMethod = paymentMethod;
	}

	public Order(Timestamp orderDate, double amount, String status, String paymentMethod) {
		super();
		this.orderDate = orderDate;
		this.amount = amount;
		this.status = status;
		this.paymentMethod = paymentMethod;
	}

	

	public Order(int userId, int restId, double amount, String status, String paymentMethod) {
		super();
		this.userId = userId;
		this.restId = restId;
		this.amount = amount;
		this.status = status;
		this.paymentMethod = paymentMethod;
	}

	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public int getRestId() {
		return restId;
	}

	public void setRestId(int restId) {
		this.restId = restId;
	}

	public Timestamp getOrderDate() {
		return orderDate;
	}

	public void setOrderDate(Timestamp orderDate) {
		this.orderDate = orderDate;
	}

	public double getAmount() {
		return amount;
	}

	public void setAmount(double amount) {
		this.amount = amount;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public String getPaymentMethod() {
		return paymentMethod;
	}

	public void setPaymentMethod(String paymentMethod) {
		this.paymentMethod = paymentMethod;
	}
	
	public String getDeliveryFullName() {
	    return deliveryFullName;
	}

	public void setDeliveryFullName(String deliveryFullName) {
	    this.deliveryFullName = deliveryFullName;
	}

	public String getDeliveryMobile() {
	    return deliveryMobile;
	}

	public void setDeliveryMobile(String deliveryMobile) {
	    this.deliveryMobile = deliveryMobile;
	}

	public String getDeliveryHouse() {
	    return deliveryHouse;
	}

	public void setDeliveryHouse(String deliveryHouse) {
	    this.deliveryHouse = deliveryHouse;
	}

	public String getDeliveryStreet() {
	    return deliveryStreet;
	}

	public void setDeliveryStreet(String deliveryStreet) {
	    this.deliveryStreet = deliveryStreet;
	}

	public String getDeliveryLandmark() {
	    return deliveryLandmark;
	}

	public void setDeliveryLandmark(String deliveryLandmark) {
	    this.deliveryLandmark = deliveryLandmark;
	}

	public String getDeliveryCity() {
	    return deliveryCity;
	}

	public void setDeliveryCity(String deliveryCity) {
	    this.deliveryCity = deliveryCity;
	}

	public String getDeliveryState() {
	    return deliveryState;
	}

	public void setDeliveryState(String deliveryState) {
	    this.deliveryState = deliveryState;
	}

	public String getDeliveryPincode() {
	    return deliveryPincode;
	}

	public void setDeliveryPincode(String deliveryPincode) {
	    this.deliveryPincode = deliveryPincode;
	}

	public String getDeliveryAddressType() {
	    return deliveryAddressType;
	}

	public void setDeliveryAddressType(String deliveryAddressType) {
	    this.deliveryAddressType = deliveryAddressType;
	}

	public String getDeliveryInstructions() {
	    return deliveryInstructions;
	}

	public void setDeliveryInstructions(String deliveryInstructions) {
	    this.deliveryInstructions = deliveryInstructions;
	}

	@Override
	public String toString() {
		return "Orders [orderId=" + orderId + ", userId=" + userId + ", restId=" + restId + ", orderDate=" + orderDate
				+ ", amount=" + amount + ", status=" + status + ", paymentMethod=" + paymentMethod + "]";
	}
	
	
	
	

}
