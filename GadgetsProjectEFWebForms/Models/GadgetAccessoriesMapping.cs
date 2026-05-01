using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace GadgetsProjectEFWebForms.Models
{
    public class GadgetAccessoriesMapping
    {
        public int Id { get; set; }
        public int GadgetId { get; set; }
        public int AccessoryId { get; set; }
        public Gadget Gadget { get; set; }
        public Accessory Accessory { get; set; }

    }
}