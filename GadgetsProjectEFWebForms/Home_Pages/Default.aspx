<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="GadgetsProjectEFWebForms._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        body {
            margin: 0;
            padding: 0;
            background-repeat: no-repeat;
            background-size: cover;
            background-position: center center;
            transition: background-image 1.5s ease-in-out;
        }

        .container.mt-4 {
            position: relative;
            z-index: 2;
            background-color: rgba(255, 255, 255, 0.85);
            padding: 20px;
            border-radius: 10px;
        }
    </style>
    <div class="container mt-4">
        <h1 class="text-center mb-4 text-primary ">Gadgets Showcase</h1>
        <div class="col-12">
            <hr class="my-4" />
            <div class="row d-flex justify-content-end">
                <div class="col-12 col-md-6 col-lg-4">
                    <div class="form-floating">
                        <input type="text" id="txtSearch" class="form-control" placeholder="Search by name, model or price" />
                        <label for="txtSearch">Search Name / Model / Price</label>
                    </div>
                </div>
            </div>
            <hr class="my-3" />
        </div>
        <div id="gadgetsContainer" class="row">
        </div>
        <nav>
            <ul id="pagination" class="pagination justify-content-center mt-3"></ul>
        </nav>
    </div>
    <div class="modal fade" id="reactionModal" tabindex="-1" aria-labelledby="reactionModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content border border-dark rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold" id="reactionModalLabel">React to Gadget</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <asp:HiddenField ID="hdnGadgetId" runat="server" />
                    <asp:HiddenField ID="hdnReactionType" runat="server" />

                    <div class="text-center mb-3">
                        <img id="modalImage" src="<%--ImageUrl--%>" class="mb-2 rounded-3 shadow-sm" style="height: 150px; width: 150px; object-fit: cover;" />
                        <h6 id="modalGadgetName" class="fw-bold text-primary">Gadget Title Here</h6>
                    </div>

                    <div class="mb-2">
                        <label class="form-label">Name <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtReactName" runat="server" CssClass="form-control border-dark" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtReactName" ErrorMessage="Name is required" ForeColor="Red"></asp:RequiredFieldValidator>
                    </div>
                    <div class="mb-2">
                        <label class="form-label">Phone <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtReactPhone" runat="server" CssClass="form-control border-dark" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtReactPhone" ErrorMessage="Phone is required" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator
                            ID="RegexPhoneValidator"
                            runat="server"
                            ControlToValidate="txtReactPhone"
                            ValidationExpression="^[0-9]{10,15}$"
                            ErrorMessage="Phone number must be 10-15 digits"
                            ForeColor="Red"
                            Display="Dynamic" />
                    </div>
                    <div class="mb-2">
                        <label>Email</label>
                        <asp:TextBox ID="txtReactEmail" runat="server" CssClass="form-control border-dark" placeholder="Optional" />
                        <asp:RegularExpressionValidator
                            ID="RegexEmailValidator"
                            runat="server"
                            ControlToValidate="txtReactEmail"
                            ValidationExpression="^[a-zA-Z][a-zA-Z0-9._%+-]{2,}@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                            ErrorMessage="Email must start with a letter, contain at least 3 characters before @, and have a valid domain (e.g., abc@gmail.com)"
                            ForeColor="Red"
                            Display="Dynamic" />
                    </div>
                    <div class="d-flex justify-content-around fs-2 mb-4" id="reactionOptions">
                        <span class="reaction-option text-secondary" data-type="Like">
                            <i class="fas fa-thumbs-up"></i>
                        </span>
                        <span class="reaction-option text-secondary" data-type="Unlike">
                            <i class="fas fa-thumbs-down"></i>
                        </span>
                        <span class="reaction-option text-secondary" data-type="Favorite">
                            <i class="fas fa-heart"></i>
                        </span>
                    </div>
                    <asp:ValidationSummary
                        ID="vsErrors"
                        runat="server"
                        ShowSummary="true"
                        ShowMessageBox="false"
                        DisplayMode="BulletList"
                        CssClass="alert alert-danger mb-3"
                        HeaderText="Please fix the following errors before submitting the form:" />
                    <div class="d-flex justify-content-between">
                        <button id="btnReactSubmit" type="button" class="btn btn-outline-dark px-4">SUBMIT</button>
                        <button type="button" class="btn btn-outline-dark px-4" data-bs-dismiss="modal">CLOSE</button>
                    </div>
                </div>
            </div>
        </div>
    </div>

   <script type="text/javascript">
       let currentPage = 1;
       const itemsPerPage = 5;
       let allGadgets = [];

       $(document).ready(function () {
           $('#txtSearch').on('change keyup', function () {
               currentPage = 1;
               loadGadgets();
           });
           loadGadgets();
           $('#reactionOptions').on('click', '.reaction-option', function () {
               $('#reactionOptions .reaction-option')
                   .removeClass('text-primary text-danger fw-bold')
                   .addClass('text-secondary');
               const selectedType = $(this).data('type');
               $(this).removeClass('text-secondary');

               if (selectedType === "Like" || selectedType === "Unlike") {
                   $(this).addClass('text-primary fw-bold');
               } else if (selectedType === "Favorite") {
                   $(this).addClass('text-danger fw-bold');
               }

               $('#<%= hdnReactionType.ClientID %>').val(selectedType);
            });

            $('#gadgetsContainer').on('click', '.reaction-btn', function (e) {
                e.preventDefault();
                const gadgetId = $(this).data('id');
                const reactionType = $(this).data('type');
                $('#<%= hdnGadgetId.ClientID %>').val(gadgetId);
                $('#<%= hdnReactionType.ClientID %>').val(reactionType);

                const card = $(this).closest('.card');
                const imageUrl = card.find('.card-img-top').attr('src');
                const gadgetName = card.find('.card-title').text().trim();
                $('#modalImage').attr('src', imageUrl);
                $('#modalGadgetName').text(gadgetName);
                $('#reactionOptions .reaction-option')
                    .removeClass('text-primary text-danger fw-bold')
                    .addClass('text-secondary');
                $('#reactionOptions .reaction-option[data-type="' + reactionType + '"]')
                    .removeClass('text-secondary')
                    .addClass(reactionType === 'Favorite' ? 'text-danger fw-bold' : 'text-primary fw-bold');
                const reactionModal = new bootstrap.Modal(document.getElementById('reactionModal'));
                reactionModal.show();
            });

            $('#btnReactSubmit').on('click', function (e) {
                e.preventDefault();
                if (Page_ClientValidate()) {
                    var gadgetId = $('#<%= hdnGadgetId.ClientID %>').val();
                    var reactionType = $('#<%= hdnReactionType.ClientID %>').val();
                    var name = $('#<%= txtReactName.ClientID %>').val();
                    var phone = $('#<%= txtReactPhone.ClientID %>').val();
                    var email = $('#<%= txtReactEmail.ClientID %>').val();
                    $.ajax({
                        type: "POST",
                        url: "/Home_Pages/Default.aspx/AddReaction",
                        data: JSON.stringify({
                            gadgetId: gadgetId,
                            reactionType: reactionType,
                            name: name,
                            phone: phone,
                            email: email,
                        }),
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (response) {
                            debugger;
                            var result = response.d;
                            if (result === response.d) {
                                toastr.success(result);
                                var modal = bootstrap.Modal.getInstance(document.getElementById('reactionModal'));
                                modal.hide();
                                loadGadgets();
                            } else {
                                toastr.error(result);
                            }
                            $('form')[0].reset();
                        },
                        error: function (error) {
                            alert("Error submitting reaction: " + error);
                        }
                    });
                }
            });

            function loadGadgets() {
                var searchText = $('#txtSearch').val();
                $.ajax({
                    type: "POST",
                    url: "/Home_Pages/Default.aspx/GetGadgets",
                    data: JSON.stringify({
                        searchText: $('#txtSearch').val(),
                        pageNumber: currentPage,
                        pageSize: itemsPerPage
                    }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        allGadgets = response.d || [];
                        if (allGadgets.length === 0) {
                            $('#gadgetsContainer').html('<div class="text-center text-muted">No gadgets found.</div>');
                            $('#pagination').empty();
                            return;
                        }
                        startBackgroundSlideshow();
                        renderGadgets();
                    },
                    error: function (error) {
                        alert("Error loading gadgets: " + error);
                    }
                });
            }

            function renderGadgets() {
                const container = $('#gadgetsContainer');
                container.empty();
                const start = (currentPage - 1) * itemsPerPage;
                const pagedData = allGadgets.slice(start, start + itemsPerPage);
                let html = '';
                pagedData.forEach(g => {
                    html += `
                    <div class="col-6 col-md-3 mb-4">
                        <div class="card h-100 border-0 rounded-4 shadow-sm">
                            <div class="card-img-container" style="height: 300px; overflow: hidden;">
                                <img src="${g.ImageUrl}" class="card-img-top" alt=${g.Name} style="object-fit: cover; width: 100%; height: 100%;" />
                            </div>
                            <div class="card-body p-3">
                                <h5 class="card-title text-truncate fw-bold mb-1">${g.Name}</h5>
                                <h6 class="card-subtitle mb-2 text-muted text-truncate">${g.Model}</h6>
                                <div class="d-flex align-items-center mb-2">
                                    <span class="fw-bold text-success fs-5">
                                        <i class="fas fa-rupee-sign me-1"></i>${g.Price}
                                    </span>
                                </div>
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <a href="#" class="btn btn-sm btn-outline-primary border-0 reaction-btn" data-id="${g.Id}" data-type="Like">
                                        <i class="fas fa-thumbs-up me-1"></i><span class="reaction-count">${g.Likes}</span>
                                    </a>
                                    <a href="#" class="btn btn-sm btn-outline-primary border-0 reaction-btn" data-id="${g.Id}" data-type="Unlike">
                                        <i class="fas fa-thumbs-down me-1"></i><span class="reaction-count">${g.Unlike}</span>
                                    </a>
                                    <a href="#" class="btn btn-sm btn-outline-danger border-0 reaction-btn" data-id="${g.Id}" data-type="Favorite">
                                        <i class="fas fa-heart me-1"></i><span class="reaction-count">${g.Favorites}</span>
                                    </a>
                                </div>
                                <div class="d-flex gap-2 mb-2">
                                    <a href='GadgetDetails.aspx?id=${g.Id}' class="btn btn-outline-primary btn-sm w-50">
                                        <i class="fas fa-info-circle me-1"></i> View Details
                                    </a>
                                    <a href='/Reports/DownloadGadgetPdf.aspx?id=${g.Id}' target="_blank" class="btn btn-outline-success btn-sm w-50">
                                        <i class="fas fa-file-pdf me-1"></i> PDF
                                    </a>
                                </div>
                                <a href='Payment_information.aspx?id=${g.Id}' class="btn btn-warning btn-sm w-100 shadow-sm">
                                    <i class="fas fa-shopping-cart me-1"></i> Buy Now
                                </a>
                            </div>
                        </div>
                    </div>`;
                });
                container.html(html);
                renderPagination(allGadgets.length);
            }

            function renderPagination(totalItems) {
                const totalPages = Math.ceil(totalItems / itemsPerPage);
                const pagination = $("#pagination");
                pagination.empty();

                if (totalPages <= 1) return;
                for (let i = 1; i <= totalPages; i++) {
                    pagination.append(`<li class="page-item ${i === currentPage ? 'active' : ''}">
                    <a class="page-link" href="#">${i}</a>
                </li>`);
                }
                if (currentPage < totalPages) {
                    pagination.append(`<li class="page-item"><a class="page-link" href="#">›</a></li>`);
                }
                $(".page-link").off("click").on("click", function (e) {
                    e.preventDefault();
                    const text = $(this).text();
                    if (text === '›') {
                        currentPage++;
                    } else {
                        currentPage = parseInt(text);
                    }
                    renderGadgets();
                });
            }
            function startBackgroundSlideshow() {
                const bgImages = allGadgets.map(g => g.ImageUrl);
                let bgIndex = 0;
                $('body').css('background-image', 'url(' + bgImages[0] + ')');
                setInterval(() => {
                    bgIndex = (bgIndex + 1) % bgImages.length;
                    $('body').css('background-image', 'url(' + bgImages[bgIndex] + ')');
                }, 8000);
            }
        });

   </script>
</asp:Content>
