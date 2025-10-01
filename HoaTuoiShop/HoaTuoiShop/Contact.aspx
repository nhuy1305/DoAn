<%@ Page Title="Liên hệ" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" 
    CodeBehind="Contact.aspx.cs" Inherits="HoaTuoiShop.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- CSS -->
    <style>
        .contact-container {
            max-width: 600px;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .contact-container h2 {
            text-align: center;
            margin-bottom: 20px;
            font-weight: 600;
            color: #333;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            font-weight: 500;
            display: block;
            margin-bottom: 5px;
            color: #555;
        }

        .form-control {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
            transition: border-color 0.3s, box-shadow 0.3s;
        }

        .form-control:focus {
            border-color: #007bff;
            box-shadow: 0 0 8px rgba(0, 123, 255, 0.3);
            outline: none;
        }

        .btn-submit {
            display: inline-block;
            width: 100%;
            background: linear-gradient(135deg, #007bff, #00bfff);
            border: none;
            padding: 12px;
            color: #fff;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s, transform 0.2s;
        }

        .btn-submit:hover {
            background: linear-gradient(135deg, #0056b3, #009acd);
            transform: translateY(-2px);
        }

        .btn-submit:active {
            transform: translateY(0);
        }

        #lblMessage {
            display: block;
            margin-bottom: 15px;
            font-size: 14px;
        }
    </style>

    <!-- Form -->
    <div class="contact-container">
        <h2>Liên hệ với chúng tôi</h2>
        <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>

        <div class="form-group">
            <label>Họ và tên:</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>Email:</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" />
        </div>

        <div class="form-group">
            <label>Nội dung:</label>
            <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" />
        </div>

        <asp:Button ID="btnSend" runat="server" Text="Gửi liên hệ" CssClass="btn-submit" OnClick="btnSend_Click" />
    </div>

    <!-- JS -->
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const btn = document.getElementById("<%= btnSend.ClientID %>");
            const name = document.getElementById("<%= txtName.ClientID %>");
            const email = document.getElementById("<%= txtEmail.ClientID %>");
            const message = document.getElementById("<%= txtMessage.ClientID %>");

            if (btn) {
                btn.addEventListener("click", function (e) {
                    let errors = [];

                    if (name.value.trim() === "") errors.push("Vui lòng nhập họ tên");
                    if (email.value.trim() === "") errors.push("Vui lòng nhập email");
                    else if (!/^\S+@\S+\.\S+$/.test(email.value)) errors.push("Email không hợp lệ");
                    if (message.value.trim() === "") errors.push("Vui lòng nhập nội dung");

                    if (errors.length > 0) {
                        e.preventDefault();
                        alert(errors.join("\n"));
                    }
                });
            }
        });
    </script>

</asp:Content>
