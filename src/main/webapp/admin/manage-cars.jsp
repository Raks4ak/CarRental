<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.carrental.model.Admin" %>
        <%@ page import="com.carrental.dao.CarDAO" %>
            <%@ page import="com.carrental.model.Car" %>
                <%@ page import="java.util.List" %>
                    <% Admin admin=(Admin) session.getAttribute("admin"); if (admin==null) {
                        response.sendRedirect("login.jsp"); return; } CarDAO carDAO=new CarDAO(); List<Car> cars =
                        carDAO.getAllCars();
                        %>
                        <!DOCTYPE html>
                        <html>

                        <head>
                            <title>Manage Cars - Car Rental System</title>
                            <link rel="stylesheet" href="../css/style.css">
                            <style>
                                /* Modal Styles */
                                .modal {
                                    display: none;
                                    position: fixed;
                                    z-index: 1;
                                    left: 0;
                                    top: 0;
                                    width: 100%;
                                    height: 100%;
                                    overflow: auto;
                                    background-color: rgba(0, 0, 0, 0.4);
                                }

                                .modal-content {
                                    background-color: #fefefe;
                                    margin: 5% auto;
                                    padding: 20px;
                                    border: 1px solid #888;
                                    width: 50%;
                                    border-radius: 8px;
                                }

                                .close {
                                    color: #aaa;
                                    float: right;
                                    font-size: 28px;
                                    font-weight: bold;
                                    cursor: pointer;
                                }

                                .close:hover,
                                .close:focus {
                                    color: black;
                                    text-decoration: none;
                                    cursor: pointer;
                                }
                            </style>
                            <script>
                                function openAddModal() {
                                    document.getElementById('addCarModal').style.display = "block";
                                }
                                function closeAddModal() {
                                    document.getElementById('addCarModal').style.display = "none";
                                }
                                // Close modal if clicked outside
                                window.onclick = function (event) {
                                    if (event.target == document.getElementById('addCarModal')) {
                                        closeAddModal();
                                    }
                                }
                            </script>
                        </head>

                        <body>
                            <nav class="navbar">
                                <div class="logo">CarRental Admin</div>
                                <div class="nav-links">
                                    <a href="dashboard.jsp">Dashboard</a>
                                    <a href="manage-cars.jsp" class="active">Manage Cars</a>
                                    <a href="manage-bookings.jsp">Manage Bookings</a>
                                    <a href="../auth?action=logout" class="btn btn-danger"
                                        style="padding: 5px 10px; font-size: 0.9rem;">Logout</a>
                                </div>
                            </nav>

                            <div class="container">
                                <div
                                    style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
                                    <h2>Manage Cars</h2>
                                    <button onclick="openAddModal()" class="btn btn-primary">Add New Car</button>
                                </div>

                                <% if(request.getParameter("success") !=null) { %>
                                    <div class="alert alert-success">
                                        <%= request.getParameter("success") %>
                                    </div>
                                    <% } %>

                                        <table>
                                            <thead>
                                                <tr>
                                                    <th>ID</th>
                                                    <th>Image</th>
                                                    <th>Brand & Model</th>
                                                    <th>Type</th>
                                                    <th>Price/Day</th>
                                                    <th>Status</th>
                                                    <th>Actions</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% for(Car car : cars) { %>
                                                    <tr>
                                                        <td>
                                                            <%= car.getId() %>
                                                        </td>
                                                        <td><img src="../images/<%= car.getImagePath() %>"
                                                                style="width: 50px; height: 30px; object-fit: cover;"
                                                                onerror="this.src='https://via.placeholder.com/50x30'">
                                                        </td>
                                                        <td>
                                                            <%= car.getBrand() %>
                                                                <%= car.getName() %> (<%= car.getModel() %>)
                                                        </td>
                                                        <td>
                                                            <%= car.getType() %>
                                                        </td>
                                                        <td>₹<%= car.getPricePerDay() %>
                                                        </td>
                                                        <td>
                                                            <%= car.getStatus() %>
                                                        </td>
                                                        <td>
                                                            <form action="../cars" method="post" style="display:inline;"
                                                                onsubmit="return confirm('Delete this car?');">
                                                                <input type="hidden" name="action" value="delete">
                                                                <input type="hidden" name="id"
                                                                    value="<%= car.getId() %>">
                                                                <button type="submit" class="btn btn-danger"
                                                                    style="padding: 5px 10px; font-size: 0.8rem;">Delete</button>
                                                            </form>
                                                            <!-- Edit could be implemented similarly with a modal or separate page -->
                                                        </td>
                                                    </tr>
                                                    <% } %>
                                            </tbody>
                                        </table>
                            </div>

                            <!-- Add Car Modal -->
                            <div id="addCarModal" class="modal">
                                <div class="modal-content">
                                    <span class="close" onclick="closeAddModal()">&times;</span>
                                    <h2>Add New Car</h2>
                                    <form action="../cars" method="post" enctype="multipart/form-data">
                                        <input type="hidden" name="action" value="add">
                                        <div class="form-group">
                                            <label>Brand</label>
                                            <input type="text" name="brand" required>
                                        </div>
                                        <div class="form-group">
                                            <label>Name</label>
                                            <input type="text" name="name" required>
                                        </div>
                                        <div class="form-group">
                                            <label>Model (Year)</label>
                                            <input type="text" name="model" required>
                                        </div>
                                        <div class="form-group">
                                            <label>Type</label>
                                            <select name="type" required>
                                                <option value="Sedan">Sedan</option>
                                                <option value="SUV">SUV</option>
                                                <option value="Hatchback">Hatchback</option>
                                                <option value="Luxury">Luxury</option>
                                            </select>
                                        </div>
                                        <div class="form-group">
                                            <label>Transmission</label>
                                            <select name="transmission" required>
                                                <option value="Automatic">Automatic</option>
                                                <option value="Manual">Manual</option>
                                            </select>
                                        </div>
                                        <div class="form-group">
                                            <label>Fuel Type</label>
                                            <select name="fuelType" required>
                                                <option value="Petrol">Petrol</option>
                                                <option value="Diesel">Diesel</option>
                                                <option value="Electric">Electric</option>
                                                <option value="Hybrid">Hybrid</option>
                                            </select>
                                        </div>
                                        <div class="form-group">
                                            <label>Price Per Day</label>
                                            <input type="number" step="0.01" name="price" required>
                                        </div>
                                        <div class="form-group">
                                            <label>Image</label>
                                            <input type="file" name="image" required>
                                        </div>
                                        <button type="submit" class="btn btn-primary" style="width: 100%;">Add
                                            Car</button>
                                    </form>
                                </div>
                            </div>
                        </body>

                        </html>