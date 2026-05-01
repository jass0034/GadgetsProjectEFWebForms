using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace GadgetsProjectEFWebForms.Models.Reports
{
    public class GadgetReportDto
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public string CompanyName { get; set; }
        public string ModelName { get; set; }
        public string BatteryType { get; set; }
        public string OwnerType { get; set; }
        public string ModelNumber { get; set; }
        public decimal Price { get; set; }
        public decimal ResalePrice { get; set; }
        public string ImeiNumber { get; set; }
        public string ImeiNumber2 { get; set; }
        public bool? UnderWarranty { get; set; }
        public string WarrantyNotes { get; set; }
        public bool? AnyInsurance { get; set; }
        public string InsuranceNotes { get; set; }
        public bool? AnyDamage { get; set; }
        public string DamageNotes { get; set; }
        public string BatteryPower { get; set; }
        public bool? DualSim { get; set; }
        public bool? IsSold { get; set; }
        public string Description { get; set; }
        public string AccessoriesCsv { get; set; }
        public int LikesCount { get; set; }   
        public int DislikesCount { get; set; } 
        public int FavoritesCount { get; set; }
        public byte[] Image1 { get; set; }
        public byte[] Image2 { get; set; }
        public byte[] Image3 { get; set; }
        public byte[] Image4 { get; set; }
        public byte[] Image5 { get; set; }
        public string ImageMime { get; set; }
    }
   
}