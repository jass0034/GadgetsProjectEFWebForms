<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Accessories.aspx.cs" Inherits="GadgetsProjectEFWebForms.Admin_Pages.Accessories" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid bg-light py-5">
        <div class="row justify-content-center">
            <div class="col-md-5 col-lg-4">
                <div class="card border-0 shadow-lg p-5 rounded-3">
                    <h2 class="text-center fw-bold mb-4 text-primary mb-0 fw-bold fs-3">Add New Accessory</h2>
                    <hr class="mb-4" />
                    <div class="form-floating mb-4">
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Accessory Name" MaxLength="50"></asp:TextBox>
                        <label for="txtName">Accessory Name<span class="text-danger">*</span></label>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtName" runat="server" ErrorMessage="Name is required." ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator
                            ID="RegexNameValidator"
                            runat="server"
                            ControlToValidate="txtName"
                            ValidationExpression="^[A-Za-z][A-Za-z0-9\s]{2,49}$"
                            ErrorMessage="Accessory Name must start with a letter and be 3–50 characters long (letters, numbers, spaces allowed)."
                            ForeColor="Red"
                            Display="Dynamic" />
                    </div>
                    <div class="d-grid gap-2">
                        <asp:LinkButton ID="btnSave" runat="server" CssClass="btn btn-primary btn-lg">
                            <i class="fa-solid fa-plus-circle"></i> Add Accessory
                        </asp:LinkButton>
                        <a href="GadgetList.aspx" class="btn btn-link text-decoration-none">Back to Gadget List</a>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-12">
            <hr class="my-4" />
        </div>
        <div class="container mt-4">
            <asp:GridView ID="gvAccessories" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered table-striped">
                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="ID" Visible="false" />
                    <asp:BoundField DataField="Name" HeaderText="Accessory Name" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <button type="button" class="btn btn-sm btn-primary btn-edit"
                                data-id='<%# Eval("Id") %>'
                                data-name='<%# Eval("Name") %>'
                                <%# (bool)Eval("IsDefault") ? "disabled='disabled' title='Default accessory cannot be edited'" : "" %>>
                                <i class="fas fa-edit"></i>
                            </button>
                            <button type="button" class="btn btn-sm btn-danger btn-delete"
                                data-id='<%# Eval("Id") %>'
                                <%# (bool)Eval("IsDefault") ? "disabled='disabled' title='Default accessory cannot be deleted'" : "" %>>
                                <i class="fas fa-trash-alt"></i>
                            </button>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
    <script type="text/javascript">
        $(document).ready(function () {
            $('#<%= btnSave.ClientID %>').click(function (e) {
                e.preventDefault();
                saveAccessory();
            });
            $('#<%= txtName.ClientID %>').keypress(function (e) {
                if (e.which === 13) {
                    e.preventDefault();
                    saveAccessory();
                }
            });
            function saveAccessory() {
                if (typeof (Page_ClientValidate) == 'function' && !Page_ClientValidate()) return;
                var name = $('#<%= txtName.ClientID %>').val().trim();
                var editingId = $('#<%= btnSave.ClientID %>').data("editingId");
                let url = editingId ? "UpdateAccessory" : "AddAccessory";
                let data = editingId ? { id: editingId, name: name } : { name: name };
                $.ajax({
                    type: "POST",
                    url: "/Admin_Pages/Accessories.aspx/" + url,
                    contentType: "application/json;charset=utf-8",
                    dataType: "json",
                    data: JSON.stringify(data),
                    success: function (response) {
                        Swal.fire("Success", response.d, "success").then(() => {
                            $('#<%= btnSave.ClientID %>').removeData("editingId").text("Add Accessory");
                            $('#<%= txtName.ClientID %>').val('');
                            location.reload();
                        });
                    },
                    error: function () {
                        Swal.fire("Error", "Something went wrong.", "error");
                    }
                });
            }
            $('.btn-edit').click(function (e) {
                e.preventDefault();
                if ($(this).is(':disabled')) return;
                const id = $(this).data('id');
                const name = $(this).data('name');
                $('#<%= txtName.ClientID %>').val(name);
                $('#<%= btnSave.ClientID %>').data('editingId', id).text("Update Accessory");
            });
            $('.btn-delete').click(function (e) {
                e.preventDefault();
                if ($(this).is(':disabled')) return;
                const id = $(this).data('id');
                Swal.fire({
                    title: 'Are you sure?',
                    text: "You can't undo this!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonText: 'Yes, delete it!'
                }).then((result) => {
                    if (result.isConfirmed) {
                        $.ajax({
                            type: "POST",
                            url: "/Admin_Pages/Accessories.aspx/DeleteAccessory",
                            contentType: "application/json;charset=utf-8",
                            dataType: "json",
                            data: JSON.stringify({ id: id }),
                            success: function (response) {
                                Swal.fire("Deleted!", response.d, "success").then(() => {
                                    location.reload();
                                });
                            },
                            error: function () {
                                Swal.fire("Error", "Failed to delete accessory.", "error");
                            }
                        });
                    }
                });
            });
        });
    </script>
</asp:Content>
