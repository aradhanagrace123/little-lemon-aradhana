# Tableau guide – Little Lemon Orders dataset

The supplied workbook has one worksheet named **Orders** and 21,000 data rows.
Connect Tableau Desktop to `LittleLemon_data.xlsx` and select the `Orders` sheet.

## Fields available in the source
- Row Number, Order ID, Order Date, Delivery Date
- Customer ID, Customer Name, City, Country, Postal Code, Country Code
- Cost, Sales, Quantity, Discount, Delivery Cost
- Course Name, Cuisine Name, Starter Name, Desert Name, Drink, Sides

Keep the source field spelling `Desert Name` as it appears in the workbook.

## Suggested worksheets
1. **Sales by Country** – Country on Rows; SUM(Sales) on Columns; bar chart.
2. **Monthly Sales Trend** – Order Date (Month) on Columns; SUM(Sales) on Rows; line chart.
3. **Quantity by Cuisine** – Cuisine Name on Rows; SUM(Quantity) on Columns.
4. **Top Menu Items** – Course Name on Rows; SUM(Sales) on Columns; sort descending.
5. **Discount vs Sales** – Discount and Sales in a scatter plot; use Order ID on Detail.

## Suggested dashboard
Create a dashboard named **Little Lemon Sales Overview**. Add KPI text for
total sales, total orders (COUNTD(Order ID)), and total quantity. Place the
monthly trend and country/cuisine charts below the KPIs. Add filters for
Country, Cuisine Name, and Order Date, and apply them to all worksheets.

## Important data checks
- Set Order Date and Delivery Date to Date data types.
- Set Sales, Cost, Discount, Delivery Cost, and Quantity to numeric types.
- Check the workbook's source values before interpreting the results. The
  provided file contains order and delivery dates; it does not document
  booking transactions.
