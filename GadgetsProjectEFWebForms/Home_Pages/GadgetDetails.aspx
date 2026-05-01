<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="GadgetDetails.aspx.cs" Inherits="GadgetsProjectEFWebForms.Home_Pages.GadgetDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        body::before {
            content: "";
            position: fixed;
            top: 0;
            left: 0;
            height: 100%;
            width: 100%;
            background: rgba(0, 0, 0, 0.1);
            z-index: -1;
        }
    </style>
    <div class="container py-4">
        <div class="row">
            <div class="col-12">
                <div class="card shadow-sm border-0 rounded-4 mb-4 p-4">
                    <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap">
                        <h2 class="fw-bold mb-2 mb-md-0 text-primary">
                            <i class="fas fa-mobile-alt me-2"></i>
                            <asp:Label ID="lblName" runat="server" />
                        </h2>
                        <div class="text-end">
                            <span class="badge bg-light fw-bold text-dark">
                                <strong>Model No:</strong>
                                <asp:Label ID="lblModelNo" runat="server" />
                            </span>
                            <h5 class="fw-bold text-success mb-0">
                                <asp:Label ID="lblPrice" runat="server" />
                            </h5>
                        </div>
                    </div>
                    <p class="mb-1">
                        <strong>Model:</strong>
                        <asp:Label ID="lblModel" runat="server" />
                    </p>
                    <p class="mb-0">
                        <strong>Company:</strong>
                        <asp:Label ID="lblCompany" runat="server" />
                    </p>
                </div>
            </div>
            <div class="row g-3 mb-4" id="imageGallery" runat="server">
            </div>

            <div class="card shadow-sm border-0 rounded-4 mb-4 p-4">
                <h5 class="fw-bold mb-3"><i class="fas fa-list-ul me-2 text-secondary"></i>Specifications</h5>
                <div class="row g-2">
                    <div class="col-md-6 col-lg-4">
                        <h6 class="fw-semibold text-muted"><strong><i class="fas fa-charging-station me-2 text-secondary"></i>Battery Type:</strong></h6>
                        <asp:Label ID="lblBatteryType" runat="server" CssClass="text-dark" />
                    </div>
                    <div class="col-md-6 col-lg-4">
                        <h6 class="fw-semibold text-muted"><strong><i class="fas fa-bolt me-2 text-secondary"></i>Battery Power:</strong></h6>
                        <asp:Label ID="lblBatteryPower" runat="server" CssClass="text-dark" />
                    </div>
                    <div class="col-md-6 col-lg-4">
                        <h6 class="fw-semibold text-muted"><strong><i class="fas fa-sim-card me-2 text-secondary"></i>Dual SIM:</strong></h6>
                        <asp:Label ID="lblDualSim" runat="server" CssClass="text-dark" />
                    </div>
                    <div class="col-md-6 col-lg-4">
                        <h6 class="fw-semibold text-muted"><strong><i class="fas fa-barcode me-2 text-secondary"></i>Imei Number:</strong></h6>
                        <asp:Label ID="lblImei" runat="server" CssClass="text-dark" />
                    </div>
                    <div class="col-md-6 col-lg-4">
                        <h6 class="fw-semibold text-muted"><strong><i class="fas fa-barcode me-2 text-secondary"></i>Imei Number 2:</strong></h6>
                        <asp:Label ID="lblImei2" runat="server" CssClass="text-dark" />
                    </div>
                    <div class="col-md-6 col-lg-4">
                        <h6 class="fw-semibold text-muted"><strong><i class="fas fa-box-open me-2 text-secondary"></i>Accessories:</strong></h6>
                        <asp:Label ID="lblAccessories" runat="server" CssClass="text-dark" />
                    </div>
                </div>
            </div>
            <div class="card shadow-sm border-0 rounded-4 mb-4 p-4">
                <h5 class="fw-bold mb-3"><i class="fas fa-info-circle me-2 text-secondary"></i>Condition & Notes</h5>
                <div class="row g-2">
                    <div class="col-md-6 col-lg-4">
                        <h6 class="fw-semibold text-muted"><strong><i class="fas fa-shield-alt me-2 text-secondary"></i>Under Warranty:</strong></h6>
                        <asp:Label ID="lblUnderWarranty" runat="server" CssClass="text-dark" />
                    </div>
                    <div class="col-md-6 col-lg-4">
                        <h6 class="fw-semibold text-muted"><strong><i class="fas fa-exclamation-triangle me-2 text-secondary"></i>Any Damage:</strong></h6>
                        <asp:Label ID="lblAnyDamage" runat="server" CssClass="text-dark" />
                    </div>
                    <div class="col-md-6 col-lg-4">
                        <h6 class="fw-semibold text-muted"><strong><i class="fas fa-file-invoice me-2 text-secondary"></i>Any Insurance:</strong></h6>
                        <asp:Label ID="lblAnyInsurance" runat="server" CssClass="text-dark" />
                    </div>
                    <div class="col-12">
                        <h6 class="fw-semibold text-muted"><strong><i class="fas fa-comment-dots me-2 text-secondary"></i>Description:</strong></h6>
                        <asp:Label ID="lblDescription" runat="server" CssClass="text-dark" />
                    </div>
                    <div class="col-md-6 col-lg-4">
                        <h6 class="fw-semibold text-muted"><strong><i class="fas fa-clipboard-list me-2 text-secondary"></i>Warranty Notes:</strong></h6>
                        <asp:Label ID="lblWarrantyNotes" runat="server" CssClass="text-dark" />
                    </div>
                    <div class="col-md-6 col-lg-4">
                        <h6 class="fw-semibold text-muted"><strong><i class="fas fa-tools me-2 text-secondary"></i>Damage Notes:</strong></h6>
                        <asp:Label ID="lblDamageNotes" runat="server" CssClass="text-dark" />
                    </div>
                    <div class="col-md-6 col-lg-4">
                        <h6 class="fw-semibold text-muted"><strong><i class="fas fa-file-medical me-2 text-secondary"></i>Insurance Notes:</strong></h6>
                        <asp:Label ID="lblInsuranceNotes" runat="server" CssClass="text-dark" />
                    </div>
                </div>
            </div>
            <div class="card shadow-sm border-0 rounded-4 mb-4 p-4">
                <h5 class="fw-bold mb-3"><i class="fas fa-user-tag me-2 text-secondary"></i>Seller Information</h5>
                <div class="row g-2">
                    <div class="col-md-6">
                        <h6 class="fw-semibold text-muted"><strong><i class="fas fa-user-circle me-2 text-secondary"></i>Owner Type:</strong></h6>
                        <asp:Label ID="lblOwnerType" runat="server" CssClass="text-dark" />
                    </div>
                    <div class="col-md-6">
                        <h6 class="fw-semibold text-muted"><strong><i class="fas fa-handshake me-2 text-secondary"></i>Re-sale Price:</strong></h6>
                        <asp:Label ID="lblResalePrice" runat="server" CssClass="text-dark" />
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="sticky-bottom p-3 d-flex justify-content-between align-items-center  shadow-lg">
        <div class="d-flex w-50">
            <a href="Default.aspx" class="btn btn-outline-primary me-2 rounded-pill d-flex align-items-center justify-content-center flex-grow-1">
                <i class="fas fa-home me-2"></i>Home
            </a>
            <button type="button" data-bs-toggle="modal" data-bs-target="#interestModal" class="btn btn-outline-success rounded-pill d-flex align-items-center justify-content-center flex-grow-1">
                <i class="fas fa-heart me-1"></i>Interest
            </button>
        </div>

        <a href='Payment_information.aspx?id=<%= Request.QueryString["id"] %>'
            class="btn btn-warning w-50 ms-3 shadow-lg rounded-pill">
            <i class="fas fa-shopping-cart me-2"></i><strong>Buy Now</strong>
        </a>


    </div>

    <div class="modal fade" id="interestModal" tabindex="-1" aria-labelledby="interestModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow">
                <div class="modal-header border-bottom-0">
                    <h5 class="modal-title fw-bold" id="interestModalLabel">I'm Interested</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body pt-0">
                    <asp:HiddenField ID="hdnGadgetIdInterest" runat="server" />
                    <div class="text-center mb-3">
                        <img id="modalInterestImage" src="<%--ImageUrl--%>" class="mb-2 rounded shadow-sm" style="height: 120px; width: auto; object-fit: cover;" />
                        <h6 id="modalInterestName" class="fw-bold text-primary"></h6>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Name <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtInterestName" runat="server" CssClass="form-control border-dark" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtInterestName" ErrorMessage="Name is required." ForeColor="Red" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Phone <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtInterestPhone" runat="server" CssClass="form-control border-dark" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtInterestPhone" ErrorMessage="Phone number is required." ForeColor="Red" />
                        <asp:RegularExpressionValidator
                            ID="RegexPhoneValidator"
                            runat="server"
                            ControlToValidate="txtInterestPhone"
                            ValidationExpression="^[0-9]{10,15}$"
                            ErrorMessage="Phone number must be 10-15 digits"
                            ForeColor="Red"
                            Display="Dynamic" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <asp:TextBox ID="txtInterestEmail" runat="server" CssClass="form-control border-dark" placeholder="Optional" />
                        <asp:RegularExpressionValidator
                            ID="RegexEmailValidator"
                            runat="server"
                            ControlToValidate="txtInterestEmail"
                            ValidationExpression="^[a-zA-Z][a-zA-Z0-9._%+-]{2,}@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                            ErrorMessage="Email must start with a letter, contain at least 3 characters before @, and have a valid domain (e.g., abc@gmail.com)"
                            ForeColor="Red"
                            Display="Dynamic" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Notes</label>
                        <asp:TextBox ID="txtInterestNotes" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control border-dark" />
                    </div>
                    <asp:ValidationSummary
                        ID="vsErrors"
                        runat="server"
                        ShowSummary="true"
                        ShowMessageBox="false"
                        DisplayMode="BulletList"
                        CssClass="alert alert-danger mb-3"
                        HeaderText="Please fix the following errors:" />
                    <div class="d-grid gap-2">
                        <button id="btnSubmitInterest" type="button" class="btn btn-primary rounded-pill">SUBMIT</button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        $(document).ready(function () {
            function getQueryParam(param) {
                const urlParams = new URLSearchParams(window.location.search);
                return urlParams.get(param);
            }

            const gadgetId = getQueryParam('id');

            if (gadgetId) {
                fetchGadgetDetails(gadgetId);
            } else {
                toastr.error("No gadget ID provided.");
                window.location.href = "Default.aspx";
            }


            $('#btnSubmitInterest').on('click', function (e) {
                e.preventDefault();

                if (Page_ClientValidate()) {
                    var gadgetId = $('#<%= hdnGadgetIdInterest.ClientID %>').val();
                    var name = $('#<%= txtInterestName.ClientID %>').val();
                    var phone = $('#<%= txtInterestPhone.ClientID %>').val();
                    var email = $('#<%= txtInterestEmail.ClientID %>').val();
                    var notes = $('#<%= txtInterestNotes.ClientID %>').val();
                    $.ajax({
                        type: "POST",
                        url: "/Home_Pages/GadgetDetails.aspx/GadgetInterest",
                        data: JSON.stringify({
                            gadgetId: gadgetId,
                            name: name,
                            phone: phone,
                            email: email,
                            notes: notes
                        }),
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (response) {
                            var result = response.d;
                            if (result === "Thank you for your interest!") {
                                Swal.fire({
                                    icon: 'success',
                                    title: 'Success!',
                                    text: result,
                                    confirmButtonText: 'OK'
                                }).then(() => {
                                    window.location.href = "Default.aspx";
                                });
                            } else {
                                Swal.fire({
                                    icon: 'error',
                                    title: 'Oops!',
                                    text: result,
                                    confirmButtonText: 'OK'
                                });
                            }
                        },
                        error: function (error) {
                            toastr.error("Error submitting interest: " + error.responseText);
                        }
                    });
                }
            });

            function fetchGadgetDetails(id) {
                $.ajax({
                    type: "POST",
                    url: "/Home_Pages/GadgetDetails.aspx/GetGadgetDetails",
                    data: JSON.stringify({ gadgetId: parseInt(id) }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        debugger;
                        const data = response.d;
                        if (data.success) {
                            const gadget = data.gadget;
                            const imageGallery = $("#<%= imageGallery.ClientID %>");
                            imageGallery.empty();
                            if (gadget.Images && gadget.Images.length > 0) {
                                $.each(gadget.Images, function (index, imageUrl) {
                                    const imageHtml = `
                                        <div class="col-sm-6 col-md-4 col-lg-3">
                                            <div class="card overflow-hidden rounded-4 border-0 shadow-sm">
                                                <img src="/${imageUrl}" class="card-img-top" alt="Gadget image ${index + 1}" style="height: 350px; object-fit: cover;" />
                                            </div>
                                        </div>`;
                                    imageGallery.append(imageHtml);
                                });
                                $('#modalInterestImage').attr('src', `/${gadget.Images[0]}`);
                            }
                            $("#<%= lblName.ClientID %>").text(gadget.Name);
                            $("#<%= lblModel.ClientID %>").text(gadget.Model.Name);
                            $("#<%= lblCompany.ClientID %>").text(gadget.Company.Name);
                            $("#<%= lblPrice.ClientID %>").text("₹" + gadget.Price.toFixed(2));
                            $("#<%= lblResalePrice.ClientID %>").text("₹" + gadget.ResalePrice.toFixed(2));
                            $("#<%= lblBatteryType.ClientID %>").text(gadget.BatteryType.Name);
                            $("#<%= lblBatteryPower.ClientID %>").text(gadget.BatteryPower);
                            $("#<%= lblDualSim.ClientID %>").text(gadget.DualSim ? "Yes" : "No");
                            $("#<%= lblImei.ClientID %>").text(gadget.ImeiNumber);
                            $("#<%= lblImei2.ClientID %>").text(gadget.ImeiNumber2);
                            $("#<%= lblAccessories.ClientID %>").text(gadget.Accessories && gadget.Accessories.length ? gadget.Accessories.join(", ") : "None");
                            $("#<%= lblUnderWarranty.ClientID %>").text(gadget.UnderWarranty ? "Yes" : "No");
                            $("#<%= lblAnyDamage.ClientID %>").text(gadget.AnyDamage ? "Yes" : "No");
                            $("#<%= lblAnyInsurance.ClientID %>").text(gadget.AnyInsurance ? "Yes" : "No");
                            $("#<%= lblDescription.ClientID %>").text(gadget.Description);
                            $("#<%= lblWarrantyNotes.ClientID %>").text(gadget.WarrantyNotes);
                            $("#<%= lblInsuranceNotes.ClientID %>").text(gadget.InsuranceNotes);
                            $("#<%= lblDamageNotes.ClientID %>").text(gadget.DamageNotes);
                            $("#<%= lblOwnerType.ClientID %>").text(gadget.OwnerType.Name);
                            $("#<%= hdnGadgetIdInterest.ClientID %>").val(gadget.Id);
                            $("#<%= lblModelNo.ClientID %>").text(gadget.ModelNumber);

                            $("#modalInterestName").text(gadget.Name);
                        } else {
                            alert(data.message);
                        }
                    },
                });
            }
        });
    </script>
</asp:Content>
