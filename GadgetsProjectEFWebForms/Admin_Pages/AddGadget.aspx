<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AddGadget.aspx.cs" Inherits="GadgetsProjectEFWebForms.Admin_Pages.AddGadget" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container my-5">
        <div class="card shadow-lg border-0 rounded-4">
            <div class="card-header bg-primary text-white text-center py-4 rounded-top-4">
                <h2 class="mb-0 fw-bold fs-3">
                    <i class="fas fa-microchip me-2"></i>
                    <%: Request.QueryString["id"] != null ? "Edit Gadget" : "Add New Gadget" %>
                </h2>
            </div>
            <div class="card-body p-5">
                <div class="row g-4">
                    <asp:HiddenField ID="hdnGadgetId" runat="server" />
                    <asp:HiddenField ID="hdnSelectedCompany" runat="server" />
                    <asp:HiddenField ID="hdnSelectedModel" runat="server" />
                    <asp:HiddenField ID="hdnSelectedOwnerType" runat="server" />
                    <asp:HiddenField ID="hdnSelectedBatteryType" runat="server" />
                    <asp:HiddenField ID="hdnAccessoryIds" runat="server" />
                    <asp:HiddenField ID="hdnExistingImages" runat="server" />
                    <asp:HiddenField ID="hdnDefaultImage" runat="server" />
                    <div class="col-12">
                        <div class="row g-4">
                            <div class="col-12 col-md-4">
                                <label for="txtName" class="form-label fw-bold">Gadget Name <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter gadget name" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtName" runat="server" ErrorMessage="Gadget Name is required." CssClass="text-danger small mt-1 d-block" />
                                <asp:RegularExpressionValidator ID="revName" runat="server" ControlToValidate="txtName"
                                    ValidationExpression="^[A-Za-z][A-Za-z0-9\s-_]{2,49}$"
                                    ErrorMessage="Name must start with a letter and can contain letters, numbers, spaces, - or _ (3–50 characters)." CssClass="text-danger small mt-1 d-block" />
                            </div>

                            <div class="col-12 col-md-4">
                                <label for="txtModelNo" class="form-label fw-bold">Model Number <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtModelNo" runat="server" CssClass="form-control" placeholder="Enter model number" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="txtModelNo" runat="server" ErrorMessage="Model Number is required." CssClass="text-danger small mt-1 d-block" />
                                <asp:RegularExpressionValidator ID="revModelNo" runat="server" ControlToValidate="txtModelNo"
                                    ValidationExpression="^[A-Za-z0-9-_]{3,20}$"
                                    ErrorMessage="Model Number can only contain letters, numbers, - or _ (3–20 characters)." CssClass="text-danger small mt-1 d-block" />
                            </div>

                            <div class="col-12 col-md-4">
                                <label for="ddlCompany" class="form-label fw-bold">Company <span class="text-danger">*</span></label>
                                <asp:DropDownList ID="ddlCompany" runat="server" ClientIDMode="Static" CssClass="form-select"></asp:DropDownList>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="ddlCompany" runat="server" ErrorMessage="Company is required." CssClass="text-danger small mt-1 d-block" />
                            </div>

                            <div class="col-12 col-md-4">
                                <label for="ddlModel" class="form-label fw-bold">Model <span class="text-danger">*</span></label>
                                <asp:DropDownList ID="ddlModel" runat="server" ClientIDMode="Static" CssClass="form-select"></asp:DropDownList>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" ControlToValidate="ddlModel" runat="server" ErrorMessage="Model is required." CssClass="text-danger small mt-1 d-block" />
                            </div>

                            <div class="col-12 col-md-4">
                                <label for="txtPrice" class="form-label fw-bold">Price <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" TextMode="Number" placeholder="Enter price" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" ControlToValidate="txtPrice" runat="server" ErrorMessage="Price is required." CssClass="text-danger small mt-1 d-block" />
                                <asp:RegularExpressionValidator ID="revPrice" runat="server" ControlToValidate="txtPrice"
                                    ValidationExpression="^\d{1,8}(\.\d{1,2})?$"
                                    ErrorMessage="Enter a valid price (up to 2 decimal places)." CssClass="text-danger small mt-1 d-block" />
                            </div>

                            <div class="col-12 col-md-4">
                                <label for="txtResalePrice" class="form-label fw-bold">Re-Sale Price <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtResalePrice" runat="server" CssClass="form-control" TextMode="Number" placeholder="Enter re-sale price" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" ControlToValidate="txtResalePrice" runat="server" ErrorMessage="Re-Sale Price is required." CssClass="text-danger small mt-1 d-block" />
                                <asp:RegularExpressionValidator ID="revResalePrice" runat="server" ControlToValidate="txtResalePrice"
                                    ValidationExpression="^\d{1,8}(\.\d{1,2})?$"
                                    ErrorMessage="Enter a valid re-sale price (up to 2 decimal places)." CssClass="text-danger small mt-1 d-block" />
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-12">
                    <hr class="my-4" />
                </div>

                <div class="col-12">
                    <div class="row g-4">
                        <div class="col-12 col-md-4">
                            <label for="ddlOwnerType" class="form-label fw-bold">Owner Type <span class="text-danger">*</span></label>
                            <asp:DropDownList ID="ddlOwnerType" runat="server" ClientIDMode="Static" CssClass="form-select"></asp:DropDownList>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator7" ControlToValidate="ddlOwnerType" runat="server" ErrorMessage="Owner Type is required." CssClass="text-danger small mt-1 d-block" />
                        </div>

                        <div class="col-12 col-md-4">
                            <label for="ddlBatteryType" class="form-label fw-bold">Battery Type <span class="text-danger">*</span></label>
                            <asp:DropDownList ID="ddlBatteryType" runat="server" ClientIDMode="Static" CssClass="form-select"></asp:DropDownList>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator8" ControlToValidate="ddlBatteryType" runat="server" ErrorMessage="Battery Type is required." CssClass="text-danger small mt-1 d-block" />
                        </div>

                        <div class="col-12 col-md-4">
                            <label for="txtBatteryPower" class="form-label fw-bold">Battery Power <span class="text-danger">*</span></label>
                            <asp:TextBox ID="txtBatteryPower" runat="server" CssClass="form-control" placeholder="Enter battery power" />
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator9" ControlToValidate="txtBatteryPower" runat="server" ErrorMessage="Battery Power is required." CssClass="text-danger small mt-1 d-block" />
                            <asp:RegularExpressionValidator ID="revBatteryPower" runat="server" ControlToValidate="txtBatteryPower"
                                ValidationExpression="^\d{3,5}\s?mAh$"
                                ErrorMessage="Enter battery power like 3000mAh or 4500 mAh." CssClass="text-danger small mt-1 d-block" />
                        </div>
                    </div>
                </div>

                <div class="col-12">
                    <hr class="my-4" />
                </div>

                <div class="col-12">
                    <div class="row g-4">
                        <div class="col-12 col-md-4">
                            <label for="txtIMEI1" class="form-label fw-bold">IMEI Number 1 <span class="text-danger">*</span></label>
                            <asp:TextBox ID="txtIMEI1" runat="server" CssClass="form-control" placeholder="Enter IMEI number 1" />
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator10" ControlToValidate="txtIMEI1" runat="server" ErrorMessage="IMEI Number 1 is required." CssClass="text-danger small mt-1 d-block" />
                        </div>

                        <div class="col-12 col-md-4">
                            <label for="txtIMEI2" class="form-label fw-bold">IMEI Number 2 <span class="text-danger">*</span></label>
                            <asp:TextBox ID="txtIMEI2" runat="server" CssClass="form-control" placeholder="Enter IMEI number 2" />
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator11" ControlToValidate="txtIMEI2" runat="server" ErrorMessage="IMEI Number 2 is required." CssClass="text-danger small mt-1 d-block" />
                        </div>
                    </div>
                </div>

                <div class="col-12">
                    <div class="row g-4 mt-3">
                        <div class="col-12 col-md-4">
                            <div class="form-check form-switch d-flex align-items-center mb-1">
                                <asp:CheckBox ID="chkWarranty" runat="server" CssClass="form-check-input me-2" />
                                <label for="chkWarranty" class="form-check-label fw-bold">Under Warranty</label>
                            </div>
                            <asp:TextBox ID="txtWarrantyNotes" runat="server" CssClass="form-control mt-1" placeholder="Notes (e.g., warranty end date)" />
                        </div>

                        <div class="col-12 col-md-4">
                            <div class="form-check form-switch d-flex align-items-center mb-1">
                                <asp:CheckBox ID="chkInsurance" runat="server" CssClass="form-check-input me-2" />
                                <label for="chkInsurance" class="form-check-label fw-bold">Any Insurance</label>
                            </div>
                            <asp:TextBox ID="txtInsuranceNotes" runat="server" CssClass="form-control mt-1" placeholder="Notes (e.g., insurance company)" />
                        </div>

                        <div class="col-12 col-md-4">
                            <div class="form-check form-switch d-flex align-items-center mb-1">
                                <asp:CheckBox ID="ChkDamage" runat="server" CssClass="form-check-input me-2" />
                                <label for="ChkDamage" class="form-check-label fw-bold">Any Damage</label>
                            </div>
                            <asp:TextBox ID="txtDamageNotes" runat="server" CssClass="form-control mt-1" placeholder="Notes (e.g., screen crack, dent)" />
                        </div>


                        <div class="col-12 col-md-4">
                            <div class="form-check form-switch d-flex align-items-center mb-1">
                                <asp:CheckBox ID="chkDualSim" runat="server" CssClass="form-check-input me-2" />
                                <label for="chkDualSim" class="form-check-label fw-bold">Dual SIM</label>
                            </div>
                        </div>

                        <div class="col-12 col-md-8">
                            <label for="chkAccessories" class="form-label fw-bold">Accessories</label>
                            <div class="card p-3 border-secondary bg-light">
                                <asp:CheckBoxList ID="chkAccessories" runat="server" ClientIDMode="Static" RepeatDirection="Horizontal" RepeatColumns="3" CssClass="d-flex flex-wrap gap-3"></asp:CheckBoxList>
                            </div>
                        </div>
                        <div class="row">
                            <label for="txtDescription" class="form-label fw-bold">Description</label>

                            <asp:RegularExpressionValidator ID="revDescription" runat="server" ControlToValidate="txtDescription"
                                ValidationExpression="^[A-Za-z0-9\s.,'-]{0,500}$"
                                ErrorMessage="Description can have letters, numbers, and basic punctuation, max 500 characters." CssClass="text-danger small mt-1 d-block" /><asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="Enter a detailed description of the gadget" />
                        </div>
                    </div>
                </div>
                <div class="col-12">
                    <hr class="my-4" />
                </div>

                <div class="col-12">
                    <div class="card p-4 border-dark">
                        <h5 class="card-title text-dark fw-bold mb-3"><i class="fas fa-camera me-2"></i>Upload Images</h5>
                        <label for="fuImages" class="form-label">Choose file(s) to upload</label>
                        <div class="input-group mb-3">
                            <asp:FileUpload ID="fuImages" runat="server" AllowMultiple="true" ClientIDMode="Static" CssClass="form-control" />
                        </div>
                        <div id="imageCountContainer" class="d-none">
                            <p id="imageCount" class="text-muted mb-0"></p>
                        </div>
                        <div id="imagePreview" class="d-flex flex-wrap gap-3 mt-3"></div>
                    </div>
                </div>
                <div class="modal fade" id="genericAddModal" tabindex="-1" aria-labelledby="genericAddModalLabel" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered">
                        <div class="modal-content rounded-3">
                            <div class="modal-header bg-primary text-white text-center py-4  rounded-top-3">
                                <h5 class="modal-title" id="genericAddModalLabel">Add New</h5>
                                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                            </div>
                            <div class="modal-body p-4">
                                <div class="form-floating">
                                    <input type="text" id="txtGenericNewItem" class="form-control" placeholder="Enter new name" />
                                    <label for="txtGenericNewItem">Enter new name</label>
                                    <input type="hidden" id="hdnTargetDropdown" />
                                    <input type="hidden" id="hdnSaveMethod" />
                                    <input type="hidden" id="hdnGetMethod" />
                                </div>
                            </div>
                            <div class="modal-footer d-flex justify-content-between p-3">
                                <button type="button" class="btn btn-outline-secondary rounded-pill" data-bs-dismiss="modal">Cancel</button>
                                <button type="button" class="btn btn-outline-primary rounded-pill" onclick="saveNewItem()">
                                    <i class="fas fa-plus-circle me-2"></i>Save
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-12 mt-4">
                    <asp:ValidationSummary
                        ID="vsErrors"
                        runat="server"
                        ShowSummary="true"
                        ShowMessageBox="false"
                        DisplayMode="BulletList"
                        CssClass="alert alert-danger mb-3"
                        HeaderText="Please fix the following errors before submitting the form:" />

                    <button type="button" id="btnSave" class="btn btn-primary btn-lg px-5 rounded-pill">
                        <i class="fas fa-save me-2"></i>Save Gadget Details
                    </button>
                    <a href="/Admin_Pages/GadgetList.aspx" class="btn btn-secondary btn-lg px-5 rounded-pill">
                        <i class="fas fa-arrow-circle-left  me-1"></i>Back to List
                    </a>
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        var selectedFiles = [];
        var selectedExistingImages = [];
        var selectedNewFiles = [];
        var defaultImage = '';

        $(document).ready(function () {
            loadDropdown('ddlCompany', 'GetCompanies', $('#<%= hdnSelectedCompany.ClientID %>').val());
            loadDropdown('ddlModel', 'GetModels', $('#<%= hdnSelectedModel.ClientID %>').val());
            loadDropdown('ddlOwnerType', 'GetOwnerTypes', $('#<%= hdnSelectedOwnerType.ClientID %>').val());
            loadDropdown('ddlBatteryType', 'GetBatteryTypes', $('#<%= hdnSelectedBatteryType.ClientID %>').val());
            loadAccessories();

            const existingImagesStr = $("#<%= hdnExistingImages.ClientID %>").val();
            if (existingImagesStr) {
                selectedExistingImages = existingImagesStr.split(',').map(item => item.trim()).filter(Boolean);
                const defaultImageName = $("#<%= hdnDefaultImage.ClientID %>").val();
                if (defaultImageName) {
                    defaultImage = defaultImageName;
                } else if (selectedExistingImages.length > 0) {
                    defaultImage = selectedExistingImages[0];
                }
            }

            updatePreview();

            const dropdowns = [
                { id: 'ddlCompany', saveMethod: 'SaveCompany', getMethod: 'GetCompanies', label: 'Company', hiddenFieldId: '<%= hdnSelectedCompany.ClientID %>' },
                { id: 'ddlModel', saveMethod: 'SaveModel', getMethod: 'GetModels', label: 'Model', hiddenFieldId: '<%= hdnSelectedModel.ClientID %>' },
                { id: 'ddlOwnerType', saveMethod: 'SaveOwnerType', getMethod: 'GetOwnerTypes', label: 'Owner Type', hiddenFieldId: '<%= hdnSelectedOwnerType.ClientID %>' },
                { id: 'ddlBatteryType', saveMethod: 'SaveBatteryType', getMethod: 'GetBatteryTypes', label: 'Battery Type', hiddenFieldId: '<%= hdnSelectedBatteryType.ClientID %>' }
            ];

            dropdowns.forEach(drop => {
                const selectedValue = $(`#${drop.hiddenFieldId}`).val();
                loadDropdown(drop.id, drop.getMethod, selectedValue);
                $(`#${drop.id}`).change(function () {
                    if ($(this).val() === '-1') {
                        $('#txtGenericNewItem').val('');
                        $('#genericAddModalLabel').text('Add New ' + drop.label);
                        $('#hdnTargetDropdown').val(drop.id);
                        $('#hdnSaveMethod').val(drop.saveMethod);
                        $('#hdnGetMethod').val(drop.getMethod);
                        $('#genericAddModal').modal('show');
                    }
                });
            });

            if ($("#<%= hdnGadgetId.ClientID %>").val()) {
                $("#applySelectedWrapper").removeClass("d-none");
            }

            $('#btnSave').click(function () {
                debugger;
                if (typeof (Page_ClientValidate) === 'function' && !Page_ClientValidate()) return;

                var formData = new FormData();
                formData.append("gadgetId", $("#<%= hdnGadgetId.ClientID %>").val());
                formData.append("txtName", $("#<%= txtName.ClientID %>").val());
                formData.append("txtModelNo", $("#<%= txtModelNo.ClientID %>").val());
                formData.append("ddlCompany", $("#<%= ddlCompany.ClientID %>").val());
                formData.append("ddlModel", $("#<%= ddlModel.ClientID %>").val());
                formData.append("txtPrice", $("#<%= txtPrice.ClientID %>").val());
                formData.append("txtResalePrice", $("#<%= txtResalePrice.ClientID %>").val());
                formData.append("ddlOwnerType", $("#<%= ddlOwnerType.ClientID %>").val());
                formData.append("ddlBatteryType", $("#<%= ddlBatteryType.ClientID %>").val());
                formData.append("txtBatteryPower", $("#<%= txtBatteryPower.ClientID %>").val());
                formData.append("txtIMEI1", $("#<%= txtIMEI1.ClientID %>").val());
                formData.append("txtIMEI2", $("#<%= txtIMEI2.ClientID %>").val());
                formData.append("chkWarranty", $("#<%= chkWarranty.ClientID %>").is(":checked") ? "on" : "");
                formData.append("txtWarrantyNotes", $("#<%= txtWarrantyNotes.ClientID %>").val());
                formData.append("chkInsurance", $("#<%= chkInsurance.ClientID %>").is(":checked") ? "on" : "");
                formData.append("txtInsuranceNotes", $("#<%= txtInsuranceNotes.ClientID %>").val());
                formData.append("ChkDamage", $("#<%= ChkDamage.ClientID %>").is(":checked") ? "on" : "");
                formData.append("txtDamageNotes", $("#<%= txtDamageNotes.ClientID %>").val());
                formData.append("chkDualSim", $("#<%= chkDualSim.ClientID %>").is(":checked") ? "on" : "");
                formData.append("txtDescription", $("#<%= txtDescription.ClientID %>").val());
                formData.append("defaultImageName", defaultImage);

                var accessories = [];
                $('#<%= chkAccessories.ClientID %> input[type=checkbox]:checked').each(function () {
                    accessories.push($(this).val());
                });
                formData.append("accessories", accessories.join(','));

                const isAddMode = !$("#<%= hdnGadgetId.ClientID %>").val();
                if (isAddMode) {
                    selectedFiles.forEach(file => formData.append("files[]", file));
                } else {
                    var currentSelectedExistingImages = [];
                    $('#imagePreview input[type="checkbox"][data-type="existing"]:checked').each(function () {
                        currentSelectedExistingImages.push($(this).data('url'));
                    });
                    formData.append("checkedImages", currentSelectedExistingImages.join(','));
                    selectedNewFiles.forEach(file => formData.append("files[]", file));
                }

                $('#btnSave').prop('disabled', true).html('<i class="fas fa-spinner fa-spin me-2"></i>Saving...');
                $.ajax({
                    type: "POST",
                    url: "/Admin_Pages/AddGadgetHandler.ashx",
                    data: formData,
                    processData: false,
                    contentType: false,
                    success: function (response) {
                        if (response && response.Success) {
                            Swal.fire({
                                icon: 'success',
                                title: 'Success',
                                text: response.Message,
                                confirmButtonText: 'OK'
                            }).then(() => {
                                window.location.href = "GadgetList.aspx";
                            });
                        } else {
                            Swal.fire({
                                icon: 'error',
                                title: 'Error',
                                text: response?.Message || 'An error occurred.',
                                confirmButtonText: 'OK'
                            });
                        }
                    },
                    complete: function () {
                        $('#btnSave').prop('disabled', false).html('<i class="fas fa-save me-2"></i>Save Gadget Details');
                    }
                });
            });

            $('#<%= fuImages.ClientID %>').change(function () {
                const isAddMode = !$("#<%= hdnGadgetId.ClientID %>").val();
                const newFiles = Array.from(this.files);

                if (isAddMode) {
                    selectedFiles = [...selectedFiles, ...newFiles];
                    selectedFiles = selectedFiles.filter((file, index, self) =>
                        index === self.findIndex(f => f.name === file.name && f.lastModified === file.lastModified)
                    );
                } else {
                    selectedNewFiles = [...selectedNewFiles, ...newFiles];
                    selectedNewFiles = selectedNewFiles.filter((file, index, self) =>
                        index === self.findIndex(f => f.name === file.name && f.lastModified === file.lastModified)
                    );
                }
                this.value = "";
                updatePreview();
            });

        });

        function updatePreview() {
            const preview = $('#imagePreview');
            preview.empty();
            const isAddMode = !$("#<%= hdnGadgetId.ClientID %>").val();
            if (!isAddMode && selectedExistingImages.length > 0) {
                selectedExistingImages.forEach(url => {
                    const isChecked = true;
                    const isDefault = defaultImage === url;
                    const defaultChecked = isDefault ? "checked" : "";
                    const imageDiv = $(`
                    <div class="position-relative me-2 mb-2 d-inline-block existing-image" data-src="${url}">
                        <input type="checkbox" data-type="existing" data-url="${url}" class="form-check-input position-absolute m-1" style="z-index: 2;" ${isChecked} />
                        <img src="${url}" class="img-thumbnail" style="width: 100px; height: 100px; object-fit: cover;" />
                        <input type="radio" name="defaultImage" value="${url}" class="form-check-input position-absolute m-1" style="z-index: 3;" ${defaultChecked} />
                    </div>
                    `)
                    imageDiv.find('input[type="checkbox"]').change(function () {
                        updateImageCount();
                    });
                    imageDiv.find('input[type="radio"]').change(onDefaultImageChange);
                    preview.append(imageDiv);
                });
            }
            const filesToPreview = isAddMode ? selectedFiles : selectedNewFiles;
            filesToPreview.forEach((file, i) => {
                let reader = new FileReader();
                reader.onload = function (e) {
                    const isDefault = defaultImage === file.name;
                    const defaultChecked = isDefault ? "checked" : "";
                    const imageDiv = $(`
                    <div class="position-relative me-2 mb-2 d-inline-block new-upload" data-index="${i}">
                        <input type="radio" name="defaultImage" value="${file.name}" class="form-check-input position-absolute m-1" style="z-index: 2;" ${defaultChecked} />
                        <img src="${e.target.result}" class="img-thumbnail" style="width: 100px; height: 100px; object-fit: cover;" />
                        <button type="button" class="btn-close bg-danger position-absolute top-0 end-0 m-1" aria-label="Remove" onclick="removeImage('new', ${i})"></button>
                    </div>
                `);
                    imageDiv.find('input[type="radio"]').change(onDefaultImageChange);
                    preview.append(imageDiv);
                };
                reader.readAsDataURL(file);
            });
            updateImageCount();
        }

        function updateImageCount() {
            const isAddMode = !$("#<%= hdnGadgetId.ClientID %>").val();
            let totalSelected;
            if (isAddMode) {
                totalSelected = selectedFiles.length;
            } else {
                const checkedExisting = $('#imagePreview input[type="checkbox"][data-type="existing"]:checked').length;
                totalSelected = checkedExisting + selectedNewFiles.length;
            }
            const countText = totalSelected + ' image' + (totalSelected !== 1 ? 's' : '');

            const container = $('#imageCountContainer');
            if (totalSelected > 0) {
                $('#imageCount').text(countText);
                container.removeClass('d-none');
            } else {
                container.addClass('d-none');
            }
        }

        function onDefaultImageChange() {
            defaultImage = $(this).val();
        }

        function removeImage(type, indexOrUrl) {
            const isAddMode = !$("#<%= hdnGadgetId.ClientID %>").val();

            if (isAddMode) {
                if (type === 'new') {
                    if (defaultImage === selectedFiles[indexOrUrl]?.name) {
                        defaultImage = '';
                    }
                    selectedFiles.splice(indexOrUrl, 1);
                }
            } else {
                if (type === 'new') {
                    if (defaultImage === selectedFiles[indexOrUrl]?.name) {
                        defaultImage = '';
                    }
                    selectedNewFiles.splice(indexOrUrl, 1);
                } else if (type === 'existing') {
                    selectedExistingImages = selectedExistingImages.filter(imgUrl => imgUrl !== indexOrUrl);
                    if (defaultImage === indexOrUrl) {
                        defaultImage = '';
                    }
                }
            }
            updatePreview();
        }

        function loadDropdown(dropdownId, getMethod, selectedValue = '') {
            $.ajax({
                type: "POST",
                url: "AddGadget.aspx/" + getMethod,
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    var ddl = $('#' + dropdownId);
                    ddl.empty();
                    ddl.append($('<option></option>').val('').html('Select'));
                    $.each(response.d, function (i, item) {
                        var option = $('<option></option>').val(item.Id).html(item.Name);
                        ddl.append(option);
                    });
                    ddl.append($('<option></option>').val('-1').html('Add New...'));
                    if (selectedValue) ddl.val(selectedValue);
                }
            });
        }

        function saveNewItem() {
            var name = $('#txtGenericNewItem').val().trim();
            var dropdownId = $('#hdnTargetDropdown').val();
            var saveMethod = $('#hdnSaveMethod').val();
            var getMethod = $('#hdnGetMethod').val();
            if (name === '') return;
            $.ajax({
                type: "POST",
                url: "AddGadget.aspx/" + saveMethod,
                data: JSON.stringify({ name: name }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function () {
                    $('#genericAddModal').modal('hide');
                    loadDropdown(dropdownId, getMethod, name);
                }
            });
        }

        function loadAccessories() {
            $.ajax({
                type: "POST",
                url: "/Admin_Pages/AddGadget.aspx/GetAccessories",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    const chkList = $("#chkAccessories");
                    chkList.empty();
                    const selectedStr = $('#<%= hdnAccessoryIds.ClientID %>').val();
                    const selectedIds = selectedStr ? selectedStr.split(',').map(Number) : [];
                    $.each(response.d, function (i, item) {
                        const isChecked = selectedIds.includes(item.Id) ? "checked" : "";
                        const checkboxHtml = `
                    <div class="form-check form-check-inline">
                        <input type="checkbox" class="form-check-input" id="acc_${item.Id}" value="${item.Id}" ${isChecked} />
                        <label class="form-check-label" for="acc_${item.Id}">${item.Name}</label>
                    </div>`;
                        chkList.append(checkboxHtml);
                    });
                }
            });
        }

        function resetForm() {
            $('form')[0].reset();
            $('#<%= hdnGadgetId.ClientID %>').val('');
            $('#<%= hdnExistingImages.ClientID %>').val('');
            $('#imagePreview').empty();
            selectedFiles = [];
            selectedExistingImages = [];
            selectedNewFiles = [];
            defaultImage = '';
            updatePreview();
        }
    </script>
</asp:Content>
