using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Security.Cryptography.X509Certificates;
using System.Web;

namespace GadgetsProjectEFWebForms.Models
{
    public class Reaction
    {
        public int Id { get; set; }
        [Required]
        [StringLength(50)]

        public string Name { get; set; }
        [Required]
        [StringLength(10)]
        public string Emoji { get; set; }

        public ICollection<GadgetReactionMapping> GadgetReactionMappings { get; set; } = new HashSet<GadgetReactionMapping>();
    }
}