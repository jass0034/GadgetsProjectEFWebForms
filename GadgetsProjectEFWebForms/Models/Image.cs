using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Web;

namespace GadgetsProjectEFWebForms.Models
{
    public class Image
    {
        public int Id { get; set; }
        [Required]
        [ForeignKey("Gadget")]
        public int GadgetId { get; set; }
        public string ImageUrl { get; set; }
        public bool ShowInUI { get; set; } = true;  
        public int? CreatedBy { get; set; }
        public DateTime? CreatedOn { get; set; } = DateTime.Now;
        public int? ModifiedBy { get; set; }
        public DateTime? ModifiedOn { get; set; }
        [ForeignKey("CreatedBy")]
        public User CreatedUser { get; set; }
        public   Gadget Gadget { get; set; }
    }
}