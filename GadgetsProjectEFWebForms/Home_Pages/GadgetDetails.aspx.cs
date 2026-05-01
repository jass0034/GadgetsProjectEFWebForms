using GadgetsProjectEFWebForms.Data;
using GadgetsProjectEFWebForms.Models;
using GadgetsProjectEFWebForms.Services;
using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Data.Entity.Core.Metadata.Edm;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace GadgetsProjectEFWebForms.Home_Pages
{
    public partial class GadgetDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static object GetGadgetDetails(int gadgetId)
        {
            using (var context = new ApplicationDbContext())
            {
                var service = new GadgetService();
                var gadget = service.GetGadgetById(gadgetId);
                var accessories = gadget.GadgetAccessoriesMappings
                                        .Select(m => m.Accessory.Name)
                                        .ToList();
                var images = gadget.Images.Select(i => i.ImageUrl).ToList();
                var gadgetData = new
                {
                    gadget.Id,
                    gadget.Name,
                    Model = new { Name = gadget.Model.Name },
                    Company = new { Name = gadget.Company.Name },
                    gadget.Price,
                    gadget.ResalePrice,
                    BatteryType = new { Name = gadget.BatteryType.Name },
                    gadget.BatteryPower,
                    gadget.DualSim,
                    gadget.UnderWarranty,
                    gadget.AnyDamage,
                    gadget.AnyInsurance,
                    OwnerType = new { Name = gadget.OwnerType.Name },
                    gadget.Description,
                    gadget.WarrantyNotes,
                    gadget.InsuranceNotes,
                    gadget.DamageNotes,
                    gadget.ImeiNumber,
                    gadget.ImeiNumber2,
                    gadget.ModelNumber,
                    Accessories = accessories,
                    Images = images
                };
                return new { success = true, gadget = gadgetData };
            }
        }
        [WebMethod]
        public static string GadgetInterest(int gadgetId, string name, string phone, string email, string notes)
        {
            var service = new GadgetService();
            return service.AddInterest(gadgetId, name, phone, email, notes);
        }

     
    }
}