using GadgetsProjectEFWebForms.Data;
using GadgetsProjectEFWebForms.Models;
using GadgetsProjectEFWebForms.Services;
using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GadgetsProjectEFWebForms.Admin_Pages
{
    public partial class AddGadget : System.Web.UI.Page
    {
        private readonly GadgetService _gadgetService = new GadgetService();
        private readonly AccessoryService _accessoryService = new AccessoryService();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || Session["IsAdmin"] == null || !(bool)Session["IsAdmin"])
            {
                Response.Redirect("~/Home_Pages/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {

                BindAccessories();

                if (Request.QueryString["id"] != null)
                {
                    hdnGadgetId.Value = Request.QueryString["id"];
                    LoadForEdit();
                }

            }

        }
        private void BindAccessories()
        {
            var accessories = _accessoryService.GetAllAccessories();
            chkAccessories.Items.Clear();
            foreach (var acc in accessories)
            {
                chkAccessories.Items.Add(new ListItem(acc.Name, acc.Id.ToString()));
            }
        }
        private void LoadForEdit()
        {
            string idStr = Request.QueryString["id"];
            if (!string.IsNullOrEmpty(idStr) && int.TryParse(idStr, out int id))
            {
                var gadget = _gadgetService.GetGadgetById(id);
                if (gadget != null)
                {
                    txtName.Text = gadget.Name;
                    hdnSelectedCompany.Value = gadget.CompanyId.ToString();
                    hdnSelectedModel.Value = gadget.ModelId.ToString();
                    txtModelNo.Text = gadget.ModelNumber;
                    hdnSelectedOwnerType.Value = gadget.OwnerTypeId.ToString();
                    txtPrice.Text = gadget.Price.ToString();
                    txtResalePrice.Text = gadget.ResalePrice.ToString();
                    txtIMEI1.Text = gadget.ImeiNumber;
                    txtIMEI2.Text = gadget.ImeiNumber2;
                    chkWarranty.Checked = gadget.UnderWarranty ?? false;
                    txtWarrantyNotes.Text = gadget.WarrantyNotes;
                    chkInsurance.Checked = gadget.AnyInsurance ?? false;
                    txtInsuranceNotes.Text = gadget.InsuranceNotes;
                    ChkDamage.Checked = gadget.AnyDamage ?? false;
                    txtDamageNotes.Text = gadget.DamageNotes;
                    hdnSelectedBatteryType.Value = gadget.BatteryTypeId.ToString();
                    txtBatteryPower.Text = gadget.BatteryPower;
                    chkDualSim.Checked = gadget.DualSim ?? false;
                    txtDescription.Text = gadget.Description;
                    hdnGadgetId.Value = gadget.Id.ToString();


                    List<string> selectedIds = new List<string>();

                    foreach (var mapping in gadget.GadgetAccessoriesMappings)
                    {
                        var item = chkAccessories.Items.FindByValue(mapping.AccessoryId.ToString());
                        if (item != null)
                        {
                            item.Selected = true;
                            selectedIds.Add(mapping.AccessoryId.ToString());
                        }
                    }

                    hdnAccessoryIds.Value = string.Join(",", selectedIds);
                    List<string> imageUrls = new List<string>();
                    foreach (var img in gadget.Images)
                    {
                        imageUrls.Add(ResolveUrl("~/" + img.ImageUrl));
                    }
                    hdnExistingImages.Value = string.Join(",", imageUrls);
                }
            }
        }

        [WebMethod]
        public static IEnumerable<object> GetAccessories()
        {
            using (var context = new ApplicationDbContext())
            {

                var service = new AccessoryService();
                return service.GetAllAccessories();
            }
        }

        [WebMethod]
        public static IEnumerable<object> GetCompanies()
        {
            using (var context = new ApplicationDbContext())
            {

                var service = new GadgetService();
                var company= service.GetAllCompanies();
                return company.OrderBy(c => c.Name);
            }
        }
        [WebMethod]
        public static void SaveCompany(string name)
        {
            using (var context = new ApplicationDbContext())
            {
                if (!context.Companies.Any(c => c.Name == name))
                {
                    context.Companies.Add(new Company { Name = name });
                    context.SaveChanges();
                }
            }
        }

        [WebMethod]
        public static IEnumerable<object> GetModels()
        {
            using (var context = new ApplicationDbContext())
            {

                var service = new GadgetService();
                var models = service.GetAllModels(); 
                return models.OrderBy(m => m.Name);
            }
        }
        [WebMethod]
        public static void SaveModel(string name)
        {
            using (var context = new ApplicationDbContext())
            {
                if (!context.Models.Any(m => m.Name == name))
                {
                    context.Models.Add(new Model { Name = name });
                    context.SaveChanges();
                }
            }
        }

        [WebMethod]
        public static IEnumerable<object> GetOwnerTypes()
        {
            using (var context = new ApplicationDbContext())
            {
                var service=new GadgetService();
                var ownertype = service.GetAllOwnerTypes();
                return ownertype.OrderBy(o => o.Name);
            }
        }
        [WebMethod]
        public static void SaveOwnerType(string name)
        {
            using (var context = new ApplicationDbContext())
            {
                if (!context.OwnerTypes.Any(o => o.Name == name))
                {
                    context.OwnerTypes.Add(new OwnerType { Name = name });
                    context.SaveChanges();
                }
            }
        }

        [WebMethod]
        public static IEnumerable<object> GetBatteryTypes()
        {
            using (var context = new ApplicationDbContext())
            {
                var service = new GadgetService();
                var battery= service.GetAllBatteryTypes();
                return battery.OrderBy(b => b.Name);
            }
        }
        [WebMethod]
        public static void SaveBatteryType(string name)
        {
            using (var context = new ApplicationDbContext())
            {
                if (!context.BatteryTypes.Any(b => b.Name == name))
                {
                    context.BatteryTypes.Add(new BatteryType { Name = name });
                    context.SaveChanges();
                }
            }
        }
    }
}