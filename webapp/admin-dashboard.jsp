<%@ include file="header.jsp" %>

<div class="row mb-4">
    <div class="col-md-12">
        <h2 class="fw-bold text-dark"><i class="bi bi-speedometer2"></i> Admin Dashboard</h2>
        <p class="text-muted">Overview of your product inventory and quick actions.</p>
    </div>
</div>

<div class="row">
    <!-- Stat Card -->
    <div class="col-md-4 mb-4">
        <div class="card shadow-sm border-0 border-start border-primary border-5">
            <div class="card-body py-4">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="text-uppercase text-muted fw-bold mb-1">Total Products</h6>
                        <h2 class="fw-bold mb-0"><%= request.getAttribute("totalProducts") != null ? request.getAttribute("totalProducts") : "0" %></h2>
                    </div>
                    <i class="bi bi-box2 text-primary fs-1 opacity-50"></i>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="row">
    <div class="col-md-6">
        <div class="card shadow-sm border-0">
            <div class="card-body p-4 text-center">
                <i class="bi bi-plus-circle text-success fs-1 mb-3"></i>
                <h5 class="fw-bold">Add New Product</h5>
                <p class="text-muted small">Register a new item into the inventory system.</p>
                <a href="<%=request.getContextPath()%>/new" class="btn btn-success px-4">Create Product</a>
            </div>
        </div>
    </div>
    <div class="col-md-6">
        <div class="card shadow-sm border-0">
            <div class="card-body p-4 text-center">
                <i class="bi bi-table text-primary fs-1 mb-3"></i>
                <h5 class="fw-bold">Manage Inventory</h5>
                <p class="text-muted small">View, update pricing, or remove existing products.</p>
                <a href="<%=request.getContextPath()%>/list" class="btn btn-primary px-4">View All Products</a>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
