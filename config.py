#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Configuration file for Odoo TMS connection
Modify these values according to your setup
"""

# Odoo Server Configuration
ODOO_CONFIG = {
    "server": "162.19.169.28",
    "port": 12169,
    "database": "SIL_TMS",
    "username": "demo",
    "password": "demo",
    "protocol": "http"  # or "https" if SSL is enabled
}

# API Endpoints
API_ENDPOINTS = {
    "authenticate": "/web/session/authenticate",
    "execute": "/web/dataset/call_kw",
    "search_read": "/web/dataset/search_read",
    "create": "/web/dataset/call_kw",
    "write": "/web/dataset/call_kw",
    "unlink": "/web/dataset/call_kw"
}

# Common TMS Models
TMS_MODELS = {
    "vehicle": "fleet.vehicle",
    "vehicle_model": "fleet.vehicle.model",
    "partner": "res.partner",
    "route": "fleet.route",
    "trip": "fleet.trip",
    "delivery": "stock.picking",
    "sale": "sale.order",
    "purchase": "purchase.order",
    "product": "product.product",
    "user": "res.users"
}

# Common Fields for TMS Operations
COMMON_FIELDS = {
    "partner": ["name", "email", "phone", "customer_rank", "supplier_rank", "is_company"],
    "vehicle": ["name", "model_id", "driver_id", "license_plate", "state", "fuel_type"],
    "delivery": ["name", "partner_id", "scheduled_date", "state", "origin", "destination"],
    "sale": ["name", "partner_id", "amount_total", "state", "date_order", "delivery_date"]
}

# Search Domains
COMMON_DOMAINS = {
    "active_partners": [("active", "=", True)],
    "active_vehicles": [("active", "=", True)],
    "running_vehicles": [("state", "=", "running")],
    "pending_deliveries": [("state", "in", ["draft", "confirmed", "assigned"])],
    "completed_sales": [("state", "in", ["sale", "done"])]
}

# API Settings
API_SETTINGS = {
    "timeout": 30,  # seconds
    "max_retries": 3,
    "retry_delay": 1,  # seconds
    "batch_size": 100  # records per request
}

# Logging Configuration
LOGGING_CONFIG = {
    "level": "INFO",  # DEBUG, INFO, WARNING, ERROR, CRITICAL
    "format": "%(asctime)s - %(levelname)s - %(message)s",
    "file": "odoo_tms.log"
}
