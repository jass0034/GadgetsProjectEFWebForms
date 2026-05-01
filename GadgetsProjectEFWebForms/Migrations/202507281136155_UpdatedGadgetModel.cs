namespace GadgetsProjectEFWebForms.Migrations
{
    using System;
    using System.Data.Entity.Migrations;
    
    public partial class UpdatedGadgetModel : DbMigration
    {
        public override void Up()
        {
            DropForeignKey("dbo.Gadgets", "OwnerType_Id", "dbo.OwnerTypes");
            DropIndex("dbo.Gadgets", new[] { "OwnerType_Id" });
            RenameColumn(table: "dbo.Gadgets", name: "OwnerType_Id", newName: "OwnerTypeId");
            AlterColumn("dbo.Gadgets", "OwnerTypeId", c => c.Int(nullable: false));
            CreateIndex("dbo.Gadgets", "OwnerTypeId");
            AddForeignKey("dbo.Gadgets", "OwnerTypeId", "dbo.OwnerTypes", "Id", cascadeDelete: true);
        }
        
        public override void Down()
        {
            DropForeignKey("dbo.Gadgets", "OwnerTypeId", "dbo.OwnerTypes");
            DropIndex("dbo.Gadgets", new[] { "OwnerTypeId" });
            AlterColumn("dbo.Gadgets", "OwnerTypeId", c => c.Int());
            RenameColumn(table: "dbo.Gadgets", name: "OwnerTypeId", newName: "OwnerType_Id");
            CreateIndex("dbo.Gadgets", "OwnerType_Id");
            AddForeignKey("dbo.Gadgets", "OwnerType_Id", "dbo.OwnerTypes", "Id");
        }
    }
}
