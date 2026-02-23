<%@ Page Title="About Us | PSAU Stay" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="PSAUStay.About" %>

<asp:Content ID="ContentAbout" ContentPlaceHolderID="MainContent" runat="server">

    <!-- HERO HEADER -->
    <div class="about-header text-center py-5 mb-5">
        <div class="container">
            <h1 class="display-4 fw-bold">About PSAU Stay</h1>
            <p class="lead text-white-50 mt-3">
                The Official University Accommodation Platform of the University
            </p>

            <nav aria-label="breadcrumb">
                <ol class="breadcrumb justify-content-center bg-transparent">
                    <li class="breadcrumb-item">
                        <a href="Default.aspx" class="text-white-50">Home</a>
                    </li>
                    <li class="breadcrumb-item active text-white" aria-current="page">
                        About Us
                    </li>
                </ol>
            </nav>
        </div>
    </div>

    <!-- ABOUT SECTION -->
    <section class="container mb-5">
        <div class="row align-items-center g-5 mb-5">

            <div class="col-lg-6">
                <img src="Images/hostel.jpg" class="img-fluid rounded-4 shadow-lg" />
            </div>

            <div class="col-lg-6">
                <h2 class="section-title mb-4">Comfort. Security. Convenience.</h2>

                <p class="lead text-secondary">
                    PSAU Stay is a university-managed digital accommodation system designed 
                    to provide safe, affordable, and accessible lodging for students, faculty, 
                    staff, and visiting guests.
                </p>

                <p class="lead text-secondary">
                    Located within the Pampanga State Agricultural University campus, 
                    PSAU Stay ensures a secure and peaceful environment ideal for 
                    academic programs, institutional events, and extended stays.
                </p>

                <p class="lead text-secondary">
                    Our online booking platform allows users to conveniently reserve rooms, 
                    manage accommodations, and coordinate requests through a seamless 
                    and efficient system.
                </p>

                <a href="Booking.aspx" class="btn btn-psau-gold btn-lg mt-3">
                    <i class="bi bi-calendar-check me-2"></i>Book a Room
                </a>
            </div>
        </div>

        <!-- FEATURES -->
        <div class="row g-4 mt-4 text-center">
            <div class="col-md-4">
                <div class="feature-card p-4 shadow-sm h-100">
                    <i class="bi bi-shield-check fs-1 feature-icon"></i>
                    <h5 class="fw-bold mt-3">Safe & Secure</h5>
                    <p class="small text-muted">
                        24/7 campus security, monitored facilities, and controlled access 
                        to ensure your safety and peace of mind.
                    </p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="feature-card p-4 shadow-sm h-100">
                    <i class="bi bi-geo-alt fs-1 feature-icon"></i>
                    <h5 class="fw-bold mt-3">Prime Campus Location</h5>
                    <p class="small text-muted">
                        Strategically situated within PSAU for easy access to 
                        academic buildings and university facilities.
                    </p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="feature-card p-4 shadow-sm h-100">
                    <i class="bi bi-stars fs-1 feature-icon"></i>
                    <h5 class="fw-bold mt-3">Modern Amenities</h5>
                    <p class="small text-muted">
                        Clean, well-maintained rooms equipped with essential 
                        amenities for a comfortable stay.
                    </p>
                </div>
            </div>
        </div>
    </section>

    <!-- WHY CHOOSE SECTION -->
    <section class="bg-light py-5">
        <div class="container text-center">
            <h2 class="section-title mb-5">Why Choose PSAU Stay?</h2>

            <div class="row g-4">
                <div class="col-md-3">
                    <h3 class="fw-bold text-success">100%</h3>
                    <p class="text-muted small">Campus-Secured Environment</p>
                </div>

                <div class="col-md-3">
                    <h3 class="fw-bold text-success">24/7</h3>
                    <p class="text-muted small">Security & Monitoring</p>
                </div>

                <div class="col-md-3">
                    <h3 class="fw-bold text-success">Easy</h3>
                    <p class="text-muted small">Online Booking System</p>
                </div>

                <div class="col-md-3">
                    <h3 class="fw-bold text-success">Reliable</h3>
                    <p class="text-muted small">University-Managed Facility</p>
                </div>
            </div>
        </div>
    </section>

    <!-- MISSION & VISION -->
    <section class="container py-5">
        <div class="row g-5">
            <div class="col-md-6">
                <h3 class="section-title">Our Vision</h3>
                <p class="text-muted mt-3">
                    To be the preferred campus accommodation provider that supports 
                    academic excellence, institutional programs, and community engagement 
                    at the University.
                </p>
            </div>

            <div class="col-md-6">
                <h3 class="section-title">Our Mission</h3>
                <p class="text-muted mt-3">
                    To deliver safe, affordable, and accessible lodging services through 
                    a secure and efficient digital platform that enhances the overall 
                    university experience.
                </p>
            </div>
        </div>
    </section>

    <!-- DEVELOPMENT TEAM -->
    <section class="container py-5 border-top">
        <div class="text-center mb-5">
            <h2 class="section-title">Development Team</h2>
            <p class="text-muted">
                Developed and maintained by the Information Systems Development Team of PSAU.
            </p>
        </div>

        <div class="row g-4 justify-content-center">

            <!-- Developer Cards -->
            <div class="col-md-3">
                <div class="dev-card text-center p-4">
                    <img src="Uploads/Jun.png" class="rounded-circle mb-3" alt="Pablo Jr. N. Mercado" width="100" />
                    <h6 class="fw-bold">Pablo Jr. N. Mercado</h6>
                    <small class="text-muted">Hotel Systems Consultant</small>
                </div>
            </div>

            <div class="col-md-3">
                <div class="dev-card text-center p-4">
                    <img src="Uploads/Paul.jpg" class="rounded-circle mb-3" alt="Paul Michael S. Torres" width="100" />
                    <h6 class="fw-bold">Paul Michael S. Torres</h6>
                    <small class="text-muted">Lead System Developer</small>
                </div>
            </div>

            <div class="col-md-3">
                <div class="dev-card text-center p-4">
                    <div class="dev-avatar bg-warning text-dark mx-auto mb-3">MM</div>
                    <h6 class="fw-bold">Marcus Ivan Miranda</h6>
                    <small class="text-muted">System Co-Developer</small>
                </div>
            </div>

            <div class="col-md-3">
                <div class="dev-card text-center p-4">
                    <div class="dev-avatar bg-secondary mx-auto mb-3">KD</div>
                    <h6 class="fw-bold">Kenard Vincent N. Ducut</h6>
                    <small class="text-muted">System Co-Developer</small>
                </div>
            </div>

        </div>

        <div class="text-center mt-5 pt-4 border-top">
            <small class="text-muted">
                PSAU Stay System v1.0 | © 2026 Pampanga State Agricultural University | MIS Department
            </small>
        </div>
    </section>

    <style>
        .about-header {
            background: linear-gradient(rgba(27,94,32,0.9), rgba(13,59,16,0.95)),
                        url('Images/hostel.jpg') center/cover no-repeat;
            color: white;
        }

        .section-title {
            font-weight: 700;
            color: var(--psau-green);
            position: relative;
            display: inline-block;
            padding-bottom: 10px;
        }

        .section-title::after {
            content: '';
            position: absolute;
            width: 70px;
            height: 4px;
            background: var(--psau-gold);
            bottom: 0;
            left: 0;
            border-radius: 3px;
        }

        .feature-card,
        .dev-card {
            border-radius: 20px;
            border: 1px solid rgba(0,0,0,0.06);
            transition: 0.3s ease;
            background: #fff;
        }

        .feature-card:hover,
        .dev-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
            border-color: var(--psau-gold);
        }

        .feature-icon {
            color: var(--psau-green);
        }

        .dev-avatar {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            color: white;
        }

        .btn-psau-gold {
            background: var(--psau-gold);
            border-radius: 50px;
            padding: 12px 35px;
            font-weight: 600;
        }

        .btn-psau-gold:hover {
            background: #e69612;
        }
    </style>

</asp:Content>
