using GadgetsProjectEFWebForms.Models;

using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Linq;
using System.Web;

namespace GadgetsProjectEFWebForms.Data
{
    public class ApplicationDbContext : DbContext
    {
        public ApplicationDbContext() : base("Gadgets")
        {
        }
        public DbSet<User> Users { get; set; }
        public DbSet<Company> Companies { get; set; }
        public DbSet<Model> Models { get; set; }
        public DbSet<BatteryType> BatteryTypes { get; set; }
        public DbSet<OwnerType> OwnerTypes { get; set; }
        public DbSet<Gadget> Gadgets { get; set; }
        public DbSet<Accessory> Accessories { get; set; }
        public DbSet<Image> Images { get; set; }
        public DbSet<Reaction> Reactions { get; set; }
        public DbSet<GadgetInterest> GadgetInterests { get; set; }
        public DbSet<GadgetAccessoriesMapping> GadgetAccessoriesMappings { get; set; }
        public DbSet<GadgetReactionMapping> GadgetReactionMappings { get; set; }
        public DbSet<OrderDetail> OrderDetails { get; set; }
    }

}