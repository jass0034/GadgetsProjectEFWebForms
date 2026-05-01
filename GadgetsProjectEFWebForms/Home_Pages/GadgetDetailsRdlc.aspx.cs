using GadgetsProjectEFWebForms.Models.Reports;
using GadgetsProjectEFWebForms.Services;
using Microsoft.Reporting.WebForms;
using System;
using System.Collections.Generic;

namespace GadgetsProjectEFWebForms.Reports
{
    public partial class GadgetDetailsRdlc : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadGadgetReport();
            }
        }
        private void LoadGadgetReport()
        {
            int gadgetId = 0;
            if (Request.QueryString["id"] != null)
            {
                int.TryParse(Request.QueryString["id"], out gadgetId);
            }
            if(gadgetId == 0)
            {
                return;
            }
            var service = new GadgetService();
            var reportData = service.GetGadgetReportData(gadgetId);

            ReportViewer1.ProcessingMode = ProcessingMode.Local;
            ReportViewer1.LocalReport.ReportPath = Server.MapPath("~/Reports/GadgetReport.rdlc");
            ReportViewer1.LocalReport.DataSources.Clear();
            ReportViewer1.LocalReport.DataSources.Add(
                new ReportDataSource("GadgetReportDataSet", new List<GadgetReportDto> { reportData }));
            //ReportViewer1.LocalReport.DataSources.Add(
            //   new ReportDataSource("GadgetImageDataSet", reportData.Images));
            ReportViewer1.LocalReport.Refresh();
        }

    }
}
