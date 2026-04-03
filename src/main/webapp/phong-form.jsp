<%--
  Created by IntelliJ IDEA.
  User: vuthuan
  Date: 2/4/26
  Time: 23:02
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<h3>CẬP NHẬT</h3>

<form action="phongs" method="post">

    <input type="hidden" name="action" value="update">
    <input type="hidden" name="id" value="${phong.maPhong}">

    Tên:
    <input name="ten" value="${phong.tenPhong}"><br>

    Giá:
    <input name="gia" value="${phong.giaNgay}"><br>

    Diện tích:
    <input name="dientich" value="${phong.dienTich}"><br>

    Hình:
    <input name="hinhanh" value="${phong.hinhAnh}"><br>

    Loại:
    <select name="loaiPhong">
        <c:forEach var="lp" items="${loaiPhongs}">
            <option value="${lp.maLoaiPhong}"
                    <c:if test="${phong.loaiPhong.maLoaiPhong == lp.maLoaiPhong}">
                        selected
                    </c:if>>
                    ${lp.tenLoai}
            </option>
        </c:forEach>
    </select>

    <br><br>

    <button>Cập nhật</button>
</form>

<a href="phongs">Hủy</a>