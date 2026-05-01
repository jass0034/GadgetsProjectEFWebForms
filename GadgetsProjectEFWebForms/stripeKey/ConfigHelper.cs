using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Hosting;
using System.Xml;

namespace GadgetsProjectEFWebForms.stripeKey
{
    public class ConfigHelper
    {
        public static string GetAppSetting(string key)
        {
            string value = ConfigurationManager.AppSettings[key];
            if (string.IsNullOrEmpty(value))
            {
                string path = HostingEnvironment.MapPath("~/web.config.local");
                if (File.Exists(path))
                {
                    
                        XmlDocument doc = new XmlDocument();
                        doc.Load(path);
                        XmlNode node = doc.SelectSingleNode($"//add[@key='{key}']");
                        if (node != null)
                        {
                            value = node.Attributes["value"].Value;
                        }
                }
            }
            return value;
        }
    }
}