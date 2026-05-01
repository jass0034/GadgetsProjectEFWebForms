using GadgetsProjectEFWebForms.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GadgetsProjectEFWebForms.Home_Pages
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static string LoginUser(string email, string password)
        {
            using (var contxt = new ApplicationDbContext())
            {
                var user = contxt.Users.FirstOrDefault(u => (u.Email == email || u.Name == email || u.Phone == email) && u.PasswordHash == password);
                if (user != null)
                {
                    HttpContext.Current.Session["UserId"] = user.Id;
                    HttpContext.Current.Session["UserName"] = user.Name;
                    HttpContext.Current.Session["IsAdmin"] = user.IsAdmin;


                    if (user.IsAdmin)
                        return "Admin";
                    else
                        return "User";

                }
                else
                {
                    return "Invalid email or password.";
                }
            }
        }
    }
}