let
    // Load the public sample CSV directly from this portfolio repository.
    Source = Csv.Document(
        Web.Contents(
            "https://raw.githubusercontent.com/shahina-eng/retail-sales-analysis/main/Superstore_Sales.csv"
        ),
        [
            Delimiter = ",",
            Encoding = 65001,
            QuoteStyle = QuoteStyle.Csv
        ]
    ),

    PromotedHeaders = Table.PromoteHeaders(
        Source,
        [PromoteAllScalars = true]
    ),

    // Convert dates explicitly using day/month/year interpretation.
    ConvertedDates = Table.TransformColumns(
        PromotedHeaders,
        {
            {
                "Order Date",
                each Date.FromText(
                    Text.Trim(_),
                    [Format = "d/M/yy", Culture = "en-GB"]
                ),
                type date
            },
            {
                "Ship Date",
                each Date.FromText(
                    Text.Trim(_),
                    [Format = "d/M/yy", Culture = "en-GB"]
                ),
                type date
            }
        }
    ),

    // Assign numeric types so DAX measures aggregate the fields correctly.
    ChangedTypes = Table.TransformColumnTypes(
        ConvertedDates,
        {
            {"Row ID", Int64.Type},
            {"Sales", type number},
            {"Quantity", Int64.Type},
            {"Discount", type number},
            {"Profit", type number}
        },
        "en-US"
    ),

    // Preserve IDs, names and postal codes as text.
    TextTypes = Table.TransformColumnTypes(
        ChangedTypes,
        {
            {"Order ID", type text},
            {"Ship Mode", type text},
            {"Customer ID", type text},
            {"Customer Name", type text},
            {"Segment", type text},
            {"Country/Region", type text},
            {"City", type text},
            {"State/Province", type text},
            {"Postal Code", type text},
            {"Region", type text},
            {"Product ID", type text},
            {"Category", type text},
            {"Sub-Category", type text},
            {"Product Name", type text}
        }
    )
in
    TextTypes
