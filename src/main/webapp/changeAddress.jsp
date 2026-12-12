
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page
	import="java.util.List, com.foody.model.Address, com.foody.model.User"%>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !"customer".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/signin.html");
        return;
    }

    List<Address> addresses =
            (List<Address>) request.getAttribute("addresses");

    if (addresses == null) {
        response.sendRedirect(request.getContextPath() + "/changeAddress");
        return;
    }

    Address editAddress =
            (Address) request.getAttribute("editAddress");

    Integer selectedAddressId =
            (Integer) request.getAttribute("selectedAddressId");

    boolean editing = editAddress != null;

    String success = request.getParameter("success");
    String error = request.getParameter("error");

    String action = editing ? "update" : "add";

    String submitText = editing ? "Save Changes" : "Save Address";
%>

<%!
    private String escapeAddress(String value) {
        if (value == null) {
            return "";
        }

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Change Address | OotaReady</title>

<link rel="stylesheet"
	href="<%= request.getContextPath() %>/changeAddress.css">

</head>

<body>

	<!-- NAVBAR -->

	<header class="navbar">

		<div class="logo">
			Oota<span>Ready</span>
		</div>

		<nav>

			<a href="<%= request.getContextPath() %>/callHome">Home</a> <a
				href="<%= request.getContextPath() %>/callHome#restaurants">
				Restaurants </a> <a href="<%= request.getContextPath() %>/cart.jsp">
				Cart </a>

		</nav>

	</header>


	<main class="address-container">

		<a href="<%= request.getContextPath() %>/callCheckOut"
			class="back-link"> ← Back to Checkout </a>


		<h1>Choose Delivery Address</h1>

		<p class="subtitle">Select where you want your order delivered.</p>


		<!-- SUCCESS / ERROR MESSAGES -->

		<% if ("added".equals(success)) { %>

		<div class="success-message">Address saved successfully.</div>

		<% } else if ("updated".equals(success)) { %>

		<div class="success-message">Address updated successfully.</div>

		<% } else if ("default".equals(success)) { %>

		<div class="success-message">Default address updated
			successfully.</div>

		<% } else if ("deleted".equals(success)) { %>

		<div class="success-message">Address deleted successfully.</div>

		<% } %>


		<% if (error != null) { %>

		<div class="error-message">There was a problem processing your
			address. Please check the details and try again.</div>

		<% } %>


		<!-- SAVED ADDRESSES -->

		<section class="address-section">

			<h2 class="address-section-title">Your Saved Addresses</h2>


			<% if (addresses.isEmpty()) { %>

			<div class="empty-address">

				<h3>No saved addresses yet</h3>

				<p>Add your first delivery address to continue with checkout.</p>

			</div>

			<% } else { %>


			<% for (Address address : addresses) {

                boolean selected = selectedAddressId != null
                        && selectedAddressId.intValue() == address.getAddressId();

                String addressType = address.getAddressType() != null
                        ? address.getAddressType()
                        : "OTHER";

                String tagClass = addressType.toLowerCase();
            %>


			<div class="saved-address">

				<!-- ADDRESS SELECTION -->

				<div class="address-radio">

					<form action="<%= request.getContextPath() %>/changeAddress"
						method="post">

						<input type="hidden" name="action" value="select"> <input
							type="hidden" name="addressId"
							value="<%= address.getAddressId() %>"> <input
							type="radio" name="selectedAddress"
							value="<%= address.getAddressId() %>"
							<%= selected ? "checked" : "" %> onchange="this.form.submit()"
							aria-label="Select this delivery address">

					</form>

				</div>


				<!-- ADDRESS DETAILS -->

				<div class="saved-address-details">

					<div class="address-heading">

						<h3>
							<%= escapeAddress(address.getFullName()) %>
						</h3>

						<span class="address-tag <%= tagClass %>"> <%= escapeAddress(addressType) %>
						</span>

					</div>

					<% if (address.isDefault()) { %>

					<span class="default-address-badge"> DEFAULT ADDRESS </span>

					<% } %>


					<p>
						<%= escapeAddress(address.getHouse()) %>
					</p>

					<p>
						<%= escapeAddress(address.getStreet()) %>
					</p>

					<% if (address.getLandmark() != null
                            && !address.getLandmark().trim().isEmpty()) { %>

					<p>
						Near
						<%= escapeAddress(address.getLandmark()) %>
					</p>

					<% } %>

					<p>
						<%= escapeAddress(address.getCity()) %>,
						<%= escapeAddress(address.getState()) %>
						-
						<%= escapeAddress(address.getPincode()) %>
					</p>

					<p class="mobile">
						Mobile:
						<%= escapeAddress(address.getMobile()) %>
					</p>

					<% if (address.getInstructions() != null
                            && !address.getInstructions().trim().isEmpty()) { %>

					<p>
						Instructions:
						<%= escapeAddress(address.getInstructions()) %>
					</p>

					<% } %>

					<% if (selected) { %>

					<span class="selected-address-badge"> Selected for this
						checkout </span>

					<% } %>

				</div>


				<!-- ADDRESS ACTIONS -->

				<div class="address-actions">

					<a
						href="<%= request.getContextPath() %>/changeAddress?editId=<%= address.getAddressId() %>"
						class="edit-btn"> Edit </a>


					<% if (!address.isDefault()) { %>

					<form action="<%= request.getContextPath() %>/changeAddress"
						method="post">

						<input type="hidden" name="action" value="default"> <input
							type="hidden" name="addressId"
							value="<%= address.getAddressId() %>">

						<button type="submit" class="default-btn">Set Default</button>

					</form>

					<% } %>


					<form action="<%= request.getContextPath() %>/changeAddress"
						method="post"
						onsubmit="return confirm('Are you sure you want to delete this address?');">

						<input type="hidden" name="action" value="delete"> <input
							type="hidden" name="addressId"
							value="<%= address.getAddressId() %>">

						<button type="submit" class="delete-address-btn">Delete</button>

					</form>

				</div>

			</div>


			<% } %>

			<% } %>

		</section>


		<!-- ADD / EDIT ADDRESS -->

		<section class="add-address-section">

			<h2>
				<%= editing ? "Edit Saved Address" : "Add a New Address" %>
			</h2>

			<% if (editing) { %>

			<p class="subtitle">Update your saved delivery address details.</p>

			<% } %>


			<form action="<%= request.getContextPath() %>/changeAddress"
				method="post" class="address-form">

				<input type="hidden" name="action" value="<%= action %>">


				<% if (editing) { %>

				<input type="hidden" name="addressId"
					value="<%= editAddress.getAddressId() %>">

				<% } %>


				<!-- NAME AND MOBILE -->

				<div class="form-row">

					<div class="form-group">

						<label>Full Name</label> <input type="text" name="fullName"
							placeholder="Enter full name" maxlength="100"
							value="<%= editing ? escapeAddress(editAddress.getFullName()) : "" %>"
							required>

					</div>


					<div class="form-group">

						<label>Mobile Number</label> <input type="tel" name="mobile"
							placeholder="Enter mobile number" pattern="[0-9]{10}"
							maxlength="10"
							value="<%= editing ? escapeAddress(editAddress.getMobile()) : "" %>"
							required>

					</div>

				</div>


				<!-- HOUSE -->

				<div class="form-group">

					<label>House / Flat / Building</label> <input type="text"
						name="house" placeholder="Enter house or flat number"
						maxlength="150"
						value="<%= editing ? escapeAddress(editAddress.getHouse()) : "" %>"
						required>

				</div>


				<!-- STREET -->

				<div class="form-group">

					<label>Street / Area</label> <input type="text" name="street"
						placeholder="Enter street or area" maxlength="150"
						value="<%= editing ? escapeAddress(editAddress.getStreet()) : "" %>"
						required>

				</div>


				<!-- LANDMARK -->

				<div class="form-group">

					<label>Landmark (Optional)</label> <input type="text"
						name="landmark" placeholder="Nearby landmark" maxlength="150"
						value="<%= editing ? escapeAddress(editAddress.getLandmark()) : "" %>">

				</div>


				<!-- CITY AND STATE -->

				<div class="form-row">

					<div class="form-group">

						<label>City</label> <input type="text" name="city"
							placeholder="Enter city" maxlength="80"
							value="<%= editing ? escapeAddress(editAddress.getCity()) : "" %>"
							required>

					</div>


					<div class="form-group">

						<label>State</label> <input type="text" name="state"
							placeholder="Enter state" maxlength="80"
							value="<%= editing ? escapeAddress(editAddress.getState()) : "" %>"
							required>

					</div>

				</div>


				<!-- PIN AND ADDRESS TYPE -->

				<div class="form-row">

					<div class="form-group">

						<label>PIN Code</label> <input type="text" name="pincode"
							placeholder="Enter PIN code" pattern="[0-9]{6}" maxlength="6"
							value="<%= editing ? escapeAddress(editAddress.getPincode()) : "" %>"
							required>

					</div>


					<div class="form-group">

						<label>Address Type</label> <select name="addressType" required>

							<option value="">Select Address Type</option>

							<option value="HOME"
								<%= editing && "HOME".equals(editAddress.getAddressType()) ? "selected" : "" %>>
								Home</option>

							<option value="WORK"
								<%= editing && "WORK".equals(editAddress.getAddressType()) ? "selected" : "" %>>
								Work</option>

							<option value="OTHER"
								<%= editing && "OTHER".equals(editAddress.getAddressType()) ? "selected" : "" %>>
								Other</option>

						</select>

					</div>

				</div>


				<!-- DELIVERY INSTRUCTIONS -->

				<div class="form-group">

					<label>Delivery Instructions (Optional)</label>

					<textarea name="instructions" maxlength="500"
						placeholder="Any instructions for delivery partner"><%= editing ? escapeAddress(editAddress.getInstructions()) : "" %></textarea>

				</div>


				<!-- DEFAULT ADDRESS OPTION -->

				<% if (!editing) { %>

				<div class="default-checkbox">

					<label> <input type="checkbox" name="isDefault">

						Set as my default delivery address

					</label>

				</div>

				<% } %>


				<!-- FORM BUTTONS -->

				<div class="address-form-actions">

					<button type="submit" class="save-address-btn">

						<%= submitText %>

					</button>


					<% if (editing) { %>

					<a href="<%= request.getContextPath() %>/changeAddress"
						class="cancel-edit-btn"> Cancel </a>

					<% } %>

				</div>

			</form>

		</section>

	</main>

</body>
</html>
