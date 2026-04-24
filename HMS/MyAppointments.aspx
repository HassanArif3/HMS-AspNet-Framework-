<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyAppointments.aspx.cs" Inherits="HMS.MyAppointments" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>My Appointments</title>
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
        h2 { color: #0275d8; }
        .grid-view { width: 100%; border-collapse: collapse; margin-top: 20px; background-color: white; box-shadow: 0px 2px 6px rgba(0,0,0,0.1); }
        .grid-view th { background-color: #0275d8; color: white; padding: 10px; text-align: left; }
        .grid-view td { padding: 10px; border: 1px solid #ddd; }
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
                    <h2>My Appointment History</h2>
                    <asp:GridView ID="gvAppointments" runat="server" AutoGenerateColumns="False" CssClass="grid-view" EmptyDataText="You have no scheduled appointments.">
                        <Columns>
                            <asp:BoundField DataField="AppointmentDate" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                            <asp:BoundField DataField="DoctorName" HeaderText="Doctor" />
                            <asp:BoundField DataField="Specialization" HeaderText="Specialization" />
                            <asp:BoundField DataField="Reason" HeaderText="Reason" />
                        </Columns>
                    </asp:GridView>

                    <h2 style="margin-top: 40px;">My Medical Records</h2>
                    <asp:GridView ID="gvRecords" runat="server" AutoGenerateColumns="False" CssClass="grid-view" EmptyDataText="You have no medical records.">
                        <Columns>
                            <asp:BoundField DataField="RecordDate" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:BoundField DataField="DoctorName" HeaderText="Consulting Doctor" />
                            <asp:BoundField DataField="Diagnosis" HeaderText="Diagnosis" />
                            <asp:BoundField DataField="Prescription" HeaderText="Prescription" />
                        </Columns>
                    </asp:GridView>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>