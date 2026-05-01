<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="GadgetDetailsRdlc.aspx.cs" Inherits="GadgetsProjectEFWebForms.Reports.GadgetDetailsRdlc" %>

<%@ Register Assembly="Microsoft.ReportViewer.WebForms" Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 1848px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div style="margin: 20px auto; max-width: 21cm; min-width: 18cm; padding: 20px; overflow: auto;">
            <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
            <rsweb:ReportViewer
                ID="ReportViewer1"
                runat="server"
                Width="100%"
                Height="100%"
                AsyncRendering="False"
                SizeToReportContent="True"
                Font-Names="Segoe UI, Tahoma, Arial"
                Font-Size="12pt"
                BorderStyle="Solid"
                BorderColor="#ddd"
                BorderWidth="1px"
                ProcessingMode="Local">
            </rsweb:ReportViewer>
        </div>


    </form>
</body>
</html>
