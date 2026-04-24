<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="HMS.Dashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Dashboard</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; background-color: #f5faff; }
        .header-main { background-color: #5bc0de; color: white; padding: 20px; text-align: center; }
        .navbar-main { background-color: #0275d8; color: white; padding: 12px; text-align: center; }
        .navbar-main a { color: white; text-decoration: none; margin: 0 15px; font-weight: bold; }
        .layout-table { width: 100%; border-spacing: 0; }
        .sidebar-cell { width: 220px; vertical-align: top; background-color: #e9f2f9; padding: 15px; min-height: 500px; }
        .sidebar-main h3 { color: #0275d8; }
        .sidebar-main a { display: block; color: #333; text-decoration: none; margin: 8px 0; padding: 5px; }
        .sidebar-main a:hover { background-color: #d0e7f7; }
        .content-cell { vertical-align: top; padding: 20px; }
        .welcome-header { font-size: 24px; color: #333; }
        .dashboard-box { background: white; padding: 25px; border-radius: 8px; box-shadow: 0px 2px 6px rgba(0,0,0,0.1); margin-bottom: 20px; }
        .dashboard-box h3 { color: #0275d8; border-bottom: 2px solid #f0f0f0; padding-bottom: 10px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="navbar-main">
            <a href="Dashboard.aspx">Dashboard</a>
            <a href="BookAppointment.aspx">Book Appointment</a>
            <a href="MyAppointments.aspx">My Appointments</a>
        </div>
        <div class="header-main">
            <h1>Hospital Management System</h1>
        </div>
        <table class="layout-table">
            <tr>
                <td class="sidebar-cell">
                    <div class="sidebar-main">
                        <h3>Patient Portal</h3>
                        <a href="Dashboard.aspx">Dashboard</a>
                        <a href="MyAppointments.aspx">My Appointments & Records</a>
                        <a href="BookAppointment.aspx">Book New Appointment</a>
                        <hr />
                        <a href="Login.aspx">Logout</a>
                    </div>
                </td>
                <td class="content-cell">
                    <h2 class="welcome-header">
                        Welcome, <asp:Label ID="lblPatientName" runat="server"></asp:Label>!
                    </h2>
                    <hr />
                    <div class="dashboard-box">
                        <h3>Your Next Appointment</h3>
                        <asp:Label ID="lblNextAppointment" runat="server" Text="You have no upcoming appointments."></asp:Label>
                    </div>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>