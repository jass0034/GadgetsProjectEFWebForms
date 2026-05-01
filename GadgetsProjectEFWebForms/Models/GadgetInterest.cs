using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Security.Cryptography.X509Certificates;
using System.Web;

namespace GadgetsProjectEFWebForms.Models
{
    public class GadgetInterest
    {
        public int Id { get; set; }
        public int GadgetId { get; set; }
        [Required(ErrorMessage = "Name is required.")]
        [StringLength(50)]
        public string Name { get; set; }
        [Required(ErrorMessage = "Phone is required.")]
        [StringLength(20)]
        public string Phone { get; set; }
        [StringLength(150)]
        public string Email { get; set; }
        public string Notes { get; set; }
        public DateTime? CreatedOn { get; set; } = DateTime.Now;

        public   Gadget Gadget { get; set; }

    }
}