# Business insights

I used MySQL to analyse the Olist e-commerce dataset and understand how the business performed across orders, products, sellers, customers and payments. The findings below are based on the results I obtained in MySQL Workbench.

## 1. Order performance

Out of 99,441 orders, 96,478 were delivered and 625 were canceled. The delivery rate was 97.02%, while the cancellation rate was 0.63%. Most orders were successfully delivered. The remaining order statuses should be checked separately before drawing conclusions about unsuccessful deliveries.

[Query result](../Screenshots/01_Business_KPIs.png)

## 2. Product performance

Health and beauty recorded the highest sales value (R$1,258,681.34). Among the five leading categories, bed, bath and table had the most items (11,115), while watches and gifts had the highest average item price (R$201.14). This shows that a category with fewer items can still generate a high sales value.

[Query result](../Screenshots/02_Product_Performance.png)

## 3. Seller performance

The leading seller recorded sales worth R$229,472.63. The second seller recorded R$222,776.05 from only 410 items, compared with 1,156 items for the first seller. The second seller's higher average price (R$543.36) helps explain the difference. Both sales value and item volume are useful when comparing sellers.

[Query result](../Screenshots/03_Seller_Performance.png)

## 4. Customer distribution

São Paulo had the largest number of unique customers (40,302), followed by Rio de Janeiro (12,384) and Minas Gerais (11,259). São Paulo could be a useful region to focus on when planning marketing campaigns, although customer counts alone do not measure profitability.

[Query result](../Screenshots/04_Customer_Distribution.png)

## 5. Repeat customers

There were 96,096 unique customers, of whom 2,997 placed more than one order. The repeat purchase rate was 3.12%. Loyalty offers and follow-up promotions could be tested to encourage repeat purchases. This rate is based on the available observation period and is not a churn rate.

[Query result](../Screenshots/05_Repeat_Customers.png)

## 6. Payment methods

Credit cards accounted for 73.92% of payment records, followed by boleto at 19.04%. Credit card payments also had the highest average value (R$163.32). Three records had an undefined payment method. Keeping the checkout process convenient for credit card users and checking these undefined records would be useful.

[Query result](../Screenshots/06_Payment_Analysis.png)

## 7. Customer reviews

Of the 99,224 review records, 57,328 had five stars and 19,142 had four stars. Around 77.07% of reviews were positive (four or five stars). Around 14.69% had one or two stars. I would next compare low ratings with delivery delays to see whether they are related.

[Query result](../Screenshots/07_Customer_Reviews.png)

## 8. Monthly order trends

Orders increased from 4,631 in October 2017 to 7,544 in November, a rise of about 62.90%. December recorded 5,673 orders, a decrease of about 24.80% compared with November. The November increase is worth investigating when planning inventory and staffing. The data shown does not establish the reason for the increase.

[Query result](../Screenshots/08_Monthly_Trends.png)

## Notes on the analysis

- Monetary values are in Brazilian reais (R$). Recorded item sales include all order statuses, so they should not be treated as realized revenue or profit.
- Payment percentages refer to payment records, not unique orders or customers.
- Review findings refer to imported review records. The review import has not been fully validated.
- The monthly screenshot does not show January or February, and part of the May row is obscured. The observations above use only clearly visible figures.
- Recommendations are suggestions based on the results, not tested outcomes.
