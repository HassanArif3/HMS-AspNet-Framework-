<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BookAppointment.aspx.cs" Inherits="HMS.BookAppointment" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Book Appointment</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; background-color: #f5faff; }
        .header-main { background-color: #5bc0de; color: white; padding: 20px; text-align: center; }
        .navbar-main { background-color: #0275d8; color: white; padding: 12px; text-align: center; }
        .navbar-main a { color: white; text-decoration: none; margin: 0 15px; font-weight: bold; }
        .layout-table { width: 100%; border-spacing: 0; }
        .sidebar-cell { width: 220px; vertical-align: top; background-color: #e9f2f9; padding: 15px; min-height: 500px; }
        .sidebar-main h3 { color: #0275d8; }
        .sidebar-main a { display: block; color: #333; text-decoration: none; margin: 8px 0; padding: 5px; }
        .content-cell { vertical-align: top; padding: 20px; }
        .form-box { background: white; padding: 25px; border-radius: 8px; box-shadow: 0px 2px 6px rgba(0,0,0,0.1); max-width: 500px; }
        h2 { text-align: center; color: #0275d8; }
        .form-table td { padding: 5px; }
        .form-table label { color: #333; }
        .form-table select, .form-table input[type="text"] { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 5px; box-sizing: border-box; }
        .submit-button { background-color: #0275d8; color: white; padding: 12px; border: none; border-radius: 5px; margin-top: 15px; width: 100%; font-size: 16px; cursor: pointer; }
        .message-label { display: block; margin-top: 15px; text-align: center; }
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
                    <div class="form-box">
                        <h2>Book New Appointment</h2>
                        <table class="form-table">
                            <tr><td><label>Select Doctor</label></td></tr>
                            <tr><td><asp:DropDownList ID="ddlDoctors" runat="server" Width="100%"></asp:DropDownList></td></tr>
                            <tr><td><label>Appointment Date (e.g., 2025-12-31 14:30)</label></td></tr>
                            <tr><td><asp:TextBox ID="txtAppDate" runat="server" Width="100%"></asp:TextBox></td></tr>
                            <tr><td><label>Reason for Visit</label></td></tr>
                            <tr><td><asp:TextBox ID="txtReason" runat="server" TextMode="MultiLine" Rows="3" Width="100%"></asp:TextBox></td></tr>
                        </table>
                        <asp:Button ID="btnBook" runat="server" Text="Book Appointment" OnClick="btnBook_Click" CssClass="submit-button" />
                        <asp:Label ID="lblMessage" runat="server" CssClass="message-label"></asp:Label>
                    </div>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>