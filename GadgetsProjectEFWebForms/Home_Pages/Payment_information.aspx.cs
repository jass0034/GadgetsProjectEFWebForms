using GadgetsProjectEFWebForms.Data;
using GadgetsProjectEFWebForms.Services;
using Newtonsoft.Json;
using Stripe;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GadgetsProjectEFWebForms.Home_Pages
{
    public partial class Payment_information : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int gadgetId = Convert.ToInt32(Request.QueryString["id"]);
                LoadGadgetDetails(gadgetId);
            }
        }
        private void LoadGadgetDetails(int gadgetId)
        {
            var service = new GadgetService();
            var gadget = service.GetGadgetById(gadgetId);
            if (gadget != null)
            {
                lblGadgetName.Text = gadget.Name;
                lblPrice.Text = "₹" + gadget.ResalePrice.ToString("F2");
                imgGadget.ImageUrl = gadget.Images
                        .Where(i => i.ShowInUI)
                        .Select(i => "/" + i.ImageUrl)
                        .FirstOrDefault() ?? "/Images/default-image.jpg";
            }
            else
            {
                Response.Redirect("Default.aspx");
            }
        }

        [WebMethod]
        public static string ProcessPayment(string stripeToken, string amount, string description,
            string name, string phone, string email, string address, string postalCode, int gadgetId)
        {
            try
            {
                decimal amountDecimal = Convert.ToDecimal(amount);
                var stripeService = new StripeService();
                Charge charge = stripeService.ProcessPayment(stripeToken, amountDecimal, description);
                var orderService = new OrderPaymentService(stripeService);
                orderService.SaveOrderDetailsAndProcessPayment(
                    gadgetId, name, phone, email, address, postalCode, amount, charge
                );
                if(charge.Status == "succeeded")
                {
                    return JsonConvert.SerializeObject(new { success = true, message = "Payment successful" });
                }
                else
                {
                    return JsonConvert.SerializeObject(new { success = false, message = "Payment failed" });
                }
            }
            catch (Exception ex)
            {
                return JsonConvert.SerializeObject(new { success = false, message = "An error occurred: " + ex.Message });
            }
        }
    }
}