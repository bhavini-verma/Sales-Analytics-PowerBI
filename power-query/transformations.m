// Power Query M Transformation Script: Sales Data Preparation
// Project: Sales-Analytics-PowerBI
// Source: Microsoft Excel (.xlsx)

let
    // 1. Connect to Excel Workbook
    Source = Excel.Workbook(File.Contents("PowerBI_Practice_Sales_Data.xlsx"), null, true),
    
    // 2. Access Sheet1 Data
    Sheet1_Sheet = Source{[Item="Sheet1",Kind="Sheet"]}[Data],
    
    // 3. Promote first row to column headers
    #"Promoted Headers" = Table.PromoteHeaders(Sheet1_Sheet, [PromoteAllScalars=true]),
    
    // 4. Set preliminary data types
    #"Changed Type Initial" = Table.TransformColumnTypes(#"Promoted Headers",{
        {"Order ID", Int64.Type}, 
        {"Customer Name", type text}, 
        {"Email", type text}, 
        {"Region", type text}, 
        {"Product", type text}, 
        {"Quantity", Int64.Type}, 
        {"Unit Price", type number}, 
        {"Order Date", type date}, 
        {"Delivery Date", type date}, 
        {"Status", type text}, 
        {"Payment Method", type text}, 
        {"Feedback Score", Int64.Type}, 
        {"Extra Column", type text}
    }),
    
    // 5. Remove unnecessary column identified during audit
    #"Removed Columns" = Table.RemoveColumns(#"Changed Type Initial",{"Extra Column"}),
    
    // 6. Handle missing Quantity (Row 13: Order 1013 - Dev / Headphones) -> Replaced with 1 unit
    #"Replaced Missing Quantity" = Table.ReplaceValue(
        #"Removed Columns",
        null,
        1,
        Replacer.ReplaceValue,
        {"Quantity"}
    ),
    
    // 7. Handle missing Unit Price (Row 12: Order 1012 - Meera / Phone) -> Replaced with 22,000 (standard Phone price)
    #"Replaced Missing Unit Price" = Table.ReplaceValue(
        #"Replaced Missing Quantity",
        null,
        22000,
        Replacer.ReplaceValue,
        {"Unit Price"}
    ),
    
    // 8. Enforce final strict data types
    #"Final Typed Data" = Table.TransformColumnTypes(#"Replaced Missing Unit Price",{
        {"Order ID", Int64.Type},
        {"Customer Name", type text},
        {"Email", type text},
        {"Region", type text},
        {"Product", type text},
        {"Quantity", Int64.Type},
        {"Unit Price", Currency.Type},
        {"Order Date", type date},
        {"Delivery Date", type date},
        {"Status", type text},
        {"Payment Method", type text},
        {"Feedback Score", Int64.Type}
    })
in
    #"Final Typed Data"
