<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.ArrayList" %>
<%@ page import="dao.ItemDAO" %>
<%@ page import="model.Item" %>
    
<!DOCTYPE html>
<html>

<head>

<title>Restaurant Ordering System</title>

<style>

body{
font-family:Arial;
background:#f5f5f5;
}

.top{
padding:20px;
background:black;
color:white;
}

.search-box{
padding:10px;
width:300px;
}

.card{
width:250px;
padding:20px;
margin:20px;
background:white;
border-radius:10px;
display:inline-block;
box-shadow:0px 0px 10px gray;
}

button{
padding:10px;
background:green;
color:white;
border:none;
cursor:pointer;
}

</style>

<script>

function searchItems(){

let input =
document.getElementById("search").value.toLowerCase();

let cards =
document.getElementsByClassName("card");

for(let i=0;i<cards.length;i++){

let itemName =
cards[i].getElementsByTagName("h2")[0]
.innerText.toLowerCase();

if(itemName.includes(input)){
cards[i].style.display="inline-block";
}else{
cards[i].style.display="none";
}

}

}

</script>

</head>

<body>

<div class="top">

<h1>Restaurant Ordering System</h1>

<input type="text"
id="search"
class="search-box"
placeholder="Search Food..."
onkeyup="searchItems()">

<a href="cart.jsp"
style="color:white; margin-left:20px;">
🛒 View Cart
</a>

</div>

<%
ArrayList<Item> list = ItemDAO.getAllItems();

for(Item item : list){
%>

<div class="card">

<h2><%= item.getName() %></h2>

<p>
Category:
<%= item.getCategory() %>
</p>

<p>
Price:
₹<%= item.getPrice() %>
</p>

<form action="AddToCartServlet"
method="post">

<input type="hidden"
name="name"
value="<%= item.getName() %>">

<input type="hidden"
name="price"
value="<%= item.getPrice() %>">

Quantity:

<input type="number"
name="quantity"
value="1"
min="1">

<br><br>

<button type="submit">
Add To Cart
</button>

</form>

</div>

<%
}
%>

</body>
</html>