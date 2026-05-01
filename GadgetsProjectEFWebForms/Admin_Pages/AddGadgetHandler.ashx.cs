using GadgetsProjectEFWebForms.Data;
using GadgetsProjectEFWebForms.Models;

using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.SessionState;

namespace GadgetsProjectEFWebForms.Admin_Pages
{
    public class AddGadgetHandler : IHttpHandler, IRequiresSessionState
    {
        public void ProcessRequest(HttpContext context)
        {
            context.Response.ContentType = "application/json";

            var form = context.Request.Form;
            var files = context.Request.Files;
            var db = new ApplicationDbContext();

            int gadgetId = 0;
            int.TryParse(form["gadgetId"], out gadgetId);
            bool isEdit = gadgetId > 0;

            Gadget gadget;

            if (isEdit)
            {
                gadget = db.Gadgets.Include("Images").FirstOrDefault(g => g.Id == gadgetId);
                gadget.ModifiedOn = DateTime.Now;

                if (HttpContext.Current.Session["UserId"] != null)
                {
                    gadget.ModifiedBy = Convert.ToInt32(HttpContext.Current.Session["UserId"]);
                }
            }
            else
            {
                gadget = new Gadget();
                db.Gadgets.Add(gadget);
                gadget.CreatedOn = DateTime.Now;
                if (HttpContext.Current.Session["UserId"] != null)
                {
                    gadget.CreatedBy = Convert.ToInt32(HttpContext.Current.Session["UserId"]);
                }
            }
            gadget.Name = form["txtName"];
            gadget.ModelNumber = form["txtModelNo"];
            int companyId = 0;
            int.TryParse(form["ddlCompany"], out companyId);
            gadget.CompanyId = companyId;
            int modelId = 0;
            int.TryParse(form["ddlModel"], out modelId);
            gadget.ModelId = modelId;
            int ownerTypeId = 0;
            int.TryParse(form["ddlOwnerType"], out ownerTypeId);
            gadget.OwnerTypeId = ownerTypeId;
            gadget.Price = decimal.TryParse(form["txtPrice"], out decimal price) ? price : 0;
            gadget.ResalePrice = decimal.TryParse(form["txtResalePrice"], out decimal resalePrice) ? resalePrice : 0;
            gadget.ImeiNumber = form["txtIMEI1"];
            gadget.ImeiNumber2 = form["txtIMEI2"];
            gadget.UnderWarranty = form["chkWarranty"] == "on";
            gadget.WarrantyNotes = form["txtWarrantyNotes"];
            gadget.AnyInsurance = form["chkInsurance"] == "on";
            gadget.InsuranceNotes = form["txtInsuranceNotes"];
            gadget.AnyDamage = form["ChkDamage"] == "on";
            gadget.DamageNotes = form["txtDamageNotes"];
            int batteryTypeId = 0;
            int.TryParse(form["ddlBatteryType"], out batteryTypeId);
            gadget.BatteryTypeId = batteryTypeId;
            gadget.BatteryPower = form["txtBatteryPower"];
            gadget.DualSim = form["chkDualSim"] == "on";
            gadget.Description = form["txtDescription"];

                db.SaveChanges();

            if (isEdit)
            {
                var oldAccessories = db.GadgetAccessoriesMappings.Where(m => m.GadgetId == gadget.Id).ToList();
                db.GadgetAccessoriesMappings.RemoveRange(oldAccessories);
            }

            string[] accessories = form["accessories"]?.Split(',') ?? new string[0];
            foreach (string acc in accessories)
            {
                if (int.TryParse(acc.Trim(), out int accId))
                {
                    db.GadgetAccessoriesMappings.Add(new GadgetAccessoriesMapping
                    {
                        AccessoryId = accId,
                        GadgetId = gadget.Id
                    });
                }
            }

            string uploadPath = context.Server.MapPath("~/UploadedImages/");
            if (!Directory.Exists(uploadPath))
                Directory.CreateDirectory(uploadPath);

            var checkedImages = context.Request["checkedImages"]?.Split(',').ToList() ?? new List<string>();
            if (isEdit)
            {
                var allImages = db.Images.Where(img => img.GadgetId == gadget.Id).ToList();

                foreach (var img in allImages)
                {
                    string imgFileName = Path.GetFileName(img.ImageUrl).ToLower().Trim();

                    bool isSelected = checkedImages.Any(c =>
                        Path.GetFileName(c).ToLower().Trim() == imgFileName
                    );

                    if (img.ShowInUI != isSelected)
                    {
                        img.ShowInUI = isSelected;
                        img.ModifiedOn = DateTime.Now;

                        if (HttpContext.Current.Session["UserId"] != null)
                        {
                            img.ModifiedBy = Convert.ToInt32(HttpContext.Current.Session["UserId"]);
                        }
                    }
                }

                db.SaveChanges();

                if (files.Count > 0)
                {
                    var imagesToDelete = allImages
                        .Where(img => !checkedImages.Contains(img.ImageUrl))
                        .ToList();

                    foreach (var img in imagesToDelete)
                    {
                        string imagePath = context.Server.MapPath("~/" + img.ImageUrl);
                        if (File.Exists(imagePath))
                        {
                            File.Delete(imagePath);
                        }
                    }

                    db.Images.RemoveRange(imagesToDelete);
                }

                db.SaveChanges();
            }

            string defaultImageName = context.Request.Form["defaultImageName"];
            var fileList = new List<HttpPostedFile>();

            for (int i = 0; i < files.Count; i++)
            {
                fileList.Add(files[i]);
            }

            if (!string.IsNullOrEmpty(defaultImageName))
            {
                var defaultFile = fileList.FirstOrDefault(f => f.FileName == defaultImageName);
                if (defaultFile != null)
                {
                    fileList.Remove(defaultFile);
                    fileList.Insert(0, defaultFile);
                }
            }

            foreach (var file in fileList)
            {
                if (file != null && file.ContentLength > 0)
                {
                    string extension = Path.GetExtension(file.FileName).ToLower();
                    if (extension != ".jpg" && extension != ".jpeg" && extension != ".png")
                    {
                        var errorResult = new
                        {
                            Success = false,
                            Message = "Only JPG and PNG image formats are allowed."
                        };
                        context.Response.Write(new JavaScriptSerializer().Serialize(errorResult));
                        return;
                    }

                    if (file.ContentLength > (2 * 1024 * 1024)) 
                    {
                        var errorResult = new
                        {
                            Success = false,
                            Message = "Image size must not exceed 2 MB."
                        };
                        context.Response.Write(new JavaScriptSerializer().Serialize(errorResult));
                        return;
                    }

                    string newFileName = Guid.NewGuid().ToString() + extension;
                    string savePath = Path.Combine(uploadPath, newFileName);
                    file.SaveAs(savePath);

                    var image = new Image
                    {
                        GadgetId = gadget.Id,
                        ImageUrl = "UploadedImages/" + newFileName,
                        ShowInUI = true,
                        CreatedOn = DateTime.Now
                    };

                    if (HttpContext.Current.Session["UserId"] != null)
                    {
                        image.CreatedBy = Convert.ToInt32(HttpContext.Current.Session["UserId"]);
                    }

                    db.Images.Add(image);
                }
            }

            db.SaveChanges(); 

            var result = new
            {
                Success = true,
                Message = isEdit ? "Gadget updated successfully" : "Gadget added successfully",
                Data = new { Id = gadget.Id }
            };

            string json = new JavaScriptSerializer().Serialize(result);
            context.Response.Write(json);

        }

        public bool IsReusable => false;
    }
}
