<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hồ sơ quản trị</title>
<link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/admin.css?v=6">
</head>
<body>

<div class="admin-wrapper app-shell">
    <aside class="sidebar modern-sidebar">
        <div class="brand brand-stack">
            <span class="brand-mark">UT</span>
            <span>UTEx Store</span>
        </div>

        <div class="admin-box compact-user">
            <img src="<%= request.getContextPath() %>/assets/images/avatar.jpg?v=2"
                 class="avatar-img"
                 alt="Avatar">
            <div class="admin-text">Quản trị cửa hàng</div>
            <strong>${sessionScope.username}</strong>
        </div>

        <div class="menu modern-menu">
            <a href="${pageContext.request.contextPath}/home">Tổng quan</a>
            <a class="active" href="${pageContext.request.contextPath}/profile">Hồ sơ cá nhân</a>
            <a href="${pageContext.request.contextPath}/admin/category/list">Sản phẩm</a>
        </div>
    </aside>

    <div class="main modern-main">
        <div class="topbar modern-topbar">
            <div class="topbar-user">
                <img src="<%= request.getContextPath() %>/assets/images/avatar.jpg?v=2"
                     class="topbar-avatar"
                     alt="Avatar">
                <div class="welcome">
                    Hồ sơ của <strong>${sessionScope.fullname}</strong>
                </div>
            </div>

            <a class="logout-btn" href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
        </div>

        <main class="content studio-content">
            <section class="profile-hero-v2">
                <div class="identity-card">
                    <img src="<%= request.getContextPath() %>/assets/images/avatar.jpg?v=2"
                         class="profile-avatar-img"
                         alt="Avatar">
                    <div>
                        <span>Store Administrator</span>
                        <h1>${sessionScope.fullname}</h1>
                        <p>MSSV ${sessionScope.studentId}</p>
                    </div>
                </div>

                <div class="profile-summary-card">
                    <span>Tài khoản</span>
                    <strong>${sessionScope.username}</strong>
                    <p>Người đang quản lý danh mục sản phẩm của UTEx Store.</p>
                </div>
            </section>

            <section class="profile-layout-v2 profile-clean-layout">
                <div class="profile-detail-panel">
                    <div class="panel-heading">
                        <span>Thông tin cá nhân</span>
                        <strong>Hồ sơ quản trị</strong>
                    </div>

                    <div class="detail-grid">
                        <div class="detail-item">
                            <span>Họ và tên</span>
                            <strong>${sessionScope.fullname}</strong>
                        </div>

                        <div class="detail-item">
                            <span>Mã số sinh viên</span>
                            <strong>${sessionScope.studentId}</strong>
                        </div>

                        <div class="detail-item">
                            <span>Tên đăng nhập</span>
                            <strong>${sessionScope.username}</strong>
                        </div>

                        <div class="detail-item">
                            <span>Vai trò</span>
                            <strong>Quản trị cửa hàng</strong>
                        </div>
                    </div>
                </div>

                <div class="access-panel profile-note">
                    <div class="panel-heading">
                        <span>Điều hướng</span>
                        <strong>Làm việc tiếp</strong>
                    </div>

                    <p>
                        Truy cập nhanh vào khu vực sản phẩm để cập nhật danh mục, ảnh đại diện
                        và tên các dòng iPhone đang kinh doanh.
                    </p>

                    <div class="profile-actions-v2">
                        <a class="btn btn-primary" href="${pageContext.request.contextPath}/admin/category/list">
                            Mở sản phẩm
                        </a>
                        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/home">
                            Về tổng quan
                        </a>
                    </div>
                </div>
            </section>
        </main>
    </div>
</div>

</body>
</html>
