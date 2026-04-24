<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HomePage.aspx.cs" Inherits="HMS.HomePage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Welcome to the Hospital Management System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f5faff;
            text-align: center;
        }
        .header-main {
            background-color: #5bc0de;
            color: white;
            padding: 40px 20px;
        }
        .header-main h1 {
            margin: 0;
            font-size: 3em;
        }
        .header-main p {
            font-size: 1.2em;
        }
        .container {
            padding: 40px 20px;
        }
        .action-box {
            background-color: white;
            border: 1px solid #ddd;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            width: 300px;
            padding: 25px;
            display: inline-block;
            vertical-align: top;
            margin: 15px;
            text-align: center;
        }
        .action-box h2 {
            color: #0275d8;
            margin-top: 0;
        }
        .action-box p {
            color: #555;
            font-size: 1em;
        }
        .action-button {
            display: inline-block;
            background-color: #0275d8;
            color: white;
            padding: 12px 25px;
            text-decoration: none;
            border-radius: 5px;
            font-size: 1.1em;
            margin-top: 15px;
            transition: background-color 0.3s;
        }
        .action-button:hover {
            background-color: #025aa5;
        }
        .footer-main {
            background-color: #0275d8;
            color: white;
            padding: 15px;
            margin-top: 30px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header-main">
            <h1>Hospital Management System</h1>
            <p>Your Health, Our Priority. Access your records anytime, anywhere.</p>
        </div>

        <div class="container">
            <h1>Welcome to the Patient Portal</h1>
            <p>Manage your appointments and view your medical history with ease.</p>

            <div class="action-box-container">
                <div class="action-box">
                    <h2>Existing Patients</h2>
                    <p>If you already have an account, please log in to access your dashboard.</p>
                    <a href="Login.aspx" class="action-button">Login</a>
                </div>

                <div class="action-box">
                    <h2>New Patients</h2>
                    <p>Create an account to manage your health records and book appointments online.</p>
                    <a href="PatientRegister.aspx" class="action-button">Register Now</a>
                </div>
            </div>
        </div>

        <div class="footer-main">
            <p>© 2025 Hospital Management System. All Rights Reserved.</p>
        </div>
    </form>
</body>
</html>