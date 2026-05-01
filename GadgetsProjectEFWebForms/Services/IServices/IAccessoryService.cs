using GadgetsProjectEFWebForms.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace GadgetsProjectEFWebForms.Services.IServices
{
    public interface IAccessoryService
    {
        IEnumerable<Accessory> GetAllAccessories();
        Accessory AddAccessory(Accessory accessory);
        Accessory UpdateAccessory(int id, string name);
        Accessory DeleteAccessory(int id);
    }
}
