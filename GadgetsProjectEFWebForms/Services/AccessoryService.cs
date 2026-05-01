using GadgetsProjectEFWebForms.Data;
using GadgetsProjectEFWebForms.Models;
using GadgetsProjectEFWebForms.Services.IServices;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Xml.Linq;

namespace GadgetsProjectEFWebForms.Services
{
    public class AccessoryService : IAccessoryService
    {
        private readonly ApplicationDbContext _context;
        public AccessoryService()
        {
            _context = new ApplicationDbContext();
        }

        public Accessory AddAccessory(Accessory accessory)
        {
           _context.Accessories.Add(accessory);
            _context.SaveChanges();
            return accessory;
        }

        public Accessory DeleteAccessory(int id)
        {
            var accessory = _context.Accessories.Find(id);
            if (accessory == null || accessory.IsDefault)
            {
                return null;
            }

            _context.Accessories.Remove(accessory);
            _context.SaveChanges();
            return accessory;
        }

        public IEnumerable<Accessory> GetAllAccessories()
        {
            return _context.Accessories;
        }
        public Accessory UpdateAccessory(int id, string name)
        {
            var accessory = _context.Accessories.Find(id);
            if (accessory == null || accessory.IsDefault)
                return null;

            accessory.Name = name;
            _context.SaveChanges();
            return accessory;
        }
    }
}