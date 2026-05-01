<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="GadgetsProjectEFWebForms.Home_Pages.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Login</title>
    <link href="../Content/bootstrap.min.css" rel="stylesheet" />
    <link href="../Content/toastr.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../Content/css/all.css" />

</head>
<body>
    <form id="form1" runat="server">
        <div class="container d-flex justify-content-center align-items-center vh-100">
            <div class="col-md-5 bg-white p-5 rounded shadow-sm">
                <h3 class="text-center mb-4 fw-bold text-primary">User Login</h3>

                <div class="mb-3">
                    <asp:Label ID="lblUsername" runat="server" Text="Email or Phone" CssClass="fw-bolder"></asp:Label>
                    <div class="input-group">
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter email or phone"></asp:TextBox>
                        <span class="input-group-text"><i class="fa fa-user"></i></span>
                    </div>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txtUsername" runat="server" ErrorMessage="Email or Phone is required." ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="mb-3">
                    <asp:Label ID="lblPassword" runat="server" Text="Password" CssClass="fw-bolder"></asp:Label>
                    <div class="input-group">
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" placeholder="Enter password" TextMode="Password"></asp:TextBox>
                        <span class="input-group-text"><i class="fa fa-lock"></i></span>
                    </div>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtPassword" runat="server" ErrorMessage="Password is required." ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="text-center mt-0">
                    <a href="Register.aspx" class="btn btn-link text-decoration-none">Don't have an account? Register</a><br />
                    <a href="Default.aspx" class="btn btn-link text-decoration-none">Go to Home Page</a>
                </div>

                <div class="text-center mt-3">
                    <button type="button" id="btnLogin" class="btn btn-primary px-5 py-2 rounded-pill">
                        <i class="fas fa-sign-in-alt me-2"></i>Login
                    </button>
                </div>
            </div>
        </div>
    </form>
    <script src="../Scripts/toastr.min.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            $('#btnLogin').click(function () {
                loginUser();
            });

            $('#<%= txtUsername.ClientID %>, #<%= txtPassword.ClientID %>').keypress(function (e) {
                if (e.which === 13) {
                    e.preventDefault();
                    loginUser();
                }
            });

            function loginUser() {
                if (typeof (Page_ClientValidate) === 'function' && !Page_ClientValidate()) return;
                var email = $('#<%= txtUsername.ClientID %>').val().trim();
                var password = $('#<%= txtPassword.ClientID %>').val().trim();

                $.ajax({
                    type: 'POST',
                    url: '/Home_Pages/Login.aspx/LoginUser',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'JSON',
                    data: JSON.stringify({
                        email: email,
                        password: password
                    }),
                    success: function (response) {
                        var result = response.d;
                        if (result === "Admin" || result === "User") {
                            window.location.href = "/Home_Pages/Default.aspx";
                        } else {
                            toastr.error(result);
                            $('#form1')[0].reset();
                        }
                    },
                    error: function () {
                        alert("Error while logging in");
                    }
                });
            }
        });

    </script>
</body>
</html>
