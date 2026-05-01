namespace GadgetsProjectEFWebForms.Migrations
{
    using System;
    using System.Data.Entity.Migrations;
    
    public partial class FixGadgetCreatedByRelation : DbMigration
    {
        public override void Up()
        {
            DropColumn("dbo.Gadgets", "CreatedBy");
            RenameColumn(table: "dbo.Gadgets", name: "User_Id", newName: "CreatedBy");
            RenameIndex(table: "dbo.Gadgets", name: "IX_User_Id", newName: "IX_CreatedBy");
        }
        
        public override void Down()
        {
            RenameIndex(table: "dbo.Gadgets", name: "IX_CreatedBy", newName: "IX_User_Id");
            RenameColumn(table: "dbo.Gadgets", name: "CreatedBy", newName: "User_Id");
            AddColumn("dbo.Gadgets", "CreatedBy", c => c.Int());
        }
    }
}
