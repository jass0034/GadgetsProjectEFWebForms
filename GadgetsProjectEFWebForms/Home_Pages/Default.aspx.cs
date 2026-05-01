using GadgetsProjectEFWebForms.Data;
using GadgetsProjectEFWebForms.Migrations;
using GadgetsProjectEFWebForms.Models;
using GadgetsProjectEFWebForms.Services;
using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GadgetsProjectEFWebForms
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static IEnumerable<object> GetGadgets(string searchText)
        {
            using (var context = new ApplicationDbContext())
            {
                var service = new GadgetService();
                var gadgetsQuery = service.GetAllGadgets()
                    .OrderByDescending(g => g.Id)
                    .Where(g => g.IsSold != true);

                if (!string.IsNullOrWhiteSpace(searchText))
                {
                    var lowerSearchText = searchText.Trim().ToLower();
                    decimal priceSearch = 0;
                    bool isPriceSearch = decimal.TryParse(searchText, out priceSearch);
                    gadgetsQuery = gadgetsQuery.Where(g =>
                        (g.Name != null && g.Name.ToLower().Contains(lowerSearchText)) ||
                        (g.Model != null && g.Model.Name.ToLower().Contains(lowerSearchText))||
                      (isPriceSearch && g.Price == priceSearch)
                    );
                }
                var gadgets = gadgetsQuery.ToList();
                var result = gadgets.Select(g => new
                {
                    Id = g.Id,
                    Name = g.Name,
                    Model = g.Model != null ? g.Model.Name : null,
                    Price = g.Price,
                    ImageUrl = g.Images
                        .Where(i => i.ShowInUI)
                        .OrderBy(i => i.CreatedOn)
                        .Select(i => "/" + i.ImageUrl)
                        .FirstOrDefault() ?? "/Images/default-image.jpg",
                    Likes = g.GadgetReactionMappings != null ? g.GadgetReactionMappings.Count(r => r.ReactionId == 1) : 0,
                    Favorites = g.GadgetReactionMappings != null ? g.GadgetReactionMappings.Count(r => r.ReactionId == 2) : 0,
                    Unlike = g.GadgetReactionMappings != null ? g.GadgetReactionMappings.Count(r => r.ReactionId == 3) : 0
                }).ToList<object>();
                return result;
            }
        }

        [WebMethod]
        public static string AddReaction(int gadgetId, string reactionType, string name, string phone, string email)
        {
            var service = new GadgetService();
            return service.AddOrUpdateReaction(gadgetId, reactionType, name, phone, email);
        }
    }
}