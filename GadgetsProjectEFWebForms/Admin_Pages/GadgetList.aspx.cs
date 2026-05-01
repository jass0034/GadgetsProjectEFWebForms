using GadgetsProjectEFWebForms.Data;
using GadgetsProjectEFWebForms.Models;
using GadgetsProjectEFWebForms.Services;
using GadgetsProjectEFWebForms.Services.IServices;

using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity;
using System.IO;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GadgetsProjectEFWebForms.Admin_Pages
{
    public partial class GadgetList : System.Web.UI.Page
    {
        private readonly AccessoryService _accessoryService = new AccessoryService();
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static IEnumerable<object> GetCompanies()
        {
            using (var context = new ApplicationDbContext())
            {
                var service = new GadgetService();
                return service.GetAllCompanies();
            }
        }

        [WebMethod]
        public static IEnumerable<Object> GetModels()
        {
            using (var context = new ApplicationDbContext())
            {
                var service = new GadgetService();
                return service.GetAllModels();
            }
        }
        [WebMethod]
        public static IEnumerable<object> GetBatteryTypes()
        {
            using (var context = new ApplicationDbContext())
            {
                var service = new GadgetService();
                return service.GetAllBatteryTypes();
            }
        }
        [WebMethod]
        public static IEnumerable<object> GetAllAccessories()
        {
            using (var context = new ApplicationDbContext())
            {
                IAccessoryService accessoryService = new AccessoryService();
                return accessoryService.GetAllAccessories();
            }
        }

        [WebMethod]
        public static IEnumerable<object> GetGadgets(
          string searchText, int? companyId, int? modelId, int? batteryTypeId,
          decimal? price, decimal? resalePrice, bool? underWarranty, bool? anyInsurance, bool? isSold)
        {
            using (var context = new ApplicationDbContext())
            {
                var service = new GadgetService();
                var allGadgets = service.GetAllGadgets();
                var filtere = allGadgets.AsQueryable();
                if (!string.IsNullOrWhiteSpace(searchText))
                {
                    var lowerSearchText = searchText.Trim().ToLower();
                    filtere = filtere.Where(g =>
                        g.Name !=null && g.Name.Trim().ToLower().Contains(lowerSearchText) ||
                        g.ImeiNumber !=null&&g.ImeiNumber.Trim().ToLower().Contains(lowerSearchText) ||
                        g.ImeiNumber2 != null && g.ImeiNumber2.Trim().ToLower().Contains(lowerSearchText) ||
                       (g.OwnerType != null && g.OwnerType.Name.Trim().ToLower().Contains(lowerSearchText))
                    );
                }
                if (companyId.HasValue && companyId > 0)
                    filtere = filtere.Where(g => g.CompanyId == companyId);

                if (modelId.HasValue && modelId > 0)
                    filtere = filtere.Where(g => g.ModelId == modelId);

                if (batteryTypeId.HasValue && batteryTypeId > 0)
                    filtere = filtere.Where(g => g.BatteryTypeId == batteryTypeId);

                if (price.HasValue)
                    filtere = filtere.Where(g => g.Price <= price);

                if (resalePrice.HasValue)
                    filtere = filtere.Where(g => g.ResalePrice <= resalePrice);

                if (underWarranty.HasValue)
                    filtere = filtere.Where(g => g.UnderWarranty == underWarranty);

                if (anyInsurance.HasValue)
                    filtere = filtere.Where(g => g.AnyInsurance == anyInsurance);

                if (isSold.HasValue)
                {
                    if (isSold == false)
                    {
                        filtere = filtere.Where(g => g.IsSold == false || g.IsSold == null);
                    }
                    else if (isSold == true)
                    {   
                        filtere = filtere.Where(g => g.IsSold == true); 
                    }
                }


                return filtere
                           .OrderByDescending(g => g.Id)
                           .ToList()
                           .Select(g => new
                           {
                               GadgetId = g.Id,
                               Name = g.Name,
                               Model = g.Model?.Name,
                               Company = g.Company?.Name,
                               ModelNumber = g.ModelNumber,
                               Price = g.Price,
                               ReSalePrice = g.ResalePrice,
                               OwnerType = g.OwnerType?.Name,
                               ImageLinks = g.Images
                                   .Where(img => img.ShowInUI == true)
                                   .Select(img => img.ImageUrl)
                                   .ToList(),
                               UnderWarranty = g.UnderWarranty,
                               AnyInsurance = g.AnyInsurance,
                               IsSold = g.IsSold,
                               ImeiNumber = g.ImeiNumber,
                               ImeiNumber2 = g.ImeiNumber2,
                               AccessoryList = string.Join(", ", g.GadgetAccessoriesMappings.Select(m => m.Accessory.Name)),
                               DualSim = g.DualSim,
                               WarrantyNotes = g.WarrantyNotes,
                               InsuranceNotes = g.InsuranceNotes,
                               DamageNotes = g.DamageNotes,
                               Description = g.Description,
                               BatteryType = g.BatteryType?.Name,
                               BatteryPower = g.BatteryPower,
                               LikeCount = g.GadgetReactionMappings?.Count(r => r.ReactionId == 1) ?? 0,
                               UnlikeCount = g.GadgetReactionMappings?.Count(r => r.ReactionId == 3) ?? 0,
                               FavoriteCount = g.GadgetReactionMappings?.Count(r => r.ReactionId == 2) ?? 0,
                               CreatedOn = g.CreatedOn
                           }).ToList<object>();
            }
        }

        [WebMethod]
        public static object DeleteGadget(int gadgetId)
        {
            using (var context = new ApplicationDbContext())
            {
                var gadget = context.Gadgets.Include("Images").FirstOrDefault(g => g.Id == gadgetId);
                foreach (var img in gadget.Images.ToList())
                {
                    string imagePath = HttpContext.Current.Server.MapPath("~/" + img.ImageUrl);
                    if (File.Exists(imagePath))
                    {
                        File.Delete(imagePath);
                    }
                    context.Images.Remove(img);
                }
                var mappings = context.GadgetAccessoriesMappings.Where(m => m.GadgetId == gadgetId).ToList();
                context.GadgetAccessoriesMappings.RemoveRange(mappings);
                context.Gadgets.Remove(gadget);
                context.SaveChanges();

                return new { Success = true };
            }
        }

    }
}