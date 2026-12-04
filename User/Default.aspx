<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="User_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <style>
        .profile-header {
            text-align: center;
            margin-bottom: 30px;
        }
        .profile-header h2 {
            font-weight: bold;
        }
        .card-body {
            font-size: 1.1em;
        }
        .form-control-plaintext {
            font-size: 1.1em;
        }
        .user-info td {
            padding: 10px;
            vertical-align: middle;
        }
    </style>

    <div class="container mt-5">
        <!-- Profile Card -->
        <div class="card">
            <div class="card-header bg-primary text-white">
                <h4 class="card-title">Profile Information</h4>
            </div>
            <div class="card-body">
                <table class="table table-borderless user-info">
                    <tr>
                        <td><strong>Name:</strong></td>
                        <td><asp:TextBox ID="txtname" runat="server" Enabled="False" CssClass="form-control-plaintext" /></td>
                    </tr>
                    <tr>
                        <td><strong>Email:</strong></td>
                        <td><asp:TextBox ID="txtemail" runat="server" Enabled="False" CssClass="form-control-plaintext" /></td>
                    </tr>
                    <tr>
                        <td><strong>Phone:</strong></td>
                        <td><asp:TextBox ID="txtph" runat="server" Enabled="False" CssClass="form-control-plaintext" /></td>
                    </tr>
                </table>
            
            </div>
        </div>

    </div>


</asp:Content>
