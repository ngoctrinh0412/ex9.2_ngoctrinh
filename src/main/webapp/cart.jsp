<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Your Cart</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>
</head>
<body>

<h1>Your Shopping Cart</h1>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<table>
    <caption style="caption-side: top; font-weight: bold; margin-bottom: 0.5em;">Items in Cart</caption>
    <tr>
        <th>Quantity</th>
        <th>Description</th>
        <th class="right">Price</th>
        <th class="right">Amount</th>
        <th>Action</th>
    </tr>

    <c:forEach var="item" items="${cart.items}">
    <tr>
        <td>
            <form action="" method="post">
                <input type="hidden" name="productCode" value="<c:out value='${item.product.code}'/>">
                <input type="text" name="quantity" value="<c:out value='${item.quantity}'/>" id="quantity">
                <input type="submit" value="Update" style="margin-left: 0.5em;">
            </form>
        </td>
        <td><c:out value='${item.product.description}'/></td>
        <td class="right"><c:out value='${item.product.priceCurrencyFormat}'/></td>
        <td class="right"><c:out value='${item.totalCurrencyFormat}'/></td>
        <td>
            <form action="" method="post">
                <input type="hidden" name="productCode" value="<c:out value='${item.product.code}'/>">
                <input type="hidden" name="quantity" value="0">
                <input type="submit" value="Remove Item">
            </form>
        </td>
    </tr>
    </c:forEach>
</table>

<p><strong>To change the quantity</strong>, enter the new quantity and click Update.</p>

<div style="margin-top: 1em;">
    <form action="" method="post" style="display: inline;">
        <input type="hidden" name="action" value="shop">
        <input type="submit" value="Continue Shopping">
    </form>

    <form action="" method="post" style="display: inline; margin-left: 1em;">
        <input type="hidden" name="action" value="checkout">
        <input type="submit" value="Checkout">
    </form>
</div>

</body>
</html>
