Retail Sales Analysis (SQL & Power BI)

This project looks at 2,000 online store orders from 2024 to 2025. I used MySQL to explore the raw numbers and Power BI to create an easy-to-read visual dashboard. The goal was to track total sales, profits, regional performance, and how discounts affect earnings.

(Note: This project uses practice data created for my portfolio.)

Questions I Wanted to Answer

Which product categories bring in the most money, and which ones make the most actual profit?

How did sales compare between 2024 and 2025, and which months are the busiest?

Which regions perform the best, and which ones are falling behind?

When do discounts get too high and start hurting our profit?

Tools & Data Used

MySQL 8: Used to organize the data and run queries to calculate totals, rankings, and yearly growth.

Power BI Desktop: Used to build the interactive charts and dashboard.

Dataset (data/retail_sales_data.csv): A table with 2,000 orders and 17 details per order, including dates, customer types, Indian cities/regions, product categories, prices, discounts, and payment methods.

What I Found (Key Insights)

Overall Numbers: The store made ₹1.72 crore in total sales and ₹27.75 lakh in profit. On average, each order was worth ₹8,580, and the overall profit margin was 16.2%.

Sales vs. Profit: Electronics (₹62.8 lakh) and Furniture (₹57.3 lakh) bring in about 70% of all sales money, but they have low profit margins (10–12%). Clothing is third in sales (₹32.3 lakh), but it makes the most profit (₹10.5 lakh) because it has a much higher profit margin (32.5%).

Best-Selling Profit Makers: Jackets (₹4.47 lakh), Sofa Sets (₹3.15 lakh), and Jeans (₹2.79 lakh) brought in the highest total profit.

Regional Performance: The West region brings in the most sales (39.1% or ₹67.1 lakh), followed by the South (30.0%) and North (23.1%). The East region is far behind at just 7.9%.

Busiest & Slowest Months: Sales jump every October because of the festive season, while September is always the slowest month. Overall, sales dropped by 9.4% in 2025 (from ₹90.0 lakh down to ₹81.6 lakh), mostly because October 2025 was not as busy as October 2024.

The Problem with High Discounts: When there is no discount, the profit margin is 21.4%. When a 20% discount is given, the profit margin drops to just 4.2%. In fact, 125 orders (6.3%) actually lost money for the store.

Favorite Payment Method: UPI is the most popular way to pay, used in 39.1% of all orders.

My Recommendations

Keep standard discounts at 10% or less: Bigger discounts take away too much profit.

Promote Clothing during festive sales: Since Electronics and Furniture bring in a lot of shoppers in October, bundle or promote high-profit Clothing items alongside them.

Boost September sales: Run special pre-festive offers in late August and September to help fix the drop in sales before October.

Look into the East region: Check delivery speeds, marketing efforts, and stock availability to understand why sales are so low in the East.

What's Inside This Project

Power BI Dashboard

Summary Cards: Shows Total Sales, Total Profit, Profit Margin %, Total Orders, and Average Order Value at a glance.

Charts: Compares 2024 vs. 2025 monthly sales, breaks down sales and profit by category and region, shows payment methods, and highlights the top 5 most profitable products.

Filters: Lets you click to filter the whole dashboard by Year, Region, or Category.

SQL Scripts (sql/analysis.sql)

Contains 10 ready-to-use queries that calculate overall totals, yearly sales growth, regional sales shares, the impact of different discount levels, and the best-selling category in each region.

How to Use This Project

retail-sales-powerbi-project/
├── data/          # Raw CSV data file
├── dashboard/     # Power BI (.pbix) dashboard file
├── images/        # Screenshot of the dashboard
├── sql/           # SQL setup and analysis files
└── README.md      # Project summary


View the Dashboard: Download this project and open dashboard/Retail_Sales_Dashboard.pbix using Power BI Desktop.

Run the SQL Queries: Open sql/setup_and_load_data.sql in MySQL Workbench to create the database and load the CSV file. Then, run the queries inside sql/analysis.sql.

Ganesh Shinde | Aspiring Data Analyst | Pune, India
