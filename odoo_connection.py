#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Odoo 15 JSON-RPC API Connection
Server: 162.19.169.28
Port: 12169
User: demo
Password: demo
Database: SIL_TMS
"""

import json
import requests
from typing import Dict, Any, Optional, List


class OdooConnection:
    """Class to handle Odoo 15 JSON-RPC API connections"""
    
    def __init__(self, server: str, port: int, database: str, username: str, password: str):
        """
        Initialize Odoo connection
        
        Args:
            server (str): Odoo server IP address
            port (int): Odoo server port
            database (str): Database name
            username (str): Username for authentication
            password (str): Password for authentication
        """
        self.server = server
        self.port = port
        self.database = database
        self.username = username
        self.password = password
        self.base_url = f"http://{server}:{port}"
        self.uid = None
        self.session_id = None
        
    def authenticate(self) -> bool:
        """
        Authenticate with Odoo server
        
        Returns:
            bool: True if authentication successful, False otherwise
        """
        try:
            # Authenticate using JSON-RPC
            auth_data = {
                "jsonrpc": "2.0",
                "method": "call",
                "params": {
                    "db": self.database,
                    "login": self.username,
                    "password": self.password
                },
                "id": 1
            }
            
            response = requests.post(
                f"{self.base_url}/web/session/authenticate",
                json=auth_data,
                headers={"Content-Type": "application/json"}
            )
            
            if response.status_code == 200:
                result = response.json()
                if "result" in result and result["result"].get("uid"):
                    self.uid = result["result"]["uid"]
                    self.session_id = response.cookies.get("session_id")
                    print(f"✅ Authentication successful! User ID: {self.uid}")
                    return True
                else:
                    print("❌ Authentication failed: Invalid credentials")
                    return False
            else:
                print(f"❌ Authentication failed: HTTP {response.status_code}")
                return False
                
        except Exception as e:
            print(f"❌ Authentication error: {str(e)}")
            return False
    
    def execute_kw(self, model: str, method: str, args: List = None, kwargs: Dict = None) -> Optional[Any]:
        """
        Execute a method on an Odoo model
        
        Args:
            model (str): Odoo model name (e.g., 'res.partner', 'sale.order')
            method (str): Method to call (e.g., 'search_read', 'create', 'write')
            args (List): Arguments for the method
            kwargs (Dict): Keyword arguments for the method
            
        Returns:
            Optional[Any]: Result of the method call or None if failed
        """
        if not self.uid:
            print("❌ Not authenticated. Please call authenticate() first.")
            return None
            
        if args is None:
            args = []
        if kwargs is None:
            kwargs = {}
            
        try:
            data = {
                "jsonrpc": "2.0",
                "method": "call",
                "params": {
                    "model": model,
                    "method": method,
                    "args": args,
                    "kwargs": kwargs
                },
                "id": 1
            }
            
            response = requests.post(
                f"{self.base_url}/web/dataset/call_kw",
                json=data,
                headers={"Content-Type": "application/json"},
                cookies={"session_id": self.session_id} if self.session_id else {}
            )
            
            if response.status_code == 200:
                result = response.json()
                if "result" in result:
                    return result["result"]
                elif "error" in result:
                    print(f"❌ API Error: {result['error']}")
                    return None
            else:
                print(f"❌ HTTP Error: {response.status_code}")
                return None
                
        except Exception as e:
            print(f"❌ Execution error: {str(e)}")
            return None
    
    def search_read(self, model: str, domain: List = None, fields: List = None, limit: int = None) -> Optional[List]:
        """
        Search and read records from a model
        
        Args:
            model (str): Odoo model name
            domain (List): Search domain (e.g., [('active', '=', True)])
            fields (List): Fields to read
            limit (int): Maximum number of records to return
            
        Returns:
            Optional[List]: List of records or None if failed
        """
        if domain is None:
            domain = []
        if fields is None:
            fields = []
            
        kwargs = {"domain": domain, "fields": fields}
        if limit:
            kwargs["limit"] = limit
            
        return self.execute_kw(model, "search_read", kwargs=kwargs)
    
    def create_record(self, model: str, values: Dict) -> Optional[int]:
        """
        Create a new record
        
        Args:
            model (str): Odoo model name
            values (Dict): Field values for the new record
            
        Returns:
            Optional[int]: ID of created record or None if failed
        """
        return self.execute_kw(model, "create", args=[values])
    
    def update_record(self, model: str, record_id: int, values: Dict) -> Optional[bool]:
        """
        Update an existing record
        
        Args:
            model (str): Odoo model name
            record_id (int): ID of the record to update
            values (Dict): Field values to update
            
        Returns:
            Optional[bool]: True if successful, False otherwise
        """
        result = self.execute_kw(model, "write", args=[[record_id], values])
        return result if result is not None else False
    
    def delete_record(self, model: str, record_id: int) -> Optional[bool]:
        """
        Delete a record
        
        Args:
            model (str): Odoo model name
            record_id (int): ID of the record to delete
            
        Returns:
            Optional[bool]: True if successful, False otherwise
        """
        result = self.execute_kw(model, "unlink", args=[[record_id]])
        return result if result is not None else False
    
    def get_model_fields(self, model: str) -> Optional[Dict]:
        """
        Get field definitions for a model
        
        Args:
            model (str): Odoo model name
            
        Returns:
            Optional[Dict]: Field definitions or None if failed
        """
        return self.execute_kw(model, "fields_get", kwargs={"attributes": ["string", "type", "required", "readonly"]})


def main():
    """Example usage of Odoo connection"""
    
    # Connection parameters
    SERVER = "162.19.169.28"
    PORT = 12169
    DATABASE = "SIL_TMS"
    USERNAME = "demo"
    PASSWORD = "demo"
    
    print("🚀 Connecting to Odoo 15...")
    print(f"📍 Server: {SERVER}:{PORT}")
    print(f"🗄️  Database: {DATABASE}")
    print(f"👤 User: {USERNAME}")
    print("-" * 50)
    
    # Create connection instance
    odoo = OdooConnection(SERVER, PORT, DATABASE, USERNAME, PASSWORD)
    
    # Authenticate
    if odoo.authenticate():
        print("\n🔍 Testing API calls...")
        
        # Example 1: Get partner fields
        print("\n1. Getting partner model fields...")
        partner_fields = odoo.get_model_fields("res.partner")
        if partner_fields:
            print(f"✅ Found {len(partner_fields)} fields in res.partner model")
            for field_name, field_info in list(partner_fields.items())[:5]:  # Show first 5 fields
                print(f"   - {field_name}: {field_info.get('type', 'unknown')} ({field_info.get('string', 'No label')})")
        
        # Example 2: Search for partners
        print("\n2. Searching for active partners...")
        partners = odoo.search_read(
            "res.partner", 
            domain=[("active", "=", True)], 
            fields=["name", "email", "phone"], 
            limit=5
        )
        if partners:
            print(f"✅ Found {len(partners)} partners:")
            for partner in partners:
                print(f"   - {partner.get('name', 'No name')} | {partner.get('email', 'No email')} | {partner.get('phone', 'No phone')}")
        else:
            print("ℹ️  No partners found or error occurred")
        
        # Example 3: Get user information
        print("\n3. Getting current user info...")
        user_info = odoo.search_read(
            "res.users", 
            domain=[("id", "=", odoo.uid)], 
            fields=["name", "login", "email"]
        )
        if user_info:
            user = user_info[0]
            print(f"✅ Current user: {user.get('name', 'Unknown')} ({user.get('login', 'Unknown')})")
            print(f"   Email: {user.get('email', 'No email')}")
        
        print("\n🎉 API connection test completed successfully!")
        
    else:
        print("❌ Failed to connect to Odoo. Please check your credentials and server details.")


if __name__ == "__main__":
    main()
