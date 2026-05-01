using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Web;

namespace GadgetsProjectEFWebForms.Models
{
    public class Accessory
    {
        public int Id { get; set; }
        [StringLength(50)]
        public string Name { get; set; }
        public int? CreatedBy { get; set; }
        public DateTime? CreatedOn { get; set; } = DateTime.Now;
        public int? ModifiedBy { get; set; }
        public DateTime? ModifiedOn { get; set; }

        [ForeignKey("CreatedBy")]
        public User CreatedUser { get; set; }

        public bool IsDefault { get; set; } = false;
        public  ICollection<GadgetAccessoriesMapping> GadgetAccessoriesMappings { get; set; } = new HashSet<GadgetAccessoriesMapping>();
    }
}