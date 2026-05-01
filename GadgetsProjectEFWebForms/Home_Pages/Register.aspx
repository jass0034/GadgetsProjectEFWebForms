<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="GadgetsProjectEFWebForms.Home_Pages.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Register</title>
    <link href="../Content/bootstrap.min.css" rel="stylesheet" />
    <link href="../Content/toastr.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../Content/css/all.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container d-flex justify-content-center align-items-center vh-100">
            <div class="col-md-5 bg-white p-5 rounded shadow-sm">
                <h3 class="text-center mb-4 fw-bold text-primary">User Registration</h3>

                <div class="mb-3">
                    <asp:Label ID="lblName" runat="server" Text="Name" CssClass="fw-bolder"></asp:Label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter name"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtName" runat="server" ErrorMessage="Name is required." ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="mb-3">
                    <asp:Label ID="lblEmail" runat="server" Text="Email" CssClass="fw-bolder"></asp:Label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="Enter email"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="txtEmail" runat="server" ErrorMessage="Email is required." ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator
                        ID="RegexEmailValidator"
                        runat="server"
                        ControlToValidate="txtEmail"
                        ValidationExpression="^[a-zA-Z][a-zA-Z0-9._%+-]{2,}@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                        ErrorMessage="Email must start with a letter, contain at least 3 characters before @, and have a valid domain (e.g., abc@gmail.com)"
                        ForeColor="Red"
                        Display="Dynamic" />
                </div>

                <div class="mb-3">
                    <asp:Label ID="lblPhone" runat="server" Text="Phone" CssClass="fw-bolder"></asp:Label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Enter phone number"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txtPhone" runat="server" ErrorMessage="Phone is required." ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator
                        ID="RegexPhoneValidator"
                        runat="server"
                        ControlToValidate="txtPhone"
                        ValidationExpression="^[0-9]{10,15}$"
                        ErrorMessage="Phone number must be 10-15 digits"
                        ForeColor="Red"
                        Display="Dynamic" />
                </div>

                <div class="mb-3">
                    <asp:Label ID="lblAddress" runat="server" Text="Address" CssClass="fw-bolder"></asp:Label>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Enter address"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" ControlToValidate="txtAddress" runat="server" ErrorMessage="Address is required." ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="mb-3">
                    <asp:Label ID="lblPassword" runat="server" Text="Password" CssClass="fw-bolder"></asp:Label>
                    <div class="input-group">
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter password"></asp:TextBox>
                        <span class="input-group-text"><i class="fa fa-lock"></i></span>
                    </div>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" ControlToValidate="txtPassword" runat="server" ErrorMessage="Password is required." ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="text-center mt-0">
                    <a href="Login.aspx" class="btn btn-link text-decoration-none">Already have an account? Login</a><br />
                    <a href="Default.aspx" class="btn btn-link text-decoration-none">Go to Home Page</a>
                </div>

                <div class="text-center mt-3">
                    <button type="button" id="btnRegister" class="btn btn-primary px-4 rounded-pill me-2"><i class="fas fa-user-plus me-2"></i>Register</button>
                </div>
            </div>
        </div>
    </form>
    <script src="../Scripts/toastr.min.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            $('#btnRegister').click(function () {
                RegisterUser();
            })

            $('#<%= txtName.ClientID %>, #<%= txtEmail.ClientID %>, #<%= txtPhone.ClientID %>, #<%= txtAddress.ClientID %>, #<%= txtPassword.ClientID %>').on('keydown', function (e) {
                if (e.key === "Enter" || e.which === 13) {
                    e.preventDefault();
                    RegisterUser();
                }
            });

            function RegisterUser() {
                if (typeof (Page_ClientValidate) == 'function' && !Page_ClientValidate()) return;

                var name = $('#<%= txtName.ClientID %>').val().trim();
                var email = $('#<%= txtEmail.ClientID %>').val().trim();
                var phone = $('#<%= txtPhone.ClientID %>').val().trim();
                var address = $('#<%= txtAddress.ClientID %>').val().trim();
                var password = $('#<%= txtPassword.ClientID %>').val().trim();

                $.ajax({
                    type: "POST",
                    url: "/Home_Pages/Register.aspx/RegisterUser",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    data: JSON.stringify({
                        name: name,
                        email: email,
                        phone: phone,
                        address: address,
                        password: password
                    }),
                    success: function (response) {
                        var message = response.d;
                        if (response.d === "User registered successfully.") {
                            toastr.success(message);
                            $('#form1')[0].reset();
                            window.location.href = "/Home_Pages/Login.aspx";
                        }
                        else {
                            toastr.error(message);
                        }
                    },
                    error: function (error) {
                        toastr.error("Error while inserting data" + error);
                    }
                });
            };
        });
    </script>
</body>
</html>
