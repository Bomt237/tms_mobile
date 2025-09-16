#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
TMS (Transport Management System) Examples using Odoo 15 API
This script demonstrates common TMS operations
"""

from odoo_connection import OdooConnection


def tms_examples():
    """Examples of TMS-specific operations"""
    
    # Connection parameters
    SERVER = "162.19.169.28"
    PORT = 12169
    DATABASE = "SIL_TMS"
    USERNAME = "demo"
    PASSWORD = "demo"
    
    print("🚛 TMS Operations Examples")
    print("=" * 50)
    
    # Create connection
    odoo = OdooConnection(SERVER, PORT, DATABASE, USERNAME, PASSWORD)
    
    if not odoo.authenticate():
        print("❌ Authentication failed")
        return
    
    print("✅ Connected to TMS system!")
    
    # Example 1: Get available TMS models
    print("\n1. 📋 Available TMS Models:")
    common_tms_models = [
        "fleet.vehicle",      # Vehicles
        "fleet.vehicle.model", # Vehicle models
        "res.partner",        # Partners (customers, suppliers, drivers)
        "fleet.route",        # Routes (if available)
        "fleet.trip",         # Trips (if available)
        "stock.picking",      # Delivery orders
        "sale.order",         # Sales orders
        "purchase.order"      # Purchase orders
    ]
    
    for model in common_tms_models:
        try:
            fields = odoo.get_model_fields(model)
            if fields:
                print(f"   ✅ {model}: {len(fields)} fields available")
            else:
                print(f"   ❌ {model}: Not available or access denied")
        except:
            print(f"   ❌ {model}: Error checking model")
    
    # Example 2: Get vehicle information
    print("\n2. 🚛 Vehicle Information:")
    vehicles = odoo.search_read(
        "fleet.vehicle",
        domain=[("active", "=", True)],
        fields=["name", "model_id", "driver_id", "license_plate", "state"],
        limit=5
    )
    
    if vehicles:
        print(f"   Found {len(vehicles)} vehicles:")
        for vehicle in vehicles:
            print(f"   - {vehicle.get('name', 'No name')} | "
                  f"License: {vehicle.get('license_plate', 'No plate')} | "
                  f"State: {vehicle.get('state', 'Unknown')}")
    else:
        print("   No vehicles found or access denied")
    
    # Example 3: Get partner information (customers, suppliers, drivers)
    print("\n3. 👥 Partner Information:")
    partners = odoo.search_read(
        "res.partner",
        domain=[("active", "=", True), ("is_company", "=", True)],
        fields=["name", "email", "phone", "customer_rank", "supplier_rank"],
        limit=5
    )
    
    if partners:
        print(f"   Found {len(partners)} partners:")
        for partner in partners:
            customer_rank = partner.get('customer_rank', 0)
            supplier_rank = partner.get('supplier_rank', 0)
            partner_type = []
            if customer_rank > 0:
                partner_type.append("Customer")
            if supplier_rank > 0:
                partner_type.append("Supplier")
            
            print(f"   - {partner.get('name', 'No name')} | "
                  f"Type: {', '.join(partner_type) if partner_type else 'Other'} | "
                  f"Email: {partner.get('email', 'No email')}")
    else:
        print("   No partners found or access denied")
    
    # Example 4: Get delivery orders
    print("\n4. 📦 Delivery Orders:")
    deliveries = odoo.search_read(
        "stock.picking",
        domain=[("picking_type_id.code", "=", "outgoing"), ("state", "!=", "cancel")],
        fields=["name", "partner_id", "scheduled_date", "state"],
        limit=5
    )
    
    if deliveries:
        print(f"   Found {len(deliveries)} delivery orders:")
        for delivery in deliveries:
            print(f"   - {delivery.get('name', 'No name')} | "
                  f"Partner: {delivery.get('partner_id', ['No partner'])[1] if delivery.get('partner_id') else 'No partner'} | "
                  f"State: {delivery.get('state', 'Unknown')}")
    else:
        print("   No delivery orders found or access denied")
    
    # Example 5: Get sales orders
    print("\n5. 💰 Sales Orders:")
    sales = odoo.search_read(
        "sale.order",
        domain=[("state", "in", ["sale", "done"])],
        fields=["name", "partner_id", "amount_total", "state", "date_order"],
        limit=5
    )
    
    if sales:
        print(f"   Found {len(sales)} sales orders:")
        for sale in sales:
            print(f"   - {sale.get('name', 'No name')} | "
                  f"Partner: {sale.get('partner_id', ['No partner'])[1] if sale.get('partner_id') else 'No partner'} | "
                  f"Amount: {sale.get('amount_total', 0):.2f} | "
                  f"State: {sale.get('state', 'Unknown')}")
    else:
        print("   No sales orders found or access denied")
    
    print("\n🎯 TMS Examples completed!")


def create_sample_delivery():
    """Example of creating a sample delivery order"""
    
    SERVER = "162.19.169.28"
    PORT = 12169
    DATABASE = "SIL_TMS"
    USERNAME = "demo"
    PASSWORD = "demo"
    
    print("\n📝 Creating Sample Delivery Order...")
    
    odoo = OdooConnection(SERVER, PORT, DATABASE, USERNAME, PASSWORD)
    
    if not odoo.authenticate():
        print("❌ Authentication failed")
        return
    
    # Get a partner to use for the delivery
    partners = odoo.search_read(
        "res.partner",
        domain=[("customer_rank", ">", 0)],
        fields=["id", "name"],
        limit=1
    )
    
    if not partners:
        print("❌ No customers found to create delivery for")
        return
    
    partner = partners[0]
    print(f"✅ Using customer: {partner['name']}")
    
    # Note: Creating actual records requires proper TMS module setup
    # This is just an example of the structure
    print("ℹ️  Note: Actual delivery creation requires proper TMS module configuration")
    print("   The structure would typically include:")
    print("   - Picking type (outgoing)")
    print("   - Partner (customer)")
    print("   - Scheduled date")
    print("   - Move lines with products")


if __name__ == "__main__":
    tms_examples()
    create_sample_delivery()
