<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Student Dashboard</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Bootstrap Icons -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
  <!-- Animate.css for animations -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css">
  <!-- Custom CSS -->
  <link rel="stylesheet" href="styles.css">
  
  <style type="text/css">
  /* Main Layout & Structure */
body {
    font-family: 'Roboto', 'Segoe UI', 'Arial', sans-serif;
    background-color: #f8f9fa;
    color: #212529;
}

#sidebar {
    min-height: 100vh;
    background: linear-gradient(180deg, #2C3E50 0%, #1A252F 100%);
    transition: all 0.3s;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

.sidebar .nav-link {
    color: rgba(255, 255, 255, 0.75);
    padding: 0.8rem 1rem;
    margin: 0.2rem 0;
    border-radius: 5px;
    transition: all 0.3s;
}

.sidebar .nav-link:hover {
    color: white;
    background-color: rgba(255, 255, 255, 0.1);
}

.sidebar .nav-link.active {
    color: white;
    background-color: rgba(255, 255, 255, 0.2);
}

.profile-pic-container {
    width: 100px;
    height: 100px;
    margin: 0 auto;
    overflow: hidden;
    border: 3px solid rgba(255, 255, 255, 0.2);
    transition: all 0.3s;
}

.profile-pic-container:hover {
    border-color: rgba(255, 255, 255, 0.4);
}

#profile-pic {
    width: 100%;
    height: 100%;
    object-fit: contain;
}

.upload-overlay {
    bottom: 0;
    right: 0;
    background-color: rgba(0, 0, 0, 0.5);
    width: 30px;
    height: 30px;
    border-radius: 50%;
    display: flex;
    justify-content: center;
    align-items: center;
    cursor: pointer;
    opacity: 0;
    transition: opacity 0.3s;
}

.profile-pic-container:hover .upload-overlay {
    opacity: 1;
}

.upload-label {
    color: white;
    cursor: pointer;
    margin: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    width: 100%;
    height: 100%;
}

/* Content Area */
.main-content {
    transition: all 0.3s;
}

.card {
    transition: transform 0.3s, box-shadow 0.3s;
    border-radius: 8px;
}

.card:hover {
    transform: translateY(-3px);
    box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
}

/* Dashboard Components */
.progress {
    border-radius: 10px;
    overflow: hidden;
}

.progress-bar {
    transition: width 1s ease;
}

/* Notification Badge Animation */
@keyframes pulse {
    0% {
        transform: scale(0.95);
        box-shadow: 0 0 0 0 rgba(220, 53, 69, 0.7);
    }
    
    70% {
        transform: scale(1);
        box-shadow: 0 0 0 8px rgba(220, 53, 69, 0);
    }
    
    100% {
        transform: scale(0.95);
        box-shadow: 0 0 0 0 rgba(220, 53, 69, 0);
    }
}

.badge.bg-danger {
    animation: pulse 2s infinite;
}

/* Table Styles */
.table {
    vertical-align: middle;
}

.table tr {
    transition: background-color 0.3s;
}

.table-hover tbody tr:hover {
    background-color: rgba(0, 123, 255, 0.05);
}

/* Animation Timing Adjustments */
.animate__animated.animate__fadeIn {
    --animate-duration: 0.5s;
}

/* Edit Mode Styling */
.editable {
    position: relative;
    padding: 0.25rem 0.5rem;
    border-radius: 4px;
    transition: all 0.3s;
}

.editable:hover {
    background-color: rgba(0, 123, 255, 0.1);
}

.editable:hover::after {
    content: '\F4C9';
    font-family: 'bootstrap-icons';
    position: absolute;
    right: 5px;
    color: #6c757d;
}

.edit-mode .editable {
    border: 1px dashed #007bff;
    background-color: rgba(0, 123, 255, 0.05);
}

/* Custom Scrollbar */
::-webkit-scrollbar {
    width: 8px;
    height: 8px;
}

::-webkit-scrollbar-track {
    background: #f1f1f1;
    border-radius: 10px;
}

::-webkit-scrollbar-thumb {
    background: #c1c1c1;
    border-radius: 10px;
}

::-webkit-scrollbar-thumb:hover {
    background: #a8a8a8;
}

/* Responsive Adjustments */
@media (max-width: 767.98px) {
    #sidebar {
        position: fixed;
        z-index: 1050;
        width: 250px;
        left: -250px;
    }
    
    #sidebar.active {
        left: 0;
    }
    
    .sidebar-backdrop {
        display: none;
        position: fixed;
        top: 0;
        left: 0;
        width: 100vw;
        height: 100vh;
        background: rgba(0, 0, 0, 0.5);
        z-index: 1040;
    }
    
    #sidebar.active + .sidebar-backdrop {
        display: block;
    }
    
    .toggle-sidebar {
        display: block !important;
    }
}

@media (min-width: 768px) {
    .toggle-sidebar {
        display: none !important;
    }
}

/* Print Styles */
@media print {
    #sidebar, .top-header, .card-header button, .dropdown-toggle {
        display: none !important;
    }
    
    .main-content {
        width: 100% !important;
        margin-left: 0 !important;
    }
    
    .card {
        break-inside: avoid;
        box-shadow: none !important;
        border: 1px solid #dee2e6 !important;
    }
}

/* Loading States */
.loading {
    position: relative;
    pointer-events: none;
}

.loading::after {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background-color: rgba(255, 255, 255, 0.7);
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 10;
}

.loading::before {
    content: '';
    position: absolute;
    top: calc(50% - 20px);
    left: calc(50% - 20px);
    width: 40px;
    height: 40px;
    border: 4px solid rgba(0, 123, 255, 0.3);
    border-radius: 50%;
    border-top-color: #007bff;
    z-index: 11;
    animation: spin 1s linear infinite;
}

@keyframes spin {
    to {
        transform: rotate(360deg);
    }
}
  </style>
</head>

<body>
  <div class="container-fluid">
    <div class="row">
      <!-- Sidebar Navigation -->
      <nav id="sidebar" class="col-md-3 col-lg-2 d-md-block bg-dark sidebar collapse">
        <div class="position-sticky pt-3">
          <div class="text-center mb-4">
            <div class="profile-pic-container position-relative">
              <img id="profile-pic" src="https://i.pinimg.com/736x/20/17/d6/2017d6913cb3fb46bb715790780b64a7.jpg" alt="Profile Picture" class="img-fluid rounded-circle">
              <div class="upload-overlay position-absolute">
                <label for="profile-upload" class="upload-label">
                  <i class="bi bi-camera-fill"></i>
                </label>
                <input type="file" id="profile-upload" accept="image/*" class="d-none">
              </div>
            </div>
            <h5 id="user-name" class="text-light mt-3">John Doe</h5>
            <p id="user-id" class="text-secondary small">Student ID: 12345678</p>
          </div>

          <ul class="nav flex-column">
            <li class="nav-item">
              <a class="nav-link active" href="#" data-tab="dashboard">
                <i class="bi bi-speedometer2 me-2"></i>
                <span>Dashboard</span>
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="#" data-tab="academic">
                <i class="bi bi-book me-2"></i>
                <span>Academic</span>
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="#" data-tab="extracurricular">
                <i class="bi bi-trophy me-2"></i>
                <span>Extracurricular</span>
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="#" data-tab="financial">
                <i class="bi bi-cash-coin me-2"></i>
                <span>Financial</span>
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="#" data-tab="career">
                <i class="bi bi-briefcase me-2"></i>
                <span>Career</span>
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="#" data-tab="health">
                <i class="bi bi-heart-pulse me-2"></i>
                <span>Health & Wellness</span>
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="#" data-tab="settings">
                <i class="bi bi-gear me-2"></i>
                <span>Settings</span>
              </a>
            </li>
          </ul>

          <div class="mt-5 mb-3 text-center">
            <button id="logout-btn" class="btn btn-outline-light btn-sm">
              <i class="bi bi-box-arrow-right me-2"></i>Logout
            </button>
          </div>
        </div>
      </nav>

      <!-- Main Content Area -->
      <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
        <header class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
          <h1 class="h2">Student Dashboard</h1>
          <div class="d-flex">
            <div class="input-group me-3">
              <input type="text" class="form-control" placeholder="Search..." aria-label="Search">
              <button class="btn btn-outline-secondary" type="button" id="search-btn">
                <i class="bi bi-search"></i>
              </button>
            </div>
            <div class="dropdown position-relative">
              <button class="btn btn-outline-secondary position-relative" type="button" id="notification-btn" data-bs-toggle="dropdown" aria-expanded="false">
                <i class="bi bi-bell"></i>
                <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                  3
                </span>
              </button>
              <ul class="dropdown-menu dropdown-menu-end shadow" aria-labelledby="notification-btn">
                <li>
                  <a class="dropdown-item d-flex justify-content-between align-items-start" href="#">
                    <div>
                      <strong>New assignment in CS101</strong>
                      <div class="text-muted small">2 hours ago</div>
                    </div>
                    <span class="badge bg-primary rounded-pill">New</span>
                  </a>
                </li>
                <li>
                  <hr class="dropdown-divider">
                </li>
                <li>
                  <a class="dropdown-item d-flex justify-content-between align-items-start" href="#">
                    <div>
                      <strong>Tuition payment due in 7 days</strong>
                      <div class="text-muted small">Yesterday</div>
                    </div>
                    <span class="badge bg-primary rounded-pill">New</span>
                  </a>
                </li>
                <li>
                  <hr class="dropdown-divider">
                </li>
                <li>
                  <a class="dropdown-item d-flex justify-content-between align-items-start" href="#">
                    <div>
                      <strong>Career fair next week</strong>
                      <div class="text-muted small">3 days ago</div>
                    </div>
                  </a>
                </li>
                <li>
                  <hr class="dropdown-divider">
                </li>
                <li><a class="dropdown-item text-center" href="#">View all notifications</a></li>
              </ul>
            </div>
          </div>
        </header>

        <!-- Dashboard Tab (Default View) -->
        <section id="dashboard-tab" class="content-tab animate__animated animate__fadeIn">
          <div class="row mb-4">
            <!-- Quick Stats Cards -->
            <div class="col-md-3 mb-4">
              <div class="card h-100 border-0 shadow-sm">
                <div class="card-body">
                  <h5 class="card-title">Current GPA</h5>
                  <div class="d-flex align-items-center">
                    <h2 class="mb-0 me-2">3.75</h2>
                    <span class="text-success"><i class="bi bi-arrow-up-short"></i> 0.2</span>
                  </div>
                  <div class="progress mt-3" style="height: 5px;">
                    <div class="progress-bar bg-primary" role="progressbar" style="width: 85%;" aria-valuenow="85" aria-valuemin="0" aria-valuemax="100"></div>
                  </div>
                </div>
              </div>
            </div>

            <div class="col-md-3 mb-4">
              <div class="card h-100 border-0 shadow-sm">
                <div class="card-body">
                  <h5 class="card-title">Attendance</h5>
                  <div class="d-flex align-items-center">
                    <h2 class="mb-0 me-2">92%</h2>
                    <span class="text-danger"><i class="bi bi-arrow-down-short"></i> 3%</span>
                  </div>
                  <div class="progress mt-3" style="height: 5px;">
                    <div class="progress-bar bg-success" role="progressbar" style="width: 92%;" aria-valuenow="92" aria-valuemin="0" aria-valuemax="100"></div>
                  </div>
                </div>
              </div>
            </div>

            <div class="col-md-3 mb-4">
              <div class="card h-100 border-0 shadow-sm">
                <div class="card-body">
                  <h5 class="card-title">Credits Completed</h5>
                  <div class="d-flex align-items-center">
                    <h2 class="mb-0 me-2">64</h2>
                    <span class="text-muted">/ 120</span>
                  </div>
                  <div class="progress mt-3" style="height: 5px;">
                    <div class="progress-bar bg-info" role="progressbar" style="width: 53%;" aria-valuenow="53" aria-valuemin="0" aria-valuemax="100"></div>
                  </div>
                </div>
              </div>
            </div>

            <div class="col-md-3 mb-4">
              <div class="card h-100 border-0 shadow-sm">
                <div class="card-body">
                  <h5 class="card-title">Tuition Paid</h5>
                  <div class="d-flex align-items-center">
                    <h2 class="mb-0 me-2">75%</h2>
                    <span class="text-muted">$3,750 left</span>
                  </div>
                  <div class="progress mt-3" style="height: 5px;">
                    <div class="progress-bar bg-warning" role="progressbar" style="width: 75%;" aria-valuenow="75" aria-valuemin="0" aria-valuemax="100"></div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <div class="row">
            <!-- Course Schedule -->
            <div class="col-md-8 mb-4">
              <div class="card border-0 shadow-sm">
                <div class="card-header bg-white d-flex justify-content-between align-items-center">
                  <h5 class="mb-0">Current Courses</h5>
                  <div class="dropdown">
                    <button class="btn btn-sm btn-outline-secondary dropdown-toggle" type="button" id="courseDropdown" data-bs-toggle="dropdown" aria-expanded="false">
                      Spring 2025
                    </button>
                    <ul class="dropdown-menu" aria-labelledby="courseDropdown">
                      <li><a class="dropdown-item" href="#">Fall 2024</a></li>
                      <li><a class="dropdown-item" href="#">Summer 2024</a></li>
                    </ul>
                  </div>
                </div>
                <div class="card-body">
                  <div class="table-responsive">
                    <table class="table table-hover">
                      <thead>
                        <tr>
                          <th>Course</th>
                          <th>Instructor</th>
                          <th>Schedule</th>
                          <th>Grade</th>
                        </tr>
                      </thead>
                      <tbody>
                        <tr>
                          <td>CS301: Data Structures</td>
                          <td>Dr. Smith</td>
                          <td>MWF 10:00-11:15</td>
                          <td><span class="badge bg-success">A</span></td>
                        </tr>
                        <tr>
                          <td>MATH241: Linear Algebra</td>
                          <td>Prof. Johnson</td>
                          <td>TR 13:00-14:30</td>
                          <td><span class="badge bg-primary">B+</span></td>
                        </tr>
                        <tr>
                          <td>ENG210: Technical Writing</td>
                          <td>Dr. Williams</td>
                          <td>MWF 14:00-15:15</td>
                          <td><span class="badge bg-warning text-dark">C</span></td>
                        </tr>
                        <tr>
                          <td>PHYS201: Physics II</td>
                          <td>Dr. Garcia</td>
                          <td>TR 9:30-11:00</td>
                          <td><span class="badge bg-success">A-</span></td>
                        </tr>
                      </tbody>
                    </table>
                  </div>
                </div>
              </div>
            </div>

            <!-- Upcoming Events -->
            <div class="col-md-4 mb-4">
              <div class="card border-0 shadow-sm">
                <div class="card-header bg-white">
                  <h5 class="mb-0">Upcoming Events</h5>
                </div>
                <div class="card-body p-0">
                  <ul class="list-group list-group-flush">
                    <li class="list-group-item d-flex justify-content-between align-items-center p-3">
                      <div>
                        <div class="d-flex align-items-center">
                          <i class="bi bi-calendar-event text-primary me-2"></i>
                          <strong>Physics Midterm</strong>
                        </div>
                        <small class="text-muted">Mar 15, 2025 • 9:30 AM</small>
                      </div>
                      <span class="badge bg-danger rounded-pill">2 days</span>
                    </li>
                    <li class="list-group-item d-flex justify-content-between align-items-center p-3">
                      <div>
                        <div class="d-flex align-items-center">
                          <i class="bi bi-file-text text-success me-2"></i>
                          <strong>CS301 Project Due</strong>
                        </div>
                        <small class="text-muted">Mar 20, 2025 • 11:59 PM</small>
                      </div>
                      <span class="badge bg-warning text-dark rounded-pill">1 week</span>
                    </li>
                    <li class="list-group-item d-flex justify-content-between align-items-center p-3">
                      <div>
                        <div class="d-flex align-items-center">
                          <i class="bi bi-building text-info me-2"></i>
                          <strong>Tech Career Fair</strong>
                        </div>
                        <small class="text-muted">Mar 25, 2025 • 1:00 PM</small>
                      </div>
                      <span class="badge bg-info rounded-pill">2 weeks</span>
                    </li>
                    <li class="list-group-item d-flex justify-content-between align-items-center p-3">
                      <div>
                        <div class="d-flex align-items-center">
                          <i class="bi bi-cash text-danger me-2"></i>
                          <strong>Tuition Payment Due</strong>
                        </div>
                        <small class="text-muted">Apr 1, 2025</small>
                      </div>
                      <span class="badge bg-secondary rounded-pill">3 weeks</span>
                    </li>
                  </ul>
                </div>
                <div class="card-footer bg-white text-center">
                  <a href="#" class="btn btn-sm btn-outline-primary">View Full Calendar</a>
                </div>
              </div>
            </div>
          </div>
        </section>

        <!-- Other tabs would go here, initially hidden -->
        <section id="academic-tab" class="content-tab d-none animate__animated animate__fadeIn">
          <!-- Academic content here -->
        </section>

        <section id="extracurricular-tab" class="content-tab d-none animate__animated animate__fadeIn">
          <!-- Extracurricular content here -->
        </section>

        <section id="financial-tab" class="content-tab d-none animate__animated animate__fadeIn">
          <!-- Financial content here -->
        </section>

        <section id="career-tab" class="content-tab d-none animate__animated animate__fadeIn">
          <!-- Career content here -->
        </section>

        <section id="health-tab" class="content-tab d-none animate__animated animate__fadeIn">
          <!-- Health & Wellness content here -->
        </section>

        <section id="settings-tab" class="content-tab d-none animate__animated animate__fadeIn">
          <!-- Settings content here -->
        </section>
      </main>
    </div>
  </div>

  <!-- Bootstrap Bundle with Popper -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
  <!-- Custom JavaScript -->
  <script src="script.js"></script>
</body>

</html>