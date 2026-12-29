# AI-Based Invoice Anomaly & Fraud Detection

## Project Overview
This project is developed using SAP ABAP Cloud to analyze invoice data, identify potential invoice risks, check duplicate transactions, and assess vendor risk.

The current implementation uses rule-based risk classification.

## Technologies Used
- SAP ABAP Cloud
- ABAP Classes
- CDS View Entities
- OData V4
- SAP Fiori Elements
- Eclipse ADT

## Features
1. Invoice Risk Analysis
2. Vendor Details Management
3. Rule-Based Risk Classification
4. Duplicate Invoice Checking
5. Vendor Risk Assessment
6. Invoice and Vendor Association
7. OData V4 Service Integration
8. Fiori Elements List Report

## Risk Classification Rules

| Invoice Amount | Risk Level |
|---|---|
| Amount <= 0 | INVALID |
| Amount >= 100000 | HIGH |
| Amount >= 50000 | MEDIUM |
| Amount below 50000 | LOW |

## SAP Objects Developed

**Database Tables**
- ZINVOICE_DATA
- ZVENDOR_DATA

**ABAP Classes**
- ZCL_INVOICE_FRAUD
- ZCL_INVOICE_INSERT
- ZCL_INVOICE_ANALYZER
- ZCL_INVOICE_REPORT
- ZCL_DUPLICATE_CHECK
- ZCL_VENDOR_INSERT
- ZCL_VENDOR_RISK

**CDS View Entities**
- ZI_INVOICE_ANALYSIS
- ZI_VENDOR_DETAILS

**Behavior**
- ZI_INVOICE_ANALYSIS (Behavior Definition)
- ZBP_I_INVOICE_ANALYSIS (Behavior Pool Class)

**Services**
- ZUI_INVOICE_SERVICE
- ZUI_INVOICE_BINDING

## Testing
- Invoice risk classification tested.
- Four invoice records tested.
- Four vendor records tested.
- Duplicate invoice checking tested.
- Vendor risk analysis tested.
- OData V4 GET requests tested.
- Invoice and vendor association tested.

## Note
This is an educational SAP ABAP Cloud project. Risk classification is rule-based and does not currently use a trained machine learning model.
