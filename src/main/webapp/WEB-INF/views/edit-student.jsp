<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Student</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="d-flex flex-column min-vh-100 bg-light">
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
        <div class="container">
            <a class="navbar-brand" href="/">Student Course App</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav">
                    <li class="nav-item"><a class="nav-link" href="/">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="/addStudent">Add Student</a></li>
                    <li class="nav-item"><a class="nav-link" href="/courses">Courses</a></li>
                    <li class="nav-item"><a class="nav-link" href="/addCourse">Add Course</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-5 col-md-6 flex-grow-1">
        <div class="card p-4 shadow border-0">
            <h2 class="text-center mb-4">Update Student</h2>
            <form action="/updateStudent" method="POST">
                <input type="hidden" name="id" value="${student.id}" />
                
                <div class="mb-3">
                    <label class="form-label">Name:</label>
                    <input type="text" class="form-control" name="name" value="${student.name}" required/>
                </div>
                
                <div class="mb-3">
                    <label class="form-label">Email:</label>
                    <input type="email" class="form-control" name="email" value="${student.email}" required/>
                </div>
                
                <div class="mb-4">
                    <label class="form-label">Course:</label>
                    <select class="form-select" name="course.id" required>
                        <option value="">-- Select Course --</option>
                        <c:forEach var="course" items="${courses}">
                            <option value="${course.id}" ${course.id == student.course.id ? 'selected' : ''}>${course.title}</option>
                        </c:forEach>
                    </select>
                </div>
                
                <button type="submit" class="btn btn-success w-100">Update Student</button>
            </form>
            <div class="text-center mt-3">
                <a href="/" class="text-decoration-none">Back to Student List</a>
            </div>
        </div>
    </div>

    <footer class="text-center mt-5 p-3 bg-white mt-auto border-top">
        <p class="mb-0">&copy; 2026 Student Course App</p>
    </footer>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
