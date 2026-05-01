namespace GadgetsProjectEFWebForms.Migrations
{
    using System;
    using System.Data.Entity.Migrations;
    
    public partial class AddIsDefaultToAccessory : DbMigration
    {
        public override void Up()
        {
            AddColumn("dbo.Accessories", "IsDefault", c => c.Boolean(nullable: false));
        }
        
        public override void Down()
        {
            DropColumn("dbo.Accessories", "IsDefault");
        }
    }
}
