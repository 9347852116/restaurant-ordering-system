<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*" %>
<%@ page import="dao.DBConnection" %>
<!DOCTYPE html>

<html>
<head>
<title>Cart</title>
</head>

<body>

<h1>Your Cart</h1>

<table border="1" cellpadding="10">

<tr>
<th>Item</th>
<th>Quantity</th>
<th>Price</th>
<th>Total</th>
</tr>

<%

double grandTotal = 0;

try{

Connection con = DBConnection.getConnection();

String sql = "SELECT * FROM cart";

PreparedStatement ps =
con.prepareStatement(sql);

ResultSet rs = ps.executeQuery();

while(rs.next()){

grandTotal += rs.getDouble("total");

%>

<tr>

<td>
<%= rs.getString("item_name") %>
</td>

<td>
<%= rs.getInt("quantity") %>
</td>

<td>
₹<%= rs.getDouble("price") %>
</td>

<td>
₹<%= rs.getDouble("total") %>
</td>

</tr>

<%
}

}catch(Exception e){
e.printStackTrace();
}
%>

</table>

<h2>
Grand Total:
₹<%= grandTotal %>
</h2>

<br>

<a href="payment.jsp">
<button>
Buy Now
</button>
</a>

</body>
</html>

