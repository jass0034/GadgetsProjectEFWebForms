using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace GadgetsProjectEFWebForms.Models
{
    public class OrderDetail
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public  string Phone { get; set; }
        public string Email { get; set; }
        public string Address {  get; set; }
        public string PostalCode {  get; set; }
        public string Description { get; set; }
        public decimal AmountPaid {  get; set; }
        public string PaymentStatus { get; set; } 
        public string StripePaymentId { get; set; }
        public int GadgetId { get; set; }
        public Gadget Gadget { get; set; }
        public DateTime CreatedOn { get; set; } = DateTime.Now;
    }
}