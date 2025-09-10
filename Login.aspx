<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Graduation_Project_Host.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login - Graduation Project</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            overflow: hidden;
        }

        .left {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(-45deg, #2193b0, #ffffff, #6dd5ed, #ffffff);
            background-size: 400% 400%;
            animation: gradientBG 12s ease infinite;
        }

        @keyframes gradientBG {
            0% {background-position: 0% 50%;}
            50% {background-position: 100% 50%;}
            100% {background-position: 0% 50%;}
        }

        .login-box {
            width: 360px;
            padding: 40px;
            border-radius: 16px;
            background: rgba(255, 255, 255, 0.95);
            box-shadow: 0 8px 32px rgba(33, 147, 176, 0.2);
            color: #1e3c72;
            text-align: center;
            animation: slideIn 1s ease;
        }

        .login-box h1 {
            margin-bottom: 25px;
            font-size: 24px;
            font-weight: bold;
            color: #1e3c72;
        }

        .login-box table {
            width: 100%;
        }

        .login-box td {
            padding: 10px 5px;
            font-size: 15px;
            color: #1e3c72;
            text-align: left;
        }

        .login-box input[type=text],
        .login-box input[type=password],
        .login-box input[type=email] {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #2193b0;
            border-radius: 8px;
            outline: none;
            background: #f9f9f9;
            color: #1e3c72;
            font-size: 14px;
            transition: 0.3s;
        }

        .login-box input:focus {
            background: #fff;
            box-shadow: 0 0 8px #2193b0;
            border-color: #1e3c72;
        }

        .btn {
            width: 100%;
            padding: 12px;
            margin-top: 20px;
            border: none;
            border-radius: 8px;
            background: linear-gradient(90deg, #2193b0, #6dd5ed);
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.4s;
        }

        .btn:hover {
            background: linear-gradient(90deg, #1e3c72, #2193b0);
            box-shadow: 0 0 15px #2193b0, 0 0 25px #6dd5ed;
        }

        @keyframes slideIn {
            0% {opacity: 0; transform: translateX(-50px);}
            100% {opacity: 1; transform: translateX(0);}
        }

        .right {
            flex: 1;
            background: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;
        }

        .right img {
            max-width: 100%;
            height: auto;
            animation: float 6s ease-in-out infinite;
        }

        @keyframes float {
            0% {transform: translateY(0);}
            50% {transform: translateY(-20px);}
            100% {transform: translateY(0);}
        }

        @media (max-width: 768px) {
            body {
                flex-direction: column;
            }
            .right {
                display: none;
            }
            .left {
                flex: unset;
                width: 100%;
                height: 100vh;
            }
            .login-box {
                width: 90%;
                max-width: 400px;
            }
        }

        .message {
            margin-top: 15px;
            font-size: 14px;
            font-weight: bold;
            color: red;
        }
    </style>
</head>
<body>
    <div class="left">
        <form id="form1" runat="server">
            <div class="login-box">
                <h1>Digital Psychiatrist</h1>
                <table>
                    <tr>
                        <td>Email</td>
                        <td><asp:TextBox ID="TextBox1" runat="server" TextMode="Email"></asp:TextBox></td>
                    </tr>
                    <tr>
                        <td>Password</td>
                        <td><asp:TextBox ID="TextBox2" runat="server" TextMode="Password"></asp:TextBox></td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <asp:Button ID="Button1" runat="server" Text="Login" CssClass="btn" OnClick="Button1_Click" />
                        </td>
                    </tr>
                </table>
                <asp:Label ID="lblMsg" runat="server" CssClass="message"></asp:Label>
            </div>
        </form>
    </div>

    <div class="right">
        <img src="Images/AI Logo.png" alt="Login Illustration" />
    </div>
</body>
</html>
