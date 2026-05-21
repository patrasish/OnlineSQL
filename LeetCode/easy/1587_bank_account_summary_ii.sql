-- problem link: https://leetcode.com/problems/bank-account-summary-ii/description/?envType=problem-list-v2&envId=database

WITH account_with_balance_gt_10000(account, balance)AS(
    SELECT account, sum(amount)
    FROM transactions
    GROUP BY account
    HAVING sum(amount) > 10000
)
SELECT
    u.name, a.balance
FROM
    users AS u
    JOIN account_with_balance_gt_10000 AS a
    ON u.account = a.account;