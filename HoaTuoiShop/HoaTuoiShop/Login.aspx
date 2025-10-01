
<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs"
    Inherits="HoaTuoiShop.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f6f5f7;
        }

        .auth-wrapper {
            position: relative;
            width: 768px;
            max-width: 100%;
            min-height: 480px;
            margin: 50px auto;
            background: #fff;
            box-shadow: 0 14px 28px rgba(0,0,0,0.25),
                        0 10px 10px rgba(0,0,0,0.22);
            border-radius: 10px;
            overflow: hidden;
        }

        .form-box {
            position: absolute;
            top: 0;
            height: 100%;
            width: 50%;
            padding: 40px;
            transition: all 0.6s ease-in-out;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .sign-in-box {
            left: 0;
            z-index: 2;
        }

        .sign-up-box {
            left: 0;
            opacity: 0;
            z-index: 1;
        }

        .auth-wrapper.active .sign-in-box {
            transform: translateX(100%);
        }

        .auth-wrapper.active .sign-up-box {
            transform: translateX(100%);
            opacity: 1;
            z-index: 5;
        }

        .overlay-box {
            position: absolute;
            top: 0;
            left: 50%;
            width: 50%;
            height: 100%;
            overflow: hidden;
            transition: transform 0.6s ease-in-out;
            z-index: 100;
        }

        .auth-wrapper.active .overlay-box {
            transform: translateX(-100%);
        }

        .overlay {
            background: linear-gradient(to right, #36d1dc, #5b86e5);
            color: #fff;
            position: relative;
            left: -100%;
            height: 100%;
            width: 200%;
            transform: translateX(0);
            transition: transform 0.6s ease-in-out;
        }

        .auth-wrapper.active .overlay {
            transform: translateX(50%);
        }

        .overlay-panel {
            position: absolute;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 0 40px;
            text-align: center;
            top: 0;
            height: 100%;
            width: 50%;
            transition: transform 0.6s ease-in-out;
        }

        .overlay-left {
            transform: translateX(-20%);
            left: 0;
        }

        .auth-wrapper.active .overlay-left {
            transform: translateX(0);
        }

        .overlay-right {
            right: 0;
            transform: translateX(0);
        }

        .auth-wrapper.active .overlay-right {
            transform: translateX(20%);
        }

        .form-control {
            margin: 10px 0;
            padding: 10px;
        }

        h2 {
            margin-bottom: 20px;
        }

        p {
            margin-top: 15px;
        }
        /* Mặc định login ở bên trái */
.sign-in-box {
    left: 0;
    width: 50%;
    z-index: 2;
    transition: all 0.6s ease-in-out;
}

/* Mặc định signup nằm bên phải */
.sign-up-box {
    left: 100%;
    width: 50%;
    opacity: 0;
    z-index: 1;
    transition: all 0.6s ease-in-out;
}

/* Khi active => hiện signup, ẩn login */
.auth-wrapper.active .sign-in-box {
    transform: translateX(-100%);
    opacity: 0;
    z-index: 1;
}

.auth-wrapper.active .sign-up-box {
    transform: translateX(-100%);
    opacity: 1;
    z-index: 5;
}

    </style>

    <div class="auth-wrapper" id="authWrapper">
        <!-- Form đăng nhập -->
        <div class="form-box sign-in-box">
            <h2>Đăng nhập</h2>
            <asp:TextBox ID="txtUser" runat="server" CssClass="form-control" placeholder="Tài khoản"></asp:TextBox>
            <asp:TextBox ID="txtPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="Mật khẩu"></asp:TextBox>
            <asp:Button ID="btnLogin" runat="server" Text="Đăng nhập" CssClass="btn btn-primary w-100" OnClick="btnLogin_Click" />

            <!-- Label báo lỗi -->
            <asp:Label ID="lblError" runat="server" ForeColor="Red" />

            <p>Chưa có tài khoản? <a href="#" id="goToSignUp">Tạo tài khoản</a></p>
        </div>

        <!-- Form đăng ký -->
        <div class="form-box sign-up-box">
            <h2>Đăng ký</h2>

            <asp:TextBox ID="txtNewUser" runat="server" CssClass="form-control" placeholder="Tài khoản"></asp:TextBox>
            <asp:TextBox ID="txtNewEmail" runat="server" CssClass="form-control" placeholder="Email"></asp:TextBox>

            <asp:TextBox ID="txtNewPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="Mật khẩu"></asp:TextBox>
            <asp:Button ID="btnRegister" runat="server" Text="Tạo tài khoản" CssClass="btn btn-success w-100" OnClick="btnRegister_Click" />

            <p>Đã có tài khoản? <a href="#" id="goToSignIn">Đăng nhập</a></p>
        </div>

        <!-- Overlay -->
        <div class="overlay-box">
            <div class="overlay">
                <div class="overlay-panel overlay-left">
                    <h2>Chào mừng trở lại!</h2>
                    <p>Đăng nhập để tiếp tục mua sắm</p>
                    
                </div>
                <div class="overlay-panel overlay-right">
                    <h2>Xin chào!</h2>
                    <p>Tạo tài khoản để bắt đầu</p>
                    
                </div>
            </div>
        </div>
    </div>
    <!-- Label báo lỗi khi login -->
<asp:Label ID="Label1" runat="server" ForeColor="Red"></asp:Label>
<br />

<!-- Label báo lỗi khi logout -->
<asp:Label ID="lblLogoutError" runat="server" ForeColor="Red"></asp:Label>
<br />

<!-- Label báo lỗi khi register -->
<asp:Label ID="lblRegisterError" runat="server" ForeColor="Red"></asp:Label>
<br />


    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const authWrapper = document.getElementById("authWrapper");
            const goToSignUp = document.getElementById("goToSignUp");
            const goToSignIn = document.getElementById("goToSignIn");

            if (goToSignUp) {
                goToSignUp.addEventListener("click", function (e) {
                    e.preventDefault();
                    authWrapper.classList.add("active");
                });
            }

            if (goToSignIn) {
                goToSignIn.addEventListener("click", function (e) {
                    e.preventDefault();
                    authWrapper.classList.remove("active");
                });
            }
        });
    </script>

</asp:Content>

