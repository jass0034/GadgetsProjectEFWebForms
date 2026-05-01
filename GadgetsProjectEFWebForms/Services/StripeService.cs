using GadgetsProjectEFWebForms.Services.IServices;
using GadgetsProjectEFWebForms.stripeKey;
using Stripe;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;

namespace GadgetsProjectEFWebForms.Services
{
    public class StripeService : IStripeService
    {
        public Charge ProcessPayment(string stripeToken, decimal amount, string description)
        {
            StripeConfiguration.ApiKey = ConfigHelper.GetAppSetting("StripeSecretKey");

            var options = new ChargeCreateOptions
            {
                Amount = (long)(amount * 100), 
                Currency = "inr",
                Description = description,
                Source = stripeToken
            };

            var service = new ChargeService();
            return service.Create(options);
        }
    }
}