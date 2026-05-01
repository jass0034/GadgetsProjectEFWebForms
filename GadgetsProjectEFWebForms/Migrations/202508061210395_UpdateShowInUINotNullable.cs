namespace GadgetsProjectEFWebForms.Migrations
{
    using System;
    using System.Data.Entity.Migrations;
    
    public partial class UpdateShowInUINotNullable : DbMigration
    {
        public override void Up()
        {
            AlterColumn("dbo.Images", "ShowInUI", c => c.Boolean(nullable: false));
        }
        
        public override void Down()
        {
            AlterColumn("dbo.Images", "ShowInUI", c => c.Boolean());
        }
    }
}
