namespace GadgetsProjectEFWebForms.Migrations
{
    using System;
    using System.Data.Entity.Migrations;
    
    public partial class AddOrderDetailTable : DbMigration
    {
        public override void Up()
        {
            CreateTable(
                "dbo.OrderDetails",
                c => new
                    {
                        Id = c.Int(nullable: false, identity: true),
                        Name = c.String(),
                        Phone = c.String(),
                        Email = c.String(),
                        Address = c.String(),
                        PostalCode = c.String(),
                        AmountPaid = c.Decimal(nullable: false, precision: 18, scale: 2),
                        PaymentStatus = c.String(),
                        StripePaymentId = c.String(),
                        GadgetId = c.Int(nullable: false),
                        CreatedOn = c.DateTime(nullable: false),
                    })
                .PrimaryKey(t => t.Id)
                .ForeignKey("dbo.Gadgets", t => t.GadgetId, cascadeDelete: true)
                .Index(t => t.GadgetId);
            
        }
        
        public override void Down()
        {
            DropForeignKey("dbo.OrderDetails", "GadgetId", "dbo.Gadgets");
            DropIndex("dbo.OrderDetails", new[] { "GadgetId" });
            DropTable("dbo.OrderDetails");
        }
    }
}
