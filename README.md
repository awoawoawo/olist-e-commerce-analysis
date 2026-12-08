# Olist E-Commerce Analysis

<p align="center">
  <img src="./assets/olist-logo.png" alt="Olist Logo" width="50%"/>
</p>

# Background and Overview

Olist is a Brazilian e-commerce enabler and digital commerce ecosystem founded in 2015 in Curitiba, Brazil. Operating as a bridge between small and medium-sized businesses (SMBs) and Brazil's largest online marketplaces, Olist enables thousands of merchants to sell across diverse product categories, including health and beauty, watches and gifts, and sports and leisure, through a single integrated platform. With operations spanning all Brazilian states, Olist's core commercial priorities include sustaining monthly revenue momentum, optimizing product category performance, and balancing regional growth across the country.

To support strategic decisions in monthly sales recovery, product category prioritization, and regional revenue management, historical sales data from January 2017 to August 2018 was analyzed across three key areas:

- **Sales Trends:** Focused on monthly revenue, order volume, and AOV to assess month-over-month growth and seasonal patterns.
- **Product Performance:** Evaluated performance across different product categories to identify top sellers, revenue drivers, and underperformers.
- **Regional Performance:** Analyzed sales distribution across Brazilian states to assess market concentration and identify regional growth opportunities.

> - ERD of the dataset can be found [here](./assets/olist-erd.png)
> - The Olist analysis can be downloaded [here](./Analysis_Olist_E-Commerce.xlsx)
> - Interactive Tableau Sales Performance Dashboard can be viewed [here](https://public.tableau.com/app/profile/aditya.wibowo1732/viz/dashboard_17963689640420/Dashboard1)

# Executive Summary

Olist had a total sales revenue of **R$13.2M** from January 2017 to August 2018 and over **96K** delivered orders placed across all Brazilian states.

- **Monthly sales peaked in November 2017 at R$988K** before declining sharply in December (R$726K), and later softened again in mid-2018 with a 12.4% drop in June. Five product categories, **Health & Beauty**, **Watches & Gifts**, **Bed, Bath & Table**, **Sports & Leisure**, and **Computers & Accessories**, accounted for ~40% of total revenue, while 20 categories individually contributed less than 0.1%.
- **Regionally, São Paulo dominated performance by driving 38.4% of total sales while Rio de Janeiro (13.3%) and Minas Gerais (11.7%) followed**, accounting for 63.4% of revenue combined and suggesting both heavy market concentration and untapped potential across other states.
- Looking further into the mid-2018 slowdown, **Watches & Gifts and Sports & Leisure were among the main drivers of the revenue decline**, with Sports & Leisure showing a more sustained downward trend. **São Paulo accounted for the largest share of the decline in both categories**, suggesting that targeted sales recovery efforts in São Paulo and these two categories should be prioritized.

# Summary of Insights

## Sales Trends

### Monthly Sales Performance

- **Sales trended upward in 2017, rising from R$112K in January to a period high of R$988K in November (+52.4% MoM)**, despite declines in April and June. The strongest sales day in November was November 24 (R$150K), coinciding with Black Friday.
- **Sales fell 26.5% to R$726K in December 2017**, then rebounded to R$925K in January 2018. After falling 10.6% in February, sales recovered to **R$978K in May**, the highest monthly total in the 2018 data.
- **Sales softened after the May 2018 peak**, falling 12.4% in June and recovering 1.4% in July before closing August at **R$839K**, 14.2% below May. The last purchase date for delivered orders in August was August 29. Comparing the first 29 days of each month, August sales were **10.2% below May**.
- **Lower order volume and a lower AOV both contributed to the decline from May to August.** Orders fell from 6,749 in May to 6,099 in June, then recovered to 6,351 in August, still 5.9% below May. AOV fell **8.8%, from R$144.84 in May to R$132.04 in August**.

<img width="960" alt="Monthly Sales Performance" src="./assets/monthly-sales-performance.png" />

## Product Performance

### Top Performing Categories

- **The top 5 product categories generated nearly 40% (R$5.26M) of total sales**, while the top 10 categories accounted for **62.5% (R$8.23M)**, showing strong revenue concentration in a core set of categories.
- **Health & Beauty led overall revenue at R$1.23M (9.3% share)** with 8,610 orders and an AOV of R$143, demonstrating balanced strength across both order volume and transaction value.
- **Volume and transaction value behaved very differently across top categories.** **Bed, Bath & Table** generated the highest order volume (**9,267 orders**, 9.6% of all orders) at a lower AOV of **R$110**, whereas **Watches & Gifts** ranked second in revenue (**R$1.16M**) from fewer orders (**5,491**) due to the highest AOV among top categories at **R$212**.

<img width="960" alt="Top Performing Product Categories" src="./assets/product-top-categories.png" />

_Category AOV is category sales divided by the number of distinct orders containing that category._

### Mid-2018 Category Decline Drivers

- **Watches & Gifts and Sports & Leisure were among the main drivers of the mid-2018 revenue decline**, pulling down overall marketplace growth after May 2018.
- **Watches & Gifts peaked at R$119K in May 2018 before falling 28.8% in June (R$85K)** and closing August at **R$70K**, down **41.6%** from its May peak.
- **Sports & Leisure experienced a more sustained downward trend across 2018**, declining from **R$86K in January 2018** to **R$45K in June** and finishing August at **R$51K (-41.0% vs. January)**.
- **In contrast, Health & Beauty remained resilient throughout the slowdown**, growing steadily in 2018 to reach an all-time monthly high of **R$119K in August 2018** (+26.3% from May).

<img width="960" alt="Mid-2018 Category Decline Drivers" src="./assets/product-decline-drivers.png" />

### Long-Tail & Underperforming Categories

- **20 of the 71 product categories with an English label each accounted for less than 0.1% of total sales.** From January 2017 to August 2018, these categories generated **R$79.8K combined (0.61% of total sales)**.
- **Security & Services recorded the lowest sales at R$283.29 across 2 orders**, followed by **Fashion Children's Clothes (R$519.95, 7 orders)** and **CDs, DVDs & Musicals (R$730, 12 orders)**.
- **Missing category labels affected 1,557 item records, representing R$175.9K (1.33% of total sales).** Of these, 1,535 were missing a source category and 22 were missing an English translation. Their sales are included in the overall total. The recorded sales and order counts can inform a catalog review alongside margin and stock availability.

<img width="960" alt="Sales and unique orders for the 20 Olist categories below 0.1% of total sales" src="./assets/product-underperforming-categories.png" />

## Regional Performance

### State-Level Sales Performance

- **São Paulo (SP) led with R$5.06M, or 38.4% of total sales**, from January 2017 to August 2018. That was nearly three times the sales of **Rio de Janeiro (RJ, R$1.75M, 13.3%)**, with **Minas Gerais (MG, R$1.55M, 11.7%)** in third place.
- **The three leading states generated R$8.36M, or 63.4% of total sales**, leaving 36.6% across the other 24 federal units. That concentration makes overall sales sensitive to a slowdown in São Paulo. The next-largest markets, **Rio Grande do Sul (5.5%)** and **Paraná (5.0%)**, are starting points for evaluating expansion beyond the top three.

<img width="960" alt="Top five states by Olist sales, highlighting São Paulo and the 63.4% combined share of the three leading states" src="./assets/state-level-sales-performance.png" />

### State and Category Deep Dive

- **São Paulo recorded the largest state-level sales drop in both Watches & Gifts and Sports & Leisure from May to June 2018.** In Watches & Gifts, sales in São Paulo fell from **R$47.5K to R$27.0K**, a decline of **R$20.5K** that accounted for **59.7%** of the category's R$34.3K net decline across Brazil.
- **Sports & Leisure sales in São Paulo fell from R$26.8K to R$18.5K.** The **R$8.2K** decline accounted for **57.6%** of the category's R$14.3K net decline across Brazil.
- **Together, the two categories lost R$28.7K in sales in São Paulo**, equivalent to **23.7%** of the marketplace's R$121.5K net decline from May to June. This makes São Paulo a priority for investigating how to recover sales in both categories.

<img width="960" alt="Largest state-level sales declines from May to June 2018 in Watches &amp; Gifts and Sports &amp; Leisure" src="./assets/state-category-deep-dive.png" />

# Recommendations

**Marketplace Sales Team - Recover Sales in São Paulo**

- Prioritize **Watches & Gifts** and **Sports & Leisure** in São Paulo. The state accounted for **59.7%** and **57.6%** of the two categories' respective net sales declines across Brazil from May to June 2018.
- Compare delivered order volume, category AOV, and product-level sales to identify where the losses were concentrated. Work with the Product Management Team to check pricing, promotions, and stock availability for the affected products before choosing a recovery action to test.
- Track monthly sales, delivered orders, and category AOV for both categories in São Paulo to assess the results.

**Financial Planning & Analysis Team - Review Major Sales Shifts**

- Investigate the **December 2017** and **February 2018** declines and the **marketplace-wide slowdown from May to August 2018** by product category and state. Compare changes in delivered order volume and AOV to identify which segments contributed most. For the May-to-August comparison, use purchases from the first 29 days of each month.
- Work with the Marketing Team to review available campaign, discount, and inventory records for **November 24, 2017**, the strongest sales day that month. Use the findings to decide which tactics to test in a future Black Friday campaign.

**Product Management Team - Review the Product Assortment and Category Data**

- Protect availability in **Health & Beauty**, the leading category by sales, and **Bed, Bath & Table**, the category with the most orders. Track sales and order volume for both. When testing promotions for **Watches & Gifts**, which had the highest AOV among the ten top-selling categories, monitor category AOV and contribution margin alongside order volume.
- Audit the **1,557 item records without an English category label**. Check source coverage and product-to-category assignments for **Security & Services**, which recorded two delivered orders during the analysis period.
- Review stock availability for the **20 categories that each contributed less than 0.1% of total sales**. Assess their contribution margins with the Financial Planning & Analysis Team before making assortment changes.

**Marketplace Sales Team - Evaluate Regional Growth and Track Concentration**

- Explore growth in **Rio de Janeiro and Minas Gerais** as established markets. Evaluate **Rio Grande do Sul and Paraná** as expansion candidates beyond the three largest states. Use demand and the Financial Planning & Analysis Team’s assessment of contribution margin and delivery costs to select a market for a potential pilot.
- Monitor the monthly share of sales from **São Paulo** and from the **three largest states**. Use their full-period shares of **38.4%** and **63.4%**, respectively, as reference points for assessing changes in concentration.

# Appendix

## Data Scope

- The analysis uses the Brazilian E-Commerce Public Dataset by Olist. It includes purchases made from **January 2017 through August 2018** for orders with delivered status. [Source dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- The analysis workbook contains a cleaned and merged extract of the source data. The adapted data in the workbook is shared under the original license. [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)
- Monthly results are grouped by purchase date. Regional results use the customer's state across the 27 Brazilian federal units in the dataset.

## Metric Definitions

- **Sales** are the sum of item prices in delivered orders, excluding freight charges.
- **Order volume** counts distinct order IDs within each reporting period or segment. An order containing items from several categories can count toward each of those categories.
- **Average order value (AOV)** is sales divided by the number of distinct orders in the same scope. Category AOV uses sales from items in that category and the number of distinct orders containing those items.

## Assumptions and Caveats

- The last August purchase date for orders with delivered status was **August 29, 2018**. Monthly totals use all available records for each month. The matched comparison uses purchases from **May 1 to 29** and **August 1 to 29**.
- **1,557 item records** lacked an English category label. Their sales are included in the overall total. Counts and rankings of named categories use the **71 categories** with an English label.
- The strongest sales day in November 2017 coincided with Black Friday. Estimating the effect of specific promotions would require campaign and pricing data.
