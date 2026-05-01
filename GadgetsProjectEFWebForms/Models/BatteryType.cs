using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Web;

namespace GadgetsProjectEFWebForms.Models
{
    public class BatteryType
    {
        public int Id { get; set; }
        [Required]
        [StringLength(50)]
        public string Name { get; set; }

        public  ICollection<Gadget> Gadgets { get; set; } = new HashSet<Gadget>();

    }
}