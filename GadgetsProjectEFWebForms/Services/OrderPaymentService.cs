using GadgetsProjectEFWebForms.Data;
using GadgetsProjectEFWebForms.Models;
using GadgetsProjectEFWebForms.Services.IServices;
using Stripe;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Reflection.Emit;
using System.Runtime.InteropServices;
using System.Web;

namespace GadgetsProjectEFWebForms.Services
{
    public class OrderPaymentService
    {
        private readonly ApplicationDbContext _context;
        private readonly IStripeService _stripeService;
        public OrderPaymentService(IStripeService stripeService)
        {
            _context = new ApplicationDbContext();
            _stripeService = stripeService;
        }
        public void SaveOrderDetailsAndProcessPayment(int gadgetId, string name, string phone, string email, string address, string postalCode, string price, Charge charge)
        {
            var orderDetail = new OrderDetail
            {
                Name = name,
                Phone = phone,
                Email = email,
                Address = address,
                PostalCode = postalCode,
                AmountPaid = decimal.Parse(price.Replace("₹", "").Trim()),
                PaymentStatus = charge.Status == "succeeded" ? "Completed" : "Failed",
                StripePaymentId = charge.Id,
                GadgetId = gadgetId,
                Description = $"Payment for Gadget {gadgetId}",
                CreatedOn = DateTime.Now
            };
            _context.OrderDetails.Add(orderDetail);
            if (charge.Status == "succeeded")
            {
                var gadget = _context.Gadgets.FirstOrDefault(g => g.Id == gadgetId);
                if (gadget != null)
                {
                    gadget.IsSold = true;
                    gadget.ModifiedOn = DateTime.Now; 
                }
            }
            _context.SaveChanges();
        }
    }
}