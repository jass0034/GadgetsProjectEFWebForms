using GadgetsProjectEFWebForms.Models.Reports;
using GadgetsProjectEFWebForms.Services;
using Microsoft.Reporting.WebForms;
using System;
using System.Collections.Generic;

namespace GadgetsProjectEFWebForms.Reports
{
    public partial class DownloadGadgetPdf : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int gadgetId = 0;
            if (Request.QueryString["id"] != null)
            {
                int.TryParse(Request.QueryString["id"], out gadgetId);
            }
            if (gadgetId == 0)
            {
                Response.StatusCode = 400;
                Response.End();
                return;
            }
            var service = new GadgetService();
            var reportData = service.GetGadgetReportData(gadgetId);
            string gadgetName = reportData.Name;
            LocalReport report = new LocalReport();
            report.ReportPath = Server.MapPath("~/Reports/GadgetReport.rdlc");
            report.DataSources.Clear();
            report.DataSources.Add(new ReportDataSource("GadgetReportDataSet", new List<GadgetReportDto> { reportData }));
            string mimeType, encoding, extension;
            string[] streamIds;
            Warning[] warnings;
            byte[] bytes = report.Render("PDF", null, out mimeType, out encoding, out extension, out streamIds, out warnings);
            Response.Clear();
            Response.ContentType = "application/pdf";
            string sanitizedGadgetName = string.IsNullOrWhiteSpace(gadgetName) ? "GadgetDetails" : gadgetName;
            sanitizedGadgetName = sanitizedGadgetName.Replace(" ", "_").Replace("/", "_").Replace("\\", "_");
            string filename = $"{sanitizedGadgetName}_{DateTime.Now.Year}.pdf";
            Response.AddHeader("Content-Disposition", $"attachment; filename={filename}");
            Response.BinaryWrite(bytes);
            Response.End();
        }
    }
}