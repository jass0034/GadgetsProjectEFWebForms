using GadgetsProjectEFWebForms.Models;
using GadgetsProjectEFWebForms.Models.Reports;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace GadgetsProjectEFWebForms.Services
{
    public interface IGadgetService
    {
        IEnumerable<Gadget> GetAllGadgets();
        Gadget GetGadgetById(int id);
        Gadget AddGadget(Gadget gadget);
        void UpdateGadget(Gadget gadget);
        void DeleteGadget(int id);
        IEnumerable<Company> GetAllCompanies();
        IEnumerable<Model> GetAllModels();
        IEnumerable<OwnerType> GetAllOwnerTypes();
        IEnumerable<BatteryType> GetAllBatteryTypes();
        GadgetReportDto GetGadgetReportData(int id);
    }
}
