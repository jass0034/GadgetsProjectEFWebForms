using GadgetsProjectEFWebForms.Models;
using GadgetsProjectEFWebForms.Services;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography.X509Certificates;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GadgetsProjectEFWebForms.Admin_Pages
{
    public partial class Accessories : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || Session["IsAdmin"] == null || !(bool)Session["IsAdmin"])
            {
                Response.Redirect("~/Home_Pages/Login.aspx");
                return;
            }
            if (!IsPostBack)
            {
                BindAccessoriesGrid();
            }
        }

        private void BindAccessoriesGrid()
        {
            var service = new AccessoryService();
            var accessories = service.GetAllAccessories().ToList();

            gvAccessories.DataSource = accessories;
            gvAccessories.DataBind();
        }
        [WebMethod]
        public static string AddAccessory(string name)
        {
            if (string.IsNullOrWhiteSpace(name) )
            {
                return "Invalid accessory name.";
            }
            var service = new AccessoryService();
            var accessory = new Accessory
            {
                Name = name.Trim(),
                CreatedBy = Convert.ToInt32(HttpContext.Current.Session["UserId"]),
                IsDefault = false
            };
            var addedAccessory = service.AddAccessory(accessory);

            return addedAccessory != null ? "Accessory added successfully" : "Failed to add accessory";
        }
        [WebMethod]
        public static string UpdateAccessory(int id , string name)
        {
            var service = new AccessoryService();
            DateTime modifiedOn = DateTime.Now;
            var updateAccessory=service.UpdateAccessory(id, name);
            if (updateAccessory != null)
                return "Accessory Updated  Successfully ";
            else
                return "Update failed. Default accessories cannot be modified or accessory not found.";
        }
        [WebMethod]
        public static string DeleteAccessory(int id)
        {
            var service=new AccessoryService();
            var deleteAccessory=service.DeleteAccessory(id);
            if (deleteAccessory != null)
                return "Accessory Deleted Successfully";
            else
                return "Delete failed. Default accessories cannot be modified or accessory not found.";
        }
    }
}