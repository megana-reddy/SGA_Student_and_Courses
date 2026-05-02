<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Course</title>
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
                    <li class="nav-item"><a class="nav-link active" href="/addCourse">Add Course</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-5 col-md-6 flex-grow-1">
        <div class="card p-4 shadow border-0">
            <h2 class="text-center mb-4">Add New Course</h2>
            <form action="/saveCourse" method="POST">
                <div class="mb-3">
                    <label class="form-label">Title:</label>
                    <input type="text" class="form-control" name="title" required/>
                </div>
                
                <div class="mb-4">
                    <label class="form-label">Description:</label>
                    <textarea class="form-control" name="description" rows="3" required></textarea>
                </div>
                
                <button type="submit" class="btn btn-success w-100">Save Course</button>
            </form>
            <div class="text-center mt-3">
                <a href="/courses" class="text-decoration-none">Back to Course List</a>
            </div>
        </div>
    </div>

    <footer class="text-center mt-5 p-3 bg-white mt-auto border-top">
        <p class="mb-0">&copy; 2026 Student Course App</p>
    </footer>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
