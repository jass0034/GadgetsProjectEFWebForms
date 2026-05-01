using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Drawing;
using System.Linq;
using System.Web;

namespace GadgetsProjectEFWebForms.Models
{
    public class User
    {
        public int Id { get; set; }
        [Required (ErrorMessage = "Name is required")]
        [StringLength(50, ErrorMessage = "Name cannot be longer than 50 characters")]
        [Display(Name = "User Name")]
        public string Name { get; set; }
        [Required(ErrorMessage = "Password is required")]
        [StringLength(100, MinimumLength = 6, ErrorMessage = "Password must be at least 6 characters long")]
        [Display(Name = "Password")]
        public string PasswordHash { get; set; }
        [Required(ErrorMessage = "Email is required")]
        [EmailAddress(ErrorMessage = "Invalid Email")]
        public string Email { get; set; }
        [StringLength(20, ErrorMessage = "Phone number is too long")]
        [Required]
        public string Phone { get; set; }
        [Required(ErrorMessage = "Address is required")]
        public string Address { get; set; }
        public bool IsAdmin { get; set; }

        public int? CreatedBy { get; set; }
        public DateTime? CreatedOn { get; set; } = DateTime.Now;
        public int? ModifiedBy { get; set; }
        public DateTime? ModifiedOn { get; set; }

        public  ICollection<Accessory> Accessories { get; set; }= new HashSet<Accessory>();
        public  ICollection<Gadget> Gadgets { get; set; }= new HashSet<Gadget>();
        public  ICollection<Image> Images { get; set; }= new HashSet<Image>();
    }
}