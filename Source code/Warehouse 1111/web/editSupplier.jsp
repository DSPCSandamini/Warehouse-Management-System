<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
    }

    int id = Integer.parseInt(request.getParameter("id"));
    String name = "", contact = "", phone = "", email = "", address = "";

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:4306/warehouse_db", "root", "");
        PreparedStatement ps = conn.prepareStatement("SELECT * FROM suppliers WHERE id=?");
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            name = rs.getString("name");
            contact = rs.getString("contact_person");
            phone = rs.getString("phone");
            email = rs.getString("email");
            address = rs.getString("address");
        }
        conn.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Supplier</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f7fa;
            margin: 0;
            padding: 20px;
            color: #333;
        }
        .edit-container {
            max-width: 600px;
            margin: 30px auto;
            padding: 30px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 15px rgba(0, 0, 0, 0.1);
        }
        h2 {
            color: #e69900;
            text-align: center;
            margin-bottom: 25px;
            padding-bottom: 10px;
            border-bottom: 2px solid #e69900;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #2c3e50;
        }
        .form-group input, 
        .form-group textarea {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 16px;
            box-sizing: border-box;
            transition: all 0.3s;
        }
        .form-group textarea {
            min-height: 100px;
            resize: vertical;
        }
        .form-group input:focus, 
        .form-group textarea:focus {
            border-color: #e69900;
            outline: none;
            box-shadow: 0 0 0 3px rgba(230, 153, 0, 0.1);
        }
        .btn-submit {
            background-color: #e69900;
            color: white;
            border: none;
            padding: 14px 20px;
            font-size: 16px;
            border-radius: 4px;
            cursor: pointer;
            width: 100%;
            transition: all 0.3s;
            font-weight: 600;
            margin-top: 10px;
        }
        .btn-submit:hover {
            background-color: #cc8800;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(230, 153, 0, 0.2);
        }
        .back-link {
            display: inline-block;
            margin-top: 20px;
            color: #e69900;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s;
        }
        .back-link:hover {
            color: #cc8800;
            text-decoration: underline;
            transform: translateX(-3px);
        }
        .back-link i {
            margin-right: 5px;
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <div class="edit-container">
        <h2>Edit Supplier</h2>
        <form method="post" action="SupplierServlet">
            <input type="hidden" name="action" value="update" />
            <input type="hidden" name="id" value="<%= id %>" />
            
            <div class="form-group">
                <label>Supplier Name</label>
                <input type="text" name="name" value="<%= name %>" required>
            </div>
            
            <div class="form-group">
                <label>Contact Person</label>
                <input type="text" name="contact_person" value="<%= contact %>" required>
            </div>
            
            <div class="form-group">
                <label>Phone Number</label>
                <input type="text" name="phone" value="<%= phone %>" required>
            </div>
            
            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email" value="<%= email %>" required>
            </div>
            
            <div class="form-group">
                <label>Physical Address</label>
                <textarea name="address" required><%= address %></textarea>
            </div>
            
            <button type="submit" class="btn-submit">Update Supplier</button>
        </form>
        
        <a href="manageSuppliers.jsp" class="back-link"><i class="fas fa-arrow-left"></i>Back to Supplier List</a>
    </div>
</body>
</html>