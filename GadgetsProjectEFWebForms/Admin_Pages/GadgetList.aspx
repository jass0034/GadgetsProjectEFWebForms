<%@ Page Title="Gadget List" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="GadgetList.aspx.cs" Inherits="GadgetsProjectEFWebForms.Admin_Pages.GadgetList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-4">
        <header class="text-center mb-5">
            <h1 class="display-5 text-primary fw-bold">
                <i class="fas fa-mobile-alt me-3"></i>Gadget Management Dashboard
            </h1>
        </header>

        <section id="filter-section" class="card shadow-lg mb-5 rounded-4 border-0">
            <div class="card-body p-4 p-md-5">
                <h3 class="card-title text-primary mb-4 fw-semibold">
                    <i class="fas fa-filter me-2"></i>Filter and Search Gadgets
                </h3>
                <div class="row g-4">
                    <div class="col-12 col-md-6 col-lg-4">
                        <div class="form-floating">
                            <input type="text" id="txtSearch" class="form-control" placeholder="Search by name or model #" />
                            <label for="txtSearch">Search Name / Model</label>
                        </div>
                    </div>
                    <div class="col-12 col-md-6 col-lg-4">
                        <div class="form-floating">
                            <select id="ddlCompany" class="form-select"></select>
                            <label for="ddlCompany">Company</label>
                        </div>
                    </div>
                    <div class="col-12 col-md-6 col-lg-4">
                        <div class="form-floating">
                            <select id="ddlModel" class="form-select"></select>
                            <label for="ddlModel">Model</label>
                        </div>
                    </div>
                    <div class="col-12 col-md-6 col-lg-4">
                        <div class="form-floating">
                            <select id="ddlBattery" class="form-select"></select>
                            <label for="ddlBattery">Battery Type</label>
                        </div>
                    </div>
                    <div class="col-12 col-md-6 col-lg-4">
                        <div class="form-floating">
                            <input type="text" id="txtPrice" class="form-control" placeholder="Max Price ₹" />
                            <label for="txtPrice">Max Price ₹</label>
                        </div>
                    </div>
                    <div class="col-12 col-md-6 col-lg-4">
                        <div class="form-floating">
                            <input type="text" id="txtReSale" class="form-control" placeholder="Max Resale Price ₹" />
                            <label for="txtReSale">Max Resale Price ₹</label>
                        </div>
                    </div>
                    <div class="col-12 col-md-4">
                        <label for="ddlWarranty" class="form-label text-muted">Warranty</label>
                        <select id="ddlWarranty" class="form-select">
                            <option value="">All</option>
                            <option value="1">Yes</option>
                            <option value="0">No</option>
                        </select>
                    </div>
                    <div class="col-12 col-md-4">
                        <label for="ddlInsurance" class="form-label text-muted">Insurance</label>
                        <select id="ddlInsurance" class="form-select">
                            <option value="">All</option>
                            <option value="1">Yes</option>
                            <option value="0">No</option>
                        </select>
                    </div>
                    <div class="col-12 col-md-4">
                        <label for="ddlIsSold" class="form-label text-muted">Status</label>
                        <select id="ddlIsSold" class="form-select">
                            <option value="">All</option>
                            <option value="1">Sold</option>
                            <option value="0">Available</option>
                        </select>
                    </div>
                </div>
                <div class="col-12 col-md-6 col-lg-4 mt-3">
                    <div class="d-flex gap-2 flex-wrap">
                        <button type="button" id="btnReset" class="btn btn-primary btn-sm px-3">
                            <i class="fas fa-sync me-1"></i>Reset
                        </button>
                        <a href="/Admin_Pages/AddGadget.aspx" class="btn btn-secondary btn-sm px-4">
                            <i class="fas fa-plus-circle me-1"></i>Add New Gadget
                        </a>
                    </div>
                </div>
            </div>
        </section>

        <section id="gadget-list-section" class="card shadow-lg rounded-4 border-0">
            <div class="card-body p-4">
                <div class="table-responsive">
                    <table class="table table-striped table-hover align-middle text-center" style="min-width: 1200px;">
                        <thead class="table-dark">
                            <tr>
                                <th>Name</th>
                                <th>Model</th>
                                <th>Company</th>
                                <th>Model #</th>
                                <th>Price ₹</th>
                                <th>Re-Sale ₹</th>
                                <th>Owner</th>
                                <th>Images</th>
                                <th>Warranty</th>
                                <th>Insurance</th>
                                <th>IsSold</th>
                                <th>IMEI 1</th>
                                <th>IMEI 2</th>
                                <th>Accessories</th>
                                <th>Dual SIM</th>
                                <th>Other Info</th>
                                <th>Likes</th>
                                <th>Dislikes</th>
                                <th>Favorite</th>
                                <th>Created</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody id="gadgetsTableBody"></tbody>
                    </table>
                    <div class="d-flex justify-content-center mt-3">
                        <nav>
                            <ul id="pagination" class="pagination"></ul>
                        </nav>
                    </div>
                </div>
            </div>
        </section>
    </div>

    <div class="modal fade" id="imagePreviewModal" tabindex="-1" aria-labelledby="imagePreviewModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-l">
            <div class="modal-content border-0 shadow-lg rounded-4">
                <div class="modal-header bg-dark text-white border-0">
                    <h5 class="modal-title" id="imagePreviewModalLabel">Image Preview</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body p-0">
                    <img id="modalImage" src="<%--ImageUrl--%>" class="img-thumbnail" alt="Gadget Image" style="width: 100%; height: 100%; object-fit: cover;" />
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="otherInfoModal" tabindex="-1" aria-labelledby="otherInfoLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content shadow-lg rounded-4 border-0">
                <div class="modal-header bg-dark text-white border-0">
                    <h5 class="modal-title fw-bold" id="otherInfoLabel">
                        <i class="fas fa-info-circle me-2"></i>Gadget Extra Details
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body bg-light p-4">
                    <div class="row g-3">
                        <div class="col-12 col-md-6">
                            <p class="fw-semibold text-muted mb-1">Warranty Notes:</p>
                            <p id="warrantyNotesText" class="text-dark"></p>
                        </div>
                        <div class="col-12 col-md-6">
                            <p class="fw-semibold text-muted mb-1">Insurance Notes:</p>
                            <p id="insuranceNotesText" class="text-dark"></p>
                        </div>
                        <div class="col-12 col-md-6">
                            <p class="fw-semibold text-muted mb-1">Damage Notes:</p>
                            <p id="damageNotesText" class="text-dark"></p>
                        </div>
                        <div class="col-12 col-md-6">
                            <p class="fw-semibold text-muted mb-1">Description:</p>
                            <p id="descriptionText" class="text-dark"></p>
                        </div>
                        <div class="col-12 col-md-6">
                            <p class="fw-semibold text-muted mb-1">Battery Type:</p>
                            <p id="batteryTypeText" class="text-dark"></p>
                        </div>
                        <div class="col-12 col-md-6">
                            <p class="fw-semibold text-muted mb-1">Battery Power:</p>
                            <p id="batteryPowerText" class="text-dark"></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script type="text/javascript">
        let currentPage = 1;
        const itemsPerPage = 4;
        $(document).ready(function () {
            loadDropdown('ddlCompany', 'GetCompanies');
            loadDropdown('ddlModel', 'GetModels');
            loadDropdown('ddlBattery', 'GetBatteryTypes');
            fetchAllAccessories(loadGadgets);

            $('#ddlCompany, #ddlModel, #ddlBattery, #ddlWarranty, #ddlInsurance, #ddlIsSold, #txtPrice, #txtReSale, #txtSearch').on('change keyup', function () {
                loadGadgets();
            });
            $('#btnReset').on('click', function () {
                $('#ddlCompany, #ddlModel, #ddlBattery, #ddlWarranty, #ddlInsurance, #ddlIsSold').val('');
                $('#txtPrice, #txtReSale, #txtSearch').val('');
                loadGadgets();
            });

            function loadDropdown(dropdownId, methodName) {
                $.ajax({
                    type: "POST",
                    url: "GadgetList.aspx/" + methodName,
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        var ddl = $('#' + dropdownId);
                        ddl.empty().append($('<option></option>').val('').html('Select'));
                        $.each(response.d, function (i, item) {
                            ddl.append($('<option></option>').val(item.Id).html(item.Name));
                        });
                    }
                });
            }

            function renderPagination(totalItems) {
                const totalPages = Math.ceil(totalItems / itemsPerPage);
                const pagination = $("#pagination");
                pagination.empty();

                if (totalPages <= 1) return;
                for (let i = 1; i <= totalPages; i++) {
                    const li = `<li class="page-item ${i === currentPage ? 'active' : ''}">
                        <a class="page-link" href="#">${i}</a>
                    </li>`;
                    pagination.append(li);
                }
                if (currentPage < totalPages) {
                    pagination.append(`<li class="page-item">
                        <a class="page-link" href="#">›</a>
                    </li>`);
                }
                $(".page-link").off("click").on("click", function (e) {
                    e.preventDefault();
                    const text = $(this).text();
                    if (text === '›') {
                        currentPage++;
                    } else {
                        currentPage = parseInt(text);
                    }
                    loadGadgets(); 
                });
            }

            var allAccessories = [];

            function fetchAllAccessories(callback) {
                $.ajax({
                    type: "POST",
                    url: "GadgetList.aspx/GetAllAccessories",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        allAccessories = response.d || [];
                        if (callback) callback();
                    }
                });
            }

            function loadGadgets() {
                var searchText = $('#txtSearch').val();
                var companyId = $('#ddlCompany').val() || null;
                var modelId = $('#ddlModel').val() || null;
                var batteryTypeId = $('#ddlBattery').val() || null;
                var price = $('#txtPrice').val() || null;
                var reSalePrice = $('#txtReSale').val() || null;
                var warranty = $('#ddlWarranty').val() || null;
                var insurance = $('#ddlInsurance').val() || null;
                var isSold = $('#ddlIsSold').val() || null;

                $.ajax({
                    type: "POST",
                    url: "GadgetList.aspx/GetGadgets",
                    data: JSON.stringify({
                        searchText: $('#txtSearch').val(),
                        companyId: parseInt($('#ddlCompany').val()) || null,
                        modelId: parseInt($('#ddlModel').val()) || null,
                        batteryTypeId: parseInt($('#ddlBattery').val()) || null,
                        price: parseFloat($('#txtPrice').val()) || null,
                        resalePrice: parseFloat($('#txtReSale').val()) || null,
                        underWarranty: $('#ddlWarranty').val() !== "" ? $('#ddlWarranty').val() === "1" : null,
                        anyInsurance: $('#ddlInsurance').val() !== "" ? $('#ddlInsurance').val() === "1" : null,
                        isSold: $('#ddlIsSold').val() !== "" ? $('#ddlIsSold').val() === "1" : null
                    }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        var gadgets = response.d;
                        var tbody = $("#gadgetsTableBody");
                        tbody.empty();
                        if (gadgets && gadgets.length > 0) {
                            const start = (currentPage - 1) * itemsPerPage;
                            const pagedData = gadgets.slice(start, start + itemsPerPage);
                            $.each(pagedData, function (i, g) {
                                var imagesHtml = "";
                                if (g.ImageLinks && g.ImageLinks.length > 0) {
                                    g.ImageLinks.forEach(function (imgUrl, idx) {
                                        var url = imgUrl.charAt(0) === '/' ? imgUrl : '/' + imgUrl;
                                        imagesHtml += `<div class="mb-1">
                                            <a class="text-decoration-none d-inline-block" href="javascript:void(0);" onclick="showImagePopup('${url}')">image${idx + 1}</a>
                                        </div>`;
                                    });
                                }
                                var accessoriesHtml = `<div class="d-flex flex-column align-items-start">`;
                                if (g.AccessoryList) {
                                    var selected = g.AccessoryList.split(',').map(x => x.trim());
                                    allAccessories.forEach(function (acc) {
                                        var checked = selected.includes(acc.Name) ? "checked" : "";
                                        accessoriesHtml += `<div class="form-check mb-1">
                                        <input class="form-check-input" type="checkbox" disabled ${checked}>
                                        <label class="form-check-label">${acc.Name}</label>
                                        </div>`;
                                    });
                                }
                                accessoriesHtml += `</div>`;

                                var actionsHtml =
                                    `<div class="d-flex justify-content-center">` +
                                    `<a href='AddGadget.aspx?id=${g.GadgetId}' class='btn btn-sm btn-outline-primary me-2'><i class='fas fa-edit action-icon'></i></a> ` +
                                    `<button type="button" class="btn btn-sm btn-outline-danger" onclick="deleteGadget(${g.GadgetId})"><i class="fas fa-trash-alt action-icon"></i></button>` +
                                    `</div>`;

                                var likeHtml = `<i class="fas fa-thumbs-up text-primary me-1"></i>${g.LikeCount}`;
                                var UnlikeHtml = `<i class="fas fa-thumbs-down text-primary me-1"></i>${g.UnlikeCount}`;
                                var favHtml = `<i class="fas fa-heart text-danger me-1"></i>${g.FavoriteCount}`;

                                var created = Createon(g.CreatedOn);

                                var row = `
                                <tr>
                                    <td>${g.Name}</td>
                                    <td>${g.Model}</td>
                                    <td>${g.Company}</td>
                                    <td>${g.ModelNumber}</td>
                                    <td>${parseFloat(g.Price).toFixed(2)}</td>
                                    <td>${parseFloat(g.ReSalePrice).toFixed(2)}</td>
                                    <td>${g.OwnerType}</td>
                                    <td>${imagesHtml}</td>
                                    <td><input type="checkbox" disabled ${g.UnderWarranty ? 'checked' : ''} /></td>
                                    <td><input type="checkbox" disabled ${g.AnyInsurance ? 'checked' : ''} /></td>
                                    <td><input type="checkbox" disabled ${g.IsSold ? 'checked' : ''} /></td>
                                    <td>${g.ImeiNumber}</td>
                                    <td>${g.ImeiNumber2}</td>
                                    <td>${accessoriesHtml}</td>
                                    <td><input type="checkbox" disabled ${g.DualSim ? 'checked' : ''} /></td>
                                    <td><a href="javascript:void(0);" onclick="showOtherInfo('${escapeHtml(g.WarrantyNotes)}', '${escapeHtml(g.InsuranceNotes)}', '${escapeHtml(g.DamageNotes)}', '${escapeHtml(g.Description)}', '${escapeHtml(g.BatteryType)}', '${escapeHtml(g.BatteryPower)}')">see ></a></td>
                                    <td>${likeHtml}</td>
                                    <td>${UnlikeHtml}</td>
                                    <td>${favHtml}</td>
                                    <td>${created}</td>
                                    <td>${actionsHtml}</td>
                                </tr>`;
                                tbody.append(row);
                            });
                            renderPagination(gadgets.length);
                        } else {
                            tbody.append(`<tr><td colspan="21">No gadgets found.</td></tr>`);
                            $("#pagination").empty();
                        }
                    },
                    error: function (xhr, status, error) {
                        console.error("Failed to load gadgets:", error);
                        tbody.append(`<tr><td colspan="21">Error loading data. Please try again.</td></tr>`);
                    }
                });
            }

            function Createon(dateStr) {
                if (!dateStr) return '';
                const match = /\/Date\((\d+)\)\//.exec(dateStr);
                if (match) {
                    const date = new Date(parseInt(match[1]));
                    return `${date.getDate().toString().padStart(2, '0')}-${["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"][date.getMonth()]}-${date.getFullYear()}`;
                }
                return dateStr;
            }

            function escapeHtml(unsafe) {
                if (!unsafe) return "";
                return unsafe
                    .replace(/&/g, "&amp;")
                    .replace(/</g, "&lt;")
                    .replace(/>/g, "&gt;")
                    .replace(/"/g, "&quot;")
                    .replace(/'/g, "&#039;");
            }

            window.deleteGadget = function (id) {
                if (!confirm("Are you sure you want to delete this gadget?")) return;
                $.ajax({
                    type: "POST",
                    url: "GadgetList.aspx/DeleteGadget",
                    data: JSON.stringify({ gadgetId: id }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (res) {
                        toastr.success("Gadget deleted successfully.");
                        loadGadgets();
                    },
                    error: function () {
                        toastr.error("Error deleting gadget.");
                    }
                });
            };

            window.showImagePopup = function (imageUrl) {
                $('#modalImage').attr('src', imageUrl);
                new bootstrap.Modal(document.getElementById('imagePreviewModal')).show();
            };

            window.showOtherInfo = function (w, i, d, desc, bType, bPower) {
                $("#warrantyNotesText").text(w || "N/A");
                $("#insuranceNotesText").text(i || "N/A");
                $("#damageNotesText").text(d || "N/A");
                $("#descriptionText").text(desc || "N/A");
                $("#batteryTypeText").text(bType || "N/A");
                $("#batteryPowerText").text(bPower || "N/A");
                new bootstrap.Modal(document.getElementById('otherInfoModal')).show();
            };
        });
    </script>
</asp:Content>


