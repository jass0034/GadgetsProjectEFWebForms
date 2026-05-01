namespace GadgetsProjectEFWebForms.Migrations
{
    using System;
    using System.Data.Entity.Migrations;
    
    public partial class GadgetCreatedByRelationImages : DbMigration
    {
        public override void Up()
        {
            DropColumn("dbo.Accessories", "CreatedBy");
            DropColumn("dbo.Images", "CreatedBy");
            RenameColumn(table: "dbo.Accessories", name: "User_Id", newName: "CreatedBy");
            RenameColumn(table: "dbo.Images", name: "User_Id", newName: "CreatedBy");
            RenameIndex(table: "dbo.Accessories", name: "IX_User_Id", newName: "IX_CreatedBy");
            RenameIndex(table: "dbo.Images", name: "IX_User_Id", newName: "IX_CreatedBy");
        }
        
        public override void Down()
        {
            RenameIndex(table: "dbo.Images", name: "IX_CreatedBy", newName: "IX_User_Id");
            RenameIndex(table: "dbo.Accessories", name: "IX_CreatedBy", newName: "IX_User_Id");
            RenameColumn(table: "dbo.Images", name: "CreatedBy", newName: "User_Id");
            RenameColumn(table: "dbo.Accessories", name: "CreatedBy", newName: "User_Id");
            AddColumn("dbo.Images", "CreatedBy", c => c.Int());
            AddColumn("dbo.Accessories", "CreatedBy", c => c.Int());
        }
    }
}
