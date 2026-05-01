using GadgetsProjectEFWebForms.Data;
using GadgetsProjectEFWebForms.Models;
using GadgetsProjectEFWebForms.Services.IServices;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace GadgetsProjectEFWebForms.Services
{
    public class AuthService : IAuthService
    {
        private readonly ApplicationDbContext _context;
        public AuthService()
        {
            _context = new ApplicationDbContext();
        }
        public User Login(string email, string password)
        {
            return _context.Users.FirstOrDefault(u => u.Email == email && u.PasswordHash == password);
        }

        public bool Register(User user)
        {
            if (_context.Users.Any(u => u.Email == user.Email))
                return false;

            user.CreatedOn = DateTime.Now;
            _context.Users.Add(user);
            return _context.SaveChanges() > 0;
        }
    }
}