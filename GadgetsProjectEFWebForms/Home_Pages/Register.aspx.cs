using GadgetsProjectEFWebForms.Data;
using GadgetsProjectEFWebForms.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GadgetsProjectEFWebForms.Home_Pages
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static string RegisterUser(string name, string email, string phone, string address, string password)
        {
            using (var contxt = new ApplicationDbContext())
            {
                if (!string.IsNullOrWhiteSpace(email) && !Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
                {
                    return "Invalid email address. Please enter a valid email.";
                }
                var user = new User
                {
                    Name = name,
                    Email = email,
                    Phone = phone,
                    Address = address,
                    PasswordHash = password,
                    IsAdmin = false,
                    CreatedOn = DateTime.Now
                };
                contxt.Users.Add(user);
                contxt.SaveChanges();
                return "User registered successfully.";
            }
        }
    }
}