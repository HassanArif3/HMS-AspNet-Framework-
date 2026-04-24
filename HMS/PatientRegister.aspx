<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PatientRegister.aspx.cs" Inherits="HMS.PatientRegister" %>
<!DOCTYPE html>
<html>
<head runat="server"><title>Patient Registration</title><style>body{font-family:Arial,sans-serif;margin:0;background-color:#f5faff}.header-main{background-color:#5bc0de;color:white;padding:20px;text-align:center}.form-box{background:white;padding:25px;border-radius:8px;box-shadow:0 2px 6px rgba(0,0,0,.1);max-width:500px;margin:40px auto}h2{text-align:center;color:#0275d8}.form-table{width:100%}td{padding:5px}label{color:#333}input[type=text],input[type=password],input[type=email]{width:100%;padding:10px;border:1px solid #ccc;border-radius:5px;box-sizing:border-box}.submit-button{background-color:#0275d8;color:white;padding:12px;border:none;border-radius:5px;margin-top:15px;width:100%;font-size:16px;cursor:pointer}.message-label{display:block;margin-top:15px;text-align:center}.link-below{text-align:center;margin-top:15px}</style></head>
<body>
    <div class="header-main"><h1>Hospital Management System</h1></div>
    <div class="form-box">
        <h2>Registration Form</h2>
        <form id="form1" runat="server">
            <table class="form-table">
                <tr><td><label>Full Name</label></td></tr>
                <tr><td><asp:TextBox ID="txtName" runat="server"></asp:TextBox></td></tr>
                <tr><td><label>Email</label></td></tr>
                <tr><td><asp:TextBox ID="txtEmail" runat="server" TextMode="Email"></asp:TextBox></td></tr>
                <tr><td><label>Password</label></td></tr>
                <tr><td><asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox></td></tr>
                <tr><td><label>Confirm Password</label></td></tr>
                <tr><td><asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password"></asp:TextBox></td></tr>
            </table>
            <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click" CssClass="submit-button" />
            <asp:Label ID="lblMessage" runat="server" CssClass="message-label"></asp:Label>
            <div class="link-below"><a href="Login.aspx">Already have an account? Login here.</a></div>
        </form>
    </div>
</body>
</html>