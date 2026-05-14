<%@ page import="java.util.List" %>
<%@ page import="com.productapp.model.Product" %>
<%@ include file="header.jsp" %>

<div class="d-flex justify-content-between align-items-center mb-4">
    <h3 class="fw-bold text-dark"><i class="bi bi-list-ul"></i> Product Inventory</h3>
    <a href="<%=request.getContextPath()%>/new" class="btn btn-success"><i class="bi bi-plus-lg"></i> Add New</a>
</div>

<% 
    List<Product> products = (List<Product>) request.getAttribute("listProducts");
    if(products != null && !products.isEmpty()) {
        String currentCategory = "";
        
        for(Product p : products) {
            // Check if we need to start a new category group
            if(!p.getCategory().equals(currentCategory)) {
                // If it's not the first category, close the previous table
                if(!currentCategory.isEmpty()) {
%>
                    </tbody>
                </table>
            </div>
        </div>
<%
                }
                currentCategory = p.getCategory();
%>
        <div class="card shadow-sm border-0 mb-4">
            <div class="card-header bg-dark text-white fw-bold py-3 fs-5">
                <i class="bi bi-tags me-2"></i> Category: <%= currentCategory %>
            </div>
            <div class="card-body p-0">
                <table class="table table-hover table-striped mb-0 align-middle">
                    <thead class="table-light">
                        <tr>
                            <th class="ps-4" style="width: 10%;">ID</th>
                            <th style="width: 25%;">Product Name</th>
                            <th style="width: 35%;">Description</th>
                            <th style="width: 10%;">Price</th>
                            <th style="width: 10%;">Stock</th>
                            <th class="text-center" style="width: 10%;">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
<%
            }
%>
                <tr>
                    <td class="ps-4 fw-bold text-secondary">#<%= p.getId() %></td>
                    <td class="fw-bold"><%= p.getName() %></td>
                    <td class="text-muted"><%= p.getDescription() %></td>
                    <td class="text-success fw-bold">$<%= String.format("%.2f", p.getPrice()) %></td>
                    <td>
                        <span class="badge <%= p.getStock() < 10 ? "bg-danger" : "bg-primary" %> rounded-pill px-3">
                            <%= p.getStock() %> units
                        </span>
                    </td>
                    <td class="text-center">
                        <a href="edit?id=<%= p.getId() %>" class="btn btn-sm btn-outline-primary me-2"><i class="bi bi-pencil-square"></i></a>
                        <a href="delete?id=<%= p.getId() %>" class="btn btn-sm btn-outline-danger" onclick="return confirm('Are you sure you want to delete this product?');"><i class="bi bi-trash"></i></a>
                    </td>
                </tr>
<% 
        } // end for
%>
            </tbody>
        </table>
    </div>
</div>
<%
    } else { 
%>
<div class="card shadow-sm border-0">
    <div class="card-body text-center py-5 text-muted">
        <i class="bi bi-box-seam fs-1 d-block mb-3 text-secondary"></i>
        <h5>No products found in inventory.</h5>
        <p>Click "Add New" to get started.</p>
    </div>
</div>
<% } %>

<%@ include file="footer.jsp" %>
