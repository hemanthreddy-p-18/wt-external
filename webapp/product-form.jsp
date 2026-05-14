<%@ page import="com.productapp.model.Product" %>
<%@ include file="header.jsp" %>

<%
    Product product = (Product) request.getAttribute("product");
    boolean isEdit = (product != null);
%>

<div class="row justify-content-center">
    <div class="col-md-8">
        <div class="card shadow-sm border-0 mt-3">
            <div class="card-header bg-white border-bottom-0 pt-4 pb-0">
                <h4 class="fw-bold text-dark">
                    <i class="bi <%= isEdit ? "bi-pencil-square text-primary" : "bi-plus-circle text-success" %>"></i> 
                    <%= isEdit ? "Edit Product" : "Add New Product" %>
                </h4>
            </div>
            <div class="card-body p-4">
                <!-- Using Bootstrap's was-validated class via JS for custom validation styling -->
                <form action="<%= isEdit ? "update" : "insert" %>" method="post" class="needs-validation" novalidate>
                    
                    <% if(isEdit) { %>
                        <input type="hidden" name="id" value="<%= product.getId() %>" />
                    <% } %>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Product Name</label>
                        <input type="text" class="form-control bg-light" name="name" 
                               value="<%= isEdit ? product.getName() : "" %>" required minlength="3" maxlength="100">
                        <div class="invalid-feedback">Please provide a product name (at least 3 characters).</div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Description</label>
                        <textarea class="form-control bg-light" name="description" rows="3" required minlength="10" maxlength="250"><%= isEdit ? product.getDescription() : "" %></textarea>
                        <div class="invalid-feedback">Description must be at least 10 characters long.</div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Category</label>
                        <select class="form-select bg-light" name="category" required>
                            <option value="" disabled <%= !isEdit ? "selected" : "" %>>Select a category...</option>
                            <option value="Electronics" <%= (isEdit && "Electronics".equals(product.getCategory())) ? "selected" : "" %>>Electronics</option>
                            <option value="Clothing" <%= (isEdit && "Clothing".equals(product.getCategory())) ? "selected" : "" %>>Clothing</option>
                            <option value="Home & Kitchen" <%= (isEdit && "Home & Kitchen".equals(product.getCategory())) ? "selected" : "" %>>Home & Kitchen</option>
                            <option value="Books" <%= (isEdit && "Books".equals(product.getCategory())) ? "selected" : "" %>>Books</option>
                            <option value="Other" <%= (isEdit && "Other".equals(product.getCategory())) ? "selected" : "" %>>Other</option>
                        </select>
                        <div class="invalid-feedback">Please select a valid category.</div>
                    </div>

                    <div class="row mb-4">
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Price ($)</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0">$</span>
                                <input type="number" step="0.01" min="0.01" class="form-control bg-light border-start-0" name="price" 
                                       value="<%= isEdit ? product.getPrice() : "" %>" required>
                                <div class="invalid-feedback">Price must be greater than $0.</div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Stock Quantity</label>
                            <input type="number" min="0" step="1" class="form-control bg-light" name="stock" 
                                   value="<%= isEdit ? product.getStock() : "" %>" required>
                            <div class="invalid-feedback">Stock quantity cannot be negative.</div>
                        </div>
                    </div>

                    <div class="d-flex justify-content-end border-top pt-4">
                        <a href="<%=request.getContextPath()%>/list" class="btn btn-light me-2 px-4">Cancel</a>
                        <button type="submit" class="btn <%= isEdit ? "btn-primary" : "btn-success" %> px-4">
                            <%= isEdit ? "Update Product" : "Save Product" %>
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    // Bootstrap validation script
    (function () {
      'use strict'
      var forms = document.querySelectorAll('.needs-validation')
      Array.prototype.slice.call(forms)
        .forEach(function (form) {
          form.addEventListener('submit', function (event) {
            if (!form.checkValidity()) {
              event.preventDefault()
              event.stopPropagation()
            }
            form.classList.add('was-validated')
          }, false)
        })
    })()
</script>

<%@ include file="footer.jsp" %>
