using GadgetsProjectEFWebForms.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace GadgetsProjectEFWebForms.Services.IServices
{
    public interface IAuthService
    {
        bool Register(User user);
        User Login(string email, string password);
    }
}
