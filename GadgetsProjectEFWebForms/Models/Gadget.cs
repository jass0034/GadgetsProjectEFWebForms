using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace GadgetsProjectEFWebForms.Models
{
    public class Gadget
    {
        public int Id { get; set; }

        [Required(ErrorMessage = "Name is required.")]
        [Display(Name = "Gadget Name")]
        [StringLength(50)]
        public string Name { get; set; }

        [Display(Name = "Company")]
        [Required(ErrorMessage = "Company is required.")]
        public int CompanyId { get; set; }

        [Display(Name = "Model")]
        [Required(ErrorMessage = "Model is required.")]
        public int ModelId { get; set; }

        [Required(ErrorMessage = "Model Number is required.")]
        [Display(Name = "Model Number")]
        [StringLength(50)]
        public string ModelNumber { get; set; }

        [Display(Name = "Owner Type")]
        [Required(ErrorMessage = "OwnerType is required.")]
        public int OwnerTypeId { get; set; }

        [Required(ErrorMessage = "Price is required.")]
        public decimal Price { get; set; }

        [Display(Name = "Re-sale Price")]
        [Required(ErrorMessage = "Re-sale Price is required.")]
        public decimal ResalePrice { get; set; }

        [Required(ErrorMessage = "ImeiNumber is required.")]
        [Display(Name = "IMEI Number")]
        [StringLength(50)]
        public string ImeiNumber { get; set; }

        [Required(ErrorMessage = "ImeiNumber2 is required.")]
        [Display(Name = "IMEI Number 2")]
        [StringLength(50)]
        public string ImeiNumber2 { get; set; }

        [Display(Name = "Warranty")]
        public bool? UnderWarranty { get; set; }

        [Display(Name = "Warranty Notes")]
        public string WarrantyNotes { get; set; }

        [Display(Name = "Insurance")]
        public bool? AnyInsurance { get; set; }

        [Display(Name = "Insurance Notes")]
        public string InsuranceNotes { get; set; }

        [Display(Name = "Damage")]
        public bool? AnyDamage { get; set; }

        [Display(Name = "Damage Notes")]
        public string DamageNotes { get; set; }

        [Display(Name = "Battery Type")]
        [Required(ErrorMessage = "Battery Type is required.")]
        public int BatteryTypeId { get; set; }

        [Display(Name = "Battery Power")]
        [Required(ErrorMessage = "Battery Power is required.")]
        public string BatteryPower { get; set; }

        [Display(Name = "Dual Sim")]
        public bool? DualSim { get; set; }

        public bool? IsSold { get; set; }

        public string Description { get; set; }

        public int? CreatedBy { get; set; }

        public DateTime? CreatedOn { get; set; } = DateTime.Now;

        public int? ModifiedBy { get; set; }

        public DateTime? ModifiedOn { get; set; }

        [ForeignKey("CreatedBy")]     
        public User CreatedUser { get; set; }

        public Model Model { get; set; }

        public Company Company { get; set; }

        public BatteryType BatteryType { get; set; }

        public OwnerType OwnerType { get; set; }

        public ICollection<Image> Images { get; set; } = new HashSet<Image>();

        public ICollection<GadgetInterest> GadgetInterests { get; set; } = new HashSet<GadgetInterest>();

        public ICollection<GadgetReactionMapping> GadgetReactionMappings { get; set; } = new HashSet<GadgetReactionMapping>();

        public ICollection<GadgetAccessoriesMapping> GadgetAccessoriesMappings { get; set; } = new HashSet<GadgetAccessoriesMapping>();
    }
}
