using Stripe;

using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace GadgetsProjectEFWebForms.Services.IServices
{
    public interface IStripeService
    {
        Charge ProcessPayment(string stripeToken, decimal amount, string description);
    }
}
