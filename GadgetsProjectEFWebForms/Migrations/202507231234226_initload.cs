namespace GadgetsProjectEFWebForms.Migrations
{
    using System;
    using System.Data.Entity.Migrations;
    
    public partial class initload : DbMigration
    {
        public override void Up()
        {
            CreateTable(
                "dbo.Accessories",
                c => new
                    {
                        Id = c.Int(nullable: false, identity: true),
                        Name = c.String(maxLength: 50),
                        CreatedBy = c.Int(),
                        CreatedOn = c.DateTime(),
                        ModifiedBy = c.Int(),
                        ModifiedOn = c.DateTime(),
                        User_Id = c.Int(),
                    })
                .PrimaryKey(t => t.Id)
                .ForeignKey("dbo.Users", t => t.User_Id)
                .Index(t => t.User_Id);
            
            CreateTable(
                "dbo.GadgetAccessoriesMappings",
                c => new
                    {
                        Id = c.Int(nullable: false, identity: true),
                        GadgetId = c.Int(nullable: false),
                        AccessoryId = c.Int(nullable: false),
                    })
                .PrimaryKey(t => t.Id)
                .ForeignKey("dbo.Accessories", t => t.AccessoryId, cascadeDelete: true)
                .ForeignKey("dbo.Gadgets", t => t.GadgetId, cascadeDelete: true)
                .Index(t => t.GadgetId)
                .Index(t => t.AccessoryId);
            
            CreateTable(
                "dbo.Gadgets",
                c => new
                    {
                        Id = c.Int(nullable: false, identity: true),
                        Name = c.String(nullable: false, maxLength: 50),
                        CompanyId = c.Int(nullable: false),
                        ModelId = c.Int(nullable: false),
                        ModelNumber = c.String(nullable: false, maxLength: 50),
                        Price = c.Decimal(nullable: false, precision: 18, scale: 2),
                        ResalePrice = c.Decimal(nullable: false, precision: 18, scale: 2),
                        ImeiNumber = c.String(nullable: false, maxLength: 50),
                        ImeiNumber2 = c.String(nullable: false, maxLength: 50),
                        UnderWarranty = c.Boolean(),
                        WarrantyNotes = c.String(),
                        AnyInsurance = c.Boolean(),
                        InsuranceNotes = c.String(),
                        AnyDamage = c.Boolean(),
                        DamageNotes = c.String(),
                        BatteryTypeId = c.Int(nullable: false),
                        BatteryPower = c.String(nullable: false),
                        DualSim = c.Boolean(),
                        IsSolid = c.Boolean(),
                        Description = c.String(),
                        CreatedBy = c.Int(),
                        CreatedOn = c.DateTime(),
                        ModifiedBy = c.Int(),
                        ModifiedOn = c.DateTime(),
                        User_Id = c.Int(),
                        OwnerType_Id = c.Int(),
                    })
                .PrimaryKey(t => t.Id)
                .ForeignKey("dbo.BatteryTypes", t => t.BatteryTypeId, cascadeDelete: true)
                .ForeignKey("dbo.Companies", t => t.CompanyId, cascadeDelete: true)
                .ForeignKey("dbo.Users", t => t.User_Id)
                .ForeignKey("dbo.Models", t => t.ModelId, cascadeDelete: true)
                .ForeignKey("dbo.OwnerTypes", t => t.OwnerType_Id)
                .Index(t => t.CompanyId)
                .Index(t => t.ModelId)
                .Index(t => t.BatteryTypeId)
                .Index(t => t.User_Id)
                .Index(t => t.OwnerType_Id);
            
            CreateTable(
                "dbo.BatteryTypes",
                c => new
                    {
                        Id = c.Int(nullable: false, identity: true),
                        Name = c.String(nullable: false, maxLength: 50),
                    })
                .PrimaryKey(t => t.Id);
            
            CreateTable(
                "dbo.Companies",
                c => new
                    {
                        Id = c.Int(nullable: false, identity: true),
                        Name = c.String(nullable: false, maxLength: 50),
                    })
                .PrimaryKey(t => t.Id);
            
            CreateTable(
                "dbo.GadgetInterests",
                c => new
                    {
                        Id = c.Int(nullable: false, identity: true),
                        GadgetId = c.Int(nullable: false),
                        Name = c.String(nullable: false, maxLength: 50),
                        Phone = c.String(nullable: false, maxLength: 20),
                        Email = c.String(maxLength: 150),
                        Notes = c.String(),
                        CreatedOn = c.DateTime(),
                    })
                .PrimaryKey(t => t.Id)
                .ForeignKey("dbo.Gadgets", t => t.GadgetId, cascadeDelete: true)
                .Index(t => t.GadgetId);
            
            CreateTable(
                "dbo.GadgetReactionMappings",
                c => new
                    {
                        Id = c.Int(nullable: false, identity: true),
                        GadgetId = c.Int(nullable: false),
                        ReactionId = c.Int(nullable: false),
                        Name = c.String(nullable: false, maxLength: 50),
                        Phone = c.String(nullable: false, maxLength: 20),
                        Email = c.String(maxLength: 150),
                        CreatedBy = c.Int(),
                        CreatedOn = c.DateTime(),
                        ModifiedBy = c.Int(),
                        ModifiedOn = c.DateTime(),
                    })
                .PrimaryKey(t => t.Id)
                .ForeignKey("dbo.Gadgets", t => t.GadgetId, cascadeDelete: true)
                .ForeignKey("dbo.Reactions", t => t.ReactionId, cascadeDelete: true)
                .Index(t => t.GadgetId)
                .Index(t => t.ReactionId);
            
            CreateTable(
                "dbo.Reactions",
                c => new
                    {
                        Id = c.Int(nullable: false, identity: true),
                        Name = c.String(nullable: false, maxLength: 50),
                        Emoji = c.String(nullable: false, maxLength: 10),
                    })
                .PrimaryKey(t => t.Id);
            
            CreateTable(
                "dbo.Images",
                c => new
                    {
                        Id = c.Int(nullable: false, identity: true),
                        ImageUrl = c.String(nullable: false),
                        ShowInUI = c.Boolean(),
                        CreatedBy = c.Int(),
                        CreatedOn = c.DateTime(),
                        ModifiedBy = c.Int(),
                        ModifiedOn = c.DateTime(),
                        Gadget_Id = c.Int(),
                        User_Id = c.Int(),
                    })
                .PrimaryKey(t => t.Id)
                .ForeignKey("dbo.Gadgets", t => t.Gadget_Id)
                .ForeignKey("dbo.Users", t => t.User_Id)
                .Index(t => t.Gadget_Id)
                .Index(t => t.User_Id);
            
            CreateTable(
                "dbo.Users",
                c => new
                    {
                        Id = c.Int(nullable: false, identity: true),
                        Name = c.String(nullable: false, maxLength: 50),
                        PasswordHash = c.String(nullable: false, maxLength: 100),
                        Email = c.String(nullable: false),
                        Phone = c.String(nullable: false, maxLength: 20),
                        Address = c.String(nullable: false),
                        IsAdmin = c.Boolean(),
                        CreatedBy = c.Int(),
                        CreatedOn = c.DateTime(),
                        ModifiedBy = c.Int(),
                        ModifiedOn = c.DateTime(),
                    })
                .PrimaryKey(t => t.Id);
            
            CreateTable(
                "dbo.Models",
                c => new
                    {
                        Id = c.Int(nullable: false, identity: true),
                        Name = c.String(nullable: false, maxLength: 50),
                    })
                .PrimaryKey(t => t.Id);
            
            CreateTable(
                "dbo.OwnerTypes",
                c => new
                    {
                        Id = c.Int(nullable: false, identity: true),
                        Name = c.String(nullable: false, maxLength: 50),
                    })
                .PrimaryKey(t => t.Id);
            
        }
        
        public override void Down()
        {
            DropForeignKey("dbo.Gadgets", "OwnerType_Id", "dbo.OwnerTypes");
            DropForeignKey("dbo.Gadgets", "ModelId", "dbo.Models");
            DropForeignKey("dbo.Images", "User_Id", "dbo.Users");
            DropForeignKey("dbo.Gadgets", "User_Id", "dbo.Users");
            DropForeignKey("dbo.Accessories", "User_Id", "dbo.Users");
            DropForeignKey("dbo.Images", "Gadget_Id", "dbo.Gadgets");
            DropForeignKey("dbo.GadgetReactionMappings", "ReactionId", "dbo.Reactions");
            DropForeignKey("dbo.GadgetReactionMappings", "GadgetId", "dbo.Gadgets");
            DropForeignKey("dbo.GadgetInterests", "GadgetId", "dbo.Gadgets");
            DropForeignKey("dbo.GadgetAccessoriesMappings", "GadgetId", "dbo.Gadgets");
            DropForeignKey("dbo.Gadgets", "CompanyId", "dbo.Companies");
            DropForeignKey("dbo.Gadgets", "BatteryTypeId", "dbo.BatteryTypes");
            DropForeignKey("dbo.GadgetAccessoriesMappings", "AccessoryId", "dbo.Accessories");
            DropIndex("dbo.Images", new[] { "User_Id" });
            DropIndex("dbo.Images", new[] { "Gadget_Id" });
            DropIndex("dbo.GadgetReactionMappings", new[] { "ReactionId" });
            DropIndex("dbo.GadgetReactionMappings", new[] { "GadgetId" });
            DropIndex("dbo.GadgetInterests", new[] { "GadgetId" });
            DropIndex("dbo.Gadgets", new[] { "OwnerType_Id" });
            DropIndex("dbo.Gadgets", new[] { "User_Id" });
            DropIndex("dbo.Gadgets", new[] { "BatteryTypeId" });
            DropIndex("dbo.Gadgets", new[] { "ModelId" });
            DropIndex("dbo.Gadgets", new[] { "CompanyId" });
            DropIndex("dbo.GadgetAccessoriesMappings", new[] { "AccessoryId" });
            DropIndex("dbo.GadgetAccessoriesMappings", new[] { "GadgetId" });
            DropIndex("dbo.Accessories", new[] { "User_Id" });
            DropTable("dbo.OwnerTypes");
            DropTable("dbo.Models");
            DropTable("dbo.Users");
            DropTable("dbo.Images");
            DropTable("dbo.Reactions");
            DropTable("dbo.GadgetReactionMappings");
            DropTable("dbo.GadgetInterests");
            DropTable("dbo.Companies");
            DropTable("dbo.BatteryTypes");
            DropTable("dbo.Gadgets");
            DropTable("dbo.GadgetAccessoriesMappings");
            DropTable("dbo.Accessories");
        }
    }
}
