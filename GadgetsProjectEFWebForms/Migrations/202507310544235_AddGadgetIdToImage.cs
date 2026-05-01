namespace GadgetsProjectEFWebForms.Migrations
{
    using System;
    using System.Data.Entity.Migrations;
    
    public partial class AddGadgetIdToImage : DbMigration
    {
        public override void Up()
        {
            DropForeignKey("dbo.Images", "Gadget_Id", "dbo.Gadgets");
            DropIndex("dbo.Images", new[] { "Gadget_Id" });
            RenameColumn(table: "dbo.Images", name: "Gadget_Id", newName: "GadgetId");
            AlterColumn("dbo.Images", "ImageUrl", c => c.String());
            AlterColumn("dbo.Images", "GadgetId", c => c.Int(nullable: false));
            CreateIndex("dbo.Images", "GadgetId");
            AddForeignKey("dbo.Images", "GadgetId", "dbo.Gadgets", "Id", cascadeDelete: true);
        }
        
        public override void Down()
        {
            DropForeignKey("dbo.Images", "GadgetId", "dbo.Gadgets");
            DropIndex("dbo.Images", new[] { "GadgetId" });
            AlterColumn("dbo.Images", "GadgetId", c => c.Int());
            AlterColumn("dbo.Images", "ImageUrl", c => c.String(nullable: false));
            RenameColumn(table: "dbo.Images", name: "GadgetId", newName: "Gadget_Id");
            CreateIndex("dbo.Images", "Gadget_Id");
            AddForeignKey("dbo.Images", "Gadget_Id", "dbo.Gadgets", "Id");
        }
    }
}
