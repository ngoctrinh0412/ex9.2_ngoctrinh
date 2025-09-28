<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>CD Shop</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>
</head>
<body>

<h1>CD List</h1>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<table>
    <caption style="caption-side: top; font-weight: bold; margin-bottom: 0.5em;">Available Products</caption>
    <tr>
        <th>Description</th>
        <th class="right">Price</th>
        <th>Action</th>
    </tr>
    <c:forEach var="product" items="${products}">
    <tr>
        <td><c:out value='${product.description}'/></td>
        <td class="right"><c:out value='${product.priceCurrencyFormat}'/></td>
        <td>
            <form action="cart" method="post">
                <input type="hidden" name="productCode" value="<c:out value='${product.code}'/>">
                <input type="submit" value="Add To Cart">
            </form>
        </td>
    </tr>
    </c:forEach>
</table>

</body>
</html>
