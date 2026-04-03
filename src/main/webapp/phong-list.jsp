<%--
  Created by IntelliJ IDEA.
  User: vuthuan
  Date: 2/4/26
  Time: 23:02
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<h3>DANH SÁCH PHÒNG</h3>

<!-- search -->
<form action="phongs">
    <input type="hidden" name="action" value="search">
    <input name="name">
    <button>Tìm</button>
</form>

<!-- filter -->
<form action="phongs">
    <input type="hidden" name="action" value="type">
    <select name="id">
        <c:forEach var="lp" items="${loaiPhongs}">
            <option value="${lp.maLoaiPhong}">
                    ${lp.tenLoai}
            </option>
        </c:forEach>
    </select>
    <button>Lọc</button>
</form>

<a href="phongs">Tất cả</a>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Tên</th>
        <th>Giá</th>
        <th>Loại</th>
        <th></th>
    </tr>

    <c:forEach var="p" items="${phongs}">
        <tr>
            <td>${p.maPhong}</td>
            <td>${p.tenPhong}</td>
            <td>${p.giaNgay}</td>
            <td>${p.loaiPhong.tenLoai}</td>
            <td>
                <a href="phongs?action=detail&id=${p.maPhong}">Xem</a>
                <a href="phongs?action=edit&id=${p.maPhong}">Sửa</a>
            </td>
        </tr>
    </c:forEach>
</table>
