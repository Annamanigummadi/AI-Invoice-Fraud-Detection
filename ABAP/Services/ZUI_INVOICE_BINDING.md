# ZUI_INVOICE_BINDING

## Service Binding Details

- Service Binding: ZUI_INVOICE_BINDING
- Binding Type: OData V4 - UI
- Service Definition: ZUI_INVOICE_SERVICE
- Service Version: 1.0.0
- API State: Not Released
- Local Service Endpoint: Published

## Exposed Entities

1. ZI_INVOICE_ANALYSIS
2. ZI_VENDOR_DETAILS

## Association

- Association Name: _Vendor
- Source: ZI_INVOICE_ANALYSIS
- Target: ZI_VENDOR_DETAILS

## Fiori Application

- Application: ZINVOICEFRAUD
- Application URL: /sap/bc/ui5_ui5/sap/zinvoicefraud

## Purpose

The service binding exposes the invoice and vendor
data through an OData V4 UI service.

It allows SAP Fiori Elements applications to access
the CDS view data.
