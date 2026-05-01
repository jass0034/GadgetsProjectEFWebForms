<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payment_information.aspx.cs" Inherits="GadgetsProjectEFWebForms.Home_Pages.Payment_information" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Payment Information</title>
    <link href="../Content/bootstrap.min.css" rel="stylesheet" />
    <link href="../Content/toastr.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../Content/css/all.css" />
    <style>
        .custom-card {
            border: 1px solid #dee2e6;
        }

        #card-element {
            background: #fff;
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #ccc;
            margin-bottom: 15px;
            transition: 0.3s ease-in-out;
        }

            #card-element.StripeElement--focus {
                border-color: #007bff;
                box-shadow: 0 0 10px rgba(0, 123, 255, 0.2);
            }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container py-5">
            <div class="row justify-content-center">
                <div class="col-md-10">
                    <div class="card shadow-lg rounded-4 border-0 custom-card">
                        <div class="card-body p-4">
                            <h2 class="text-center text-primary mb-5 fw-bold">Secure Checkout</h2>
                            <div class="row g-4">
                                <div class="col-lg-6">
                                    <h4 class="mb-4 text-secondary">Shipping Information</h4>
                                    <div class="mb-3">
                                        <label class="form-label fw-semibold">Full Name<span class="text-danger">*</span></label>
                                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" />
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtName" ErrorMessage="Name is required" ForeColor="Red"></asp:RequiredFieldValidator>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label fw-semibold">Phone<span class="text-danger">*</span></label>
                                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" />
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone is required" ForeColor="Red"></asp:RequiredFieldValidator>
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
                                        <label class="form-label fw-semibold">Email<span class="text-danger">*</span></label>
                                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" />
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" ForeColor="Red"></asp:RequiredFieldValidator>
                                        <asp:RegularExpressionValidator
                                            ID="RegexEmailValidator"
                                            runat="server"
                                            ControlToValidate="txtEmail"
                                            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                                            ErrorMessage="Invalid email format"
                                            ForeColor="Red"
                                            Display="Dynamic" />
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label fw-semibold">Address<span class="text-danger">*</span></label>
                                        <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" />
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtAddress" ErrorMessage="Address is required" ForeColor="Red"></asp:RequiredFieldValidator>

                                    </div>
                                    <div class="mb-4">
                                        <label class="form-label fw-semibold">Postal Code<span class="text-danger">*</span></label>
                                        <asp:TextBox ID="txtPostalCode" runat="server" CssClass="form-control" />
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtPostalCode" ErrorMessage="Postal Code is required" ForeColor="Red"></asp:RequiredFieldValidator>
                                        <asp:RegularExpressionValidator
                                            ID="RegularExpressionValidator1"
                                            runat="server"
                                            ControlToValidate="txtPostalCode"
                                            ValidationExpression="^[0-9]{6,6}$"
                                            ErrorMessage="Postal Code be only 6 integer digits"
                                            ForeColor="Red"
                                            Display="Dynamic" />
                                    </div>
                                </div>

                                <div class="col-lg-6">
                                    <h4 class="mb-4 text-secondary">Order Summary</h4>
                                    <div class="card mb-4 border-2 shadow-sm rounded-4">
                                        <div class="card-body d-flex flex-column align-items-center text-center p-3">
                                            <asp:Image ID="imgGadget" runat="server" CssClass="img-fluid rounded-3 mb-3 shadow-sm" Style="max-width: 300px;" />
                                            <h5 class="card-title fw-bold text-dark">
                                                <asp:Label ID="lblGadgetName" runat="server" Text="Gadget Name"></asp:Label>
                                            </h5>
                                            <div class="text-success fw-bold fs-4 mt-2">
                                                <asp:Label ID="lblPrice" runat="server" Text="0.00"></asp:Label>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="d-grid mt-4">
                                        <asp:ValidationSummary ID="vsErrors" runat="server" ShowSummary="true" CssClass="alert alert-danger mb-3" />
                                        <div id="card-element"></div>
                                        <asp:HiddenField ID="hfStripeToken" runat="server" />
                                        <asp:Button ID="btnPayNow" runat="server" CssClass="btn btn-warning fw-bold shadow-sm w-100" Text="Proceed to Pay with Stripe" OnClientClick="return checkValidation();" />
                                    </div>
                                    <a href="Default.aspx" class="btn btn-link text-decoration-none">Go to Home Page</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
    <script src="https://js.stripe.com/v3/"></script>
    <script src="../Scripts/toastr.min.js"></script>
    <script>
        var stripe = Stripe('<%= GadgetsProjectEFWebForms.stripeKey.ConfigHelper.GetAppSetting("StripePublishableKey") %>');
        var elements = stripe.elements();
        var card = elements.create('card');
        card.mount('#card-element');
        document.getElementById('<%= btnPayNow.ClientID %>').addEventListener('click', function (e) {
            e.preventDefault();

            if (typeof (Page_ClientValidate) === 'function') {
                Page_ClientValidate();
            }
            if (typeof (Page_IsValid) !== "undefined" && !Page_IsValid) { 
                toastr.error('Please fix validation errors before proceeding.');
                return false;
            }
            stripe.createToken(card).then(function (result) {
                if (result.error) {
                    toastr.error(result.error.message);
                } else {
                    var token = result.token.id;
                    var data = {
                        stripeToken: token,
                        amount: '<%= lblPrice.Text.Replace("₹", "").Trim() %>',
                        description: 'Payment for Gadget',
                        name: document.getElementById('<%= txtName.ClientID %>').value,
                        phone: document.getElementById('<%= txtPhone.ClientID %>').value,
                        email: document.getElementById('<%= txtEmail.ClientID %>').value,
                        address: document.getElementById('<%= txtAddress.ClientID %>').value,
                        postalCode: document.getElementById('<%= txtPostalCode.ClientID %>').value,
                        gadgetId: <%= Request.QueryString["id"] %>
                };
                    $.ajax({
                        url: 'Payment_information.aspx/ProcessPayment',
                        type: 'POST',
                        contentType: 'application/json',
                        data: JSON.stringify(data),
                        success: function (res) {
                            var result = JSON.parse(res.d);
                            if (result.success) {
                                toastr.success(result.message);
                                setTimeout(function () {
                                    window.location.href = 'Default.aspx';
                                }, 2000);
                            } else {
                                toastr.error(result.message);
                            }
                        },
                        error: function (xhr) {
                            toastr.error('Unexpected error: ' + xhr.responseText);
                        }
                    });
                }
            });
        });
    </script>

</body>
</html>

