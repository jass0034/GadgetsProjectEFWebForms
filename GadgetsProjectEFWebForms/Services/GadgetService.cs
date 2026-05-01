using GadgetsProjectEFWebForms.Data;
using GadgetsProjectEFWebForms.Models;
using GadgetsProjectEFWebForms.Models.Reports;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;

namespace GadgetsProjectEFWebForms.Services
{
    public class GadgetService : IGadgetService
    {
        private readonly ApplicationDbContext _context;
        public GadgetService()
        {
            _context = new ApplicationDbContext();
        }
        public Gadget AddGadget(Gadget gadget)
        {
            _context.Gadgets.Add(gadget);
            _context.SaveChanges();

            return gadget;
        }

        public string AddInterest(int gadgetId, string name, string phone, string email, string notes)
        {
            var newInterest = new GadgetInterest
            {
                GadgetId = gadgetId,
                Name = name,
                Phone = phone,
                Email = email,
                Notes = notes,
                CreatedOn = DateTime.Now
            };
            _context.GadgetInterests.Add(newInterest);
            _context.SaveChanges();
            return "Thank you for your interest!";
        }

        public string AddOrUpdateReaction(int gadgetId, string reactionType, string name, string phone, string email)
        {
            var reaction = _context.Reactions.FirstOrDefault(r => r.Name == reactionType);
            if (reaction == null)
            {
                return "Invalid reaction type.";
            }

            int? currentUserId = null;
            if (HttpContext.Current.Session["UserId"] != null)
            {
                currentUserId=Convert.ToInt32(HttpContext.Current.Session["UserId"]);
            }

            var existingReaction = _context.GadgetReactionMappings
                .FirstOrDefault(r => r.GadgetId == gadgetId && (r.Phone == phone || r.Email == email));

            if (existingReaction != null)
            {
                existingReaction.ReactionId = reaction.Id;
                existingReaction.Name = name;
                existingReaction.Phone = phone;
                existingReaction.Email = email;
                existingReaction.ModifiedOn = DateTime.Now;
                existingReaction.ModifiedBy=currentUserId;

                _context.SaveChanges();
                return "Your reaction has been updated.";
            }

            var newReaction = new GadgetReactionMapping
            {
                GadgetId = gadgetId,
                ReactionId = reaction.Id,
                Name = name,
                Phone = phone,
                Email = email,
                CreatedOn = DateTime.Now,
                CreatedBy = currentUserId,
            };

            _context.GadgetReactionMappings.Add(newReaction);
            _context.SaveChanges();
            return "Thank you for your reaction!";
        }

        public void DeleteGadget(int id)
        {
            _context.Gadgets.Remove(_context.Gadgets.Find(id));
            _context.SaveChanges();
        }

        public IEnumerable<BatteryType> GetAllBatteryTypes()
        {
            return _context.BatteryTypes;
        }

        public IEnumerable<Company> GetAllCompanies()
        {
            return _context.Companies;
        }

        public IEnumerable<Gadget> GetAllGadgets()
        {
            return _context.Gadgets
                .Include("Company")
                .Include("Model")
                .Include("BatteryType")
                .Include("OwnerType")
                .Include("GadgetAccessoriesMappings.Accessory")
                .Include("GadgetReactionMappings.Reaction")
                .Include("Images")
                .ToList();
        }

        public IEnumerable<Model> GetAllModels()
        {
            return _context.Models;
        }

        public IEnumerable<OwnerType> GetAllOwnerTypes()
        {
            return _context.OwnerTypes;
        }

        public Gadget GetGadgetById(int id)
        {
            return _context.Gadgets
           .Include("Company")
           .Include("Model")
           .Include("BatteryType")
           .Include("OwnerType")
           .Include("GadgetAccessoriesMappings.Accessory")
           .Include("GadgetReactionMappings.Reaction")
           .Include("Images")
           .FirstOrDefault(g => g.Id == id);
        }
        public GadgetReportDto GetGadgetReportData(int id)
        {
            var gadget = _context.Gadgets
                .Include("Company")
                .Include("Model")
                .Include("BatteryType")
                .Include("OwnerType")
                .Include("GadgetAccessoriesMappings.Accessory")
                .Include("GadgetReactionMappings.Reaction")
                .Include("Images")
                .FirstOrDefault(g => g.Id == id);

            if (gadget == null)
                return null;

            string uploadedRoot = HttpContext.Current.Server.MapPath("~/UploadedImages/");
            string placeholder = HttpContext.Current.Server.MapPath("~/Content/no-image.png");

            var imageBytesList = new List<byte[]>();
            string imageMime = "image/png";
            var images = gadget.Images?.Take(5).ToList();
            foreach (var img in images)
            {
                string physicalPath = placeholder;

                if (!string.IsNullOrWhiteSpace(img.ImageUrl))
                {
                    string rel = img.ImageUrl.TrimStart('~', '/', '\\');
                    string candidate = HttpContext.Current.Server.MapPath("~/" + rel);

                    if (File.Exists(candidate))
                        physicalPath = candidate;
                    else
                        physicalPath = Path.Combine(uploadedRoot, Path.GetFileName(rel));
                }

                byte[] bytes = File.Exists(physicalPath) ? File.ReadAllBytes(physicalPath) : new byte[0];
                imageBytesList.Add(bytes);

                if (bytes.Length > 0)
                {
                    string ext = Path.GetExtension(physicalPath)?.ToLower();
                    imageMime = ext == ".jpg" || ext == ".jpeg" ? "image/jpeg"
                              : ext == ".gif" ? "image/gif"
                              : "image/png";
                }
            }

            int likes = gadget.GadgetReactionMappings?.Count(r => r.Reaction?.Name == "Like") ?? 0;
            int dislikes = gadget.GadgetReactionMappings?.Count(r => r.Reaction?.Name == "Dislike") ?? 0;
            int favorites = gadget.GadgetReactionMappings?.Count(r => r.Reaction?.Name == "Favorite") ?? 0;

            string accCsv = gadget.GadgetAccessoriesMappings != null
                ? string.Join(",", gadget.GadgetAccessoriesMappings
                    .Select(a => a.Accessory?.Name)
                    .Where(n => !string.IsNullOrEmpty(n)))
                : string.Empty;

            return new GadgetReportDto
            {
                Id = gadget.Id,
                Name = gadget.Name,
                CompanyName = gadget.Company?.Name,
                ModelName = gadget.Model?.Name,
                BatteryType = gadget.BatteryType?.Name,
                OwnerType = gadget.OwnerType?.Name,
                Price = gadget.Price,
                ResalePrice = gadget.ResalePrice,
                ImeiNumber = gadget.ImeiNumber,
                ImeiNumber2 = gadget.ImeiNumber2,
                UnderWarranty = gadget.UnderWarranty,
                WarrantyNotes = gadget.WarrantyNotes,
                AnyInsurance = gadget.AnyInsurance,
                InsuranceNotes = gadget.InsuranceNotes,
                AnyDamage = gadget.AnyDamage,
                DamageNotes = gadget.DamageNotes,
                IsSold = gadget.IsSold,
                Description = gadget.Description,
                BatteryPower = gadget.BatteryPower,
                ModelNumber = gadget.ModelNumber,
                DualSim = gadget.DualSim,
                AccessoriesCsv = accCsv,
                LikesCount = likes,
                DislikesCount = dislikes,
                FavoritesCount = favorites,
                Image1 = imageBytesList.ElementAtOrDefault(0),
                Image2 = imageBytesList.ElementAtOrDefault(1),
                Image3 = imageBytesList.ElementAtOrDefault(2),
                Image4 = imageBytesList.ElementAtOrDefault(3),
                Image5 = imageBytesList.ElementAtOrDefault(4),
                ImageMime = imageMime 
            };
        }
        public void UpdateGadget(Gadget updatedGadget)
        {
            var existing = _context.Gadgets
                .Include("GadgetAccessoriesMappings")
                .Include("GadgetReactionMappings")
                .Include("Images")
                .FirstOrDefault(g => g.Id == updatedGadget.Id);

            if (existing == null)
                return;

            _context.Entry(existing).CurrentValues.SetValues(updatedGadget);
            existing.GadgetAccessoriesMappings.Clear();
            if (updatedGadget.GadgetAccessoriesMappings != null)
            {
                foreach (var acc in updatedGadget.GadgetAccessoriesMappings)
                {
                    existing.GadgetAccessoriesMappings.Add(acc);
                }
            }
            existing.Images.Clear();
            if (updatedGadget.Images != null)
            {
                foreach (var img in updatedGadget.Images)
                {
                    existing.Images.Add(img);
                }
            }
            _context.SaveChanges();
        }
    }
}