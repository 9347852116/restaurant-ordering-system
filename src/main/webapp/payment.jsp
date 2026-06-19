<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<head>

<title>Payment</title>

<style>

body{
font-family:Arial;
background:#f5f5f5;
}

.box{
width:400px;
margin:auto;
margin-top:80px;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0px 0px 10px gray;
}

input, select{
width:100%;
padding:10px;
margin-top:10px;
}

button{
padding:12px;
background:green;
color:white;
border:none;
width:100%;
margin-top:20px;
}

</style>

</head>

<body>

<div class="box">

<h1>Payment</h1>

<form action="success.jsp">

<label>Name</label>

<input type="text"
name="name"
required>

<label>Phone Number</label>

<input type="text"
name="phone"
required>

<label>Address</label>

<input type="text"
name="address"
required>

<label>Payment Method</label>

<select name="payment">

<option>UPI</option>

<option>Credit Card</option>

<option>Debit Card</option>

<option>Cash On Delivery</option>

</select>

<button type="submit">

Pay Now

</button>

</form>

</div>

</body>
</html>