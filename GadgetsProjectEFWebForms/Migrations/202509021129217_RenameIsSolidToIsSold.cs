namespace GadgetsProjectEFWebForms.Migrations
{
    using System;
    using System.Data.Entity.Migrations;
    
    public partial class RenameIsSolidToIsSold : DbMigration
    {
        public override void Up()
        {
            AddColumn("dbo.Gadgets", "IsSold", c => c.Boolean());
            DropColumn("dbo.Gadgets", "IsSolid");
        }
        
        public override void Down()
        {
            AddColumn("dbo.Gadgets", "IsSolid", c => c.Boolean());
            DropColumn("dbo.Gadgets", "IsSold");
        }
    }
}
