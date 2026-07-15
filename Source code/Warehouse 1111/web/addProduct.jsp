<%@ page session="true" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Product | Warehouse Management</title>
    <style>
        /* ==== Global Styles ==== */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            margin: 0;
            padding: 0;
            color: #333;
            line-height: 1.6;
        }
        
        /* ==== Header Styles ==== */
        .header {
            background: linear-gradient(135deg, #e69900 0%, #cc8800 100%);
            color: white;
            padding: 20px 0;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
            margin-bottom: 40px;
        }
        
        .header h1 {
            margin: 0;
            text-align: center;
            font-size: 28px;
            font-weight: 600;
            letter-spacing: 0.5px;
        }
        
        /* ==== Main Container ==== */
        .container {
            max-width: 600px;
            margin: 0 auto 40px;
            padding: 40px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
        }
        
        h2 {
            color: #e69900;
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 2px solid #f0f0f0;
            font-size: 24px;
            font-weight: 500;
        }
        
        /* ==== Form Styles ==== */
        .form-group {
            margin-bottom: 25px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 10px;
            font-weight: 600;
            color: #5a4a78;
            font-size: 15px;
        }
        
        .form-group input[type="text"],
        .form-group input[type="number"] {
            width: 100%;
            padding: 14px;
            border: 1px solid #e0e0e0;
            border-radius: 6px;
            font-size: 16px;
            box-sizing: border-box;
            transition: all 0.3s;
            background-color: #f9f9f9;
        }
        
        .form-group input[type="text"]:focus,
        .form-group input[type="number"]:focus {
            border-color: #e69900;
            background-color: white;
            outline: none;
            box-shadow: 0 0 0 3px rgba(230, 153, 0, 0.15);
        }
        
        /* ==== Button Styles ==== */
        .btn {
            display: inline-block;
            padding: 14px 28px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s;
            text-align: center;
            font-size: 16px;
            letter-spacing: 0.5px;
        }
        
        .btn-primary {
            background-color: #e69900;
            color: white;
            width: 100%;
            box-shadow: 0 4px 8px rgba(230, 153, 0, 0.3);
        }
        
        .btn-primary:hover {
            background-color: #cc8800;
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(230, 153, 0, 0.35);
        }
        
        .btn-secondary {
            background-color: #f0f0f0;
            color: #5a4a78;
            text-decoration: none;
            padding: 12px 24px;
            margin-top: 20px;
            display: inline-block;
            border: 1px solid #e0e0e0;
        }
        
        .btn-secondary:hover {
            background-color: #e0e0e0;
            color: #443a5e;
        }
        
        /* ==== Responsive Design ==== */
        @media (max-width: 768px) {
            .container {
                padding: 30px;
                margin: 20px;
            }
            
            .header h1 {
                font-size: 24px;
            }
            
            h2 {
                font-size: 22px;
            }
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>Warehouse Management System</h1>
    </div>
    
    <div class="container">
        <h2>Add New Product</h2>
        
        <form action="product" method="post">
            <input type="hidden" name="action" value="add">
            
            <div class="form-group">
                <label for="name">Product Name</label>
                <input type="text" id="name" name="name" required placeholder="Enter product name">
            </div>
            
            <div class="form-group">
                <label for="description">Description</label>
                <input type="text" id="description" name="description" placeholder="Enter product description">
            </div>
            
            <div class="form-group">
                <label for="quantity">Quantity</label>
                <input type="number" id="quantity" name="quantity" required placeholder="Enter quantity">
            </div>
            
            <div class="form-group">
                <label for="price">Price (LKR)</label>
                <input type="number" id="price" name="price" step="0.01" required placeholder="0.00">
            </div>
            
            <div class="form-group">
                <label for="warehouse_id">Warehouse ID</label>
                <input type="number" id="warehouse_id" name="warehouse_id" required placeholder="Enter warehouse ID">
            </div>
            
            <button type="submit" class="btn btn-primary">Add Product</button>
        </form>
        
        <div style="text-align: center; margin-top: 30px;">
            <a href="dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
        </div>
    </div>
</body>
</html>