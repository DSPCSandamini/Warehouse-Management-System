<%@ page import="java.util.*, model.Warehouse, dao.WarehouseDAO" %>
<%@ page session="true" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
    }

    WarehouseDAO dao = new WarehouseDAO();
    List<Warehouse> list = dao.getAll();
%>
<!DOCTYPE html>
<html>
<head>
    <title>View Warehouses</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            margin: 20px;
            line-height: 1.6;
        }
        
        h2 {
            color: #e69900;
            border-bottom: 2px solid #e69900;
            padding-bottom: 10px;
            margin-bottom: 20px;
            font-size: 1.8rem;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 25px 0;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            background: white;
            border-radius: 8px;
            overflow: hidden;
        }
        
        th {
            background-color: #e69900;
            color: white;
            padding: 14px 16px;
            text-align: left;
            font-weight: 600;
        }
        
        td {
            padding: 12px 16px;
            border-bottom: 1px solid #f0f0f0;
        }
        
        tr:nth-child(even) {
            background-color: #fafafa;
        }
        
        tr:hover {
            background-color: #fff8e6;
        }
        
        .action-links {
            display: flex;
            gap: 15px;
        }
        
        .action-link {
            color: #e69900;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s;
            padding: 6px 10px;
            border-radius: 4px;
            display: inline-flex;
            align-items: center;
        }
        
        .action-link:hover {
            background-color: #fff0cc;
            text-decoration: none;
        }
        
        .action-link.delete {
            color: #e74c3c;
        }
        
        .action-link.delete:hover {
            background-color: #fdecea;
        }
        
        .btn-back {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #e69900;
            color: white;
            border-radius: 4px;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s;
            box-shadow: 0 2px 5px rgba(230, 153, 0, 0.2);
        }
        
        .btn-back:hover {
            background-color: #cc8800;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(230, 153, 0, 0.3);
            text-decoration: none;
        }
        
        .btn-back i {
            margin-right: 8px;
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <h2><i class="fas fa-warehouse"></i> Warehouse Inventory</h2>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Location</th>
                <th>Name</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <% for (Warehouse w : list) { %>
            <tr>
                <td><%= w.getId() %></td>
                <td><%= w.getLocation() %></td>
                <td><strong><%= w.getName() %></strong></td>
                <td>
                    <div class="action-links">
                        <a href="editWarehouse.jsp?id=<%= w.getId() %>" class="action-link">
                            <i class="fas fa-edit"></i> Edit
                        </a>
                        <a href="warehouse?action=delete&id=<%= w.getId() %>" 
                           class="action-link delete"
                           onclick="return confirm('Are you sure you want to delete this warehouse?')">
                            <i class="fas fa-trash-alt"></i> Delete
                        </a>
                    </div>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
    <a href="dashboard.jsp" class="btn-back">
        <i class="fas fa-arrow-left"></i> Back to Dashboard
    </a>
</body>
</html>