WITH model_analytics AS (SELECT
       SUM(accuracy) OVER(
PARTITION BY mdl_name) AS
total_lifetime_accuracy,
COUNT(1) OVER(
PARTITION BY mdl_name) AS
total_mdl_runs,
FIRST_VALUE(accuracy) OVER(
PARTITION BY mdl_name ORDER BY 
train_at DESC, model_id DESC) AS latest_accuracy,
mdl_name,
ROW_NUMBER() OVER(
PARTITION BY mdl_name ORDER BY 
train_at DESC, model_id DESC)
AS rnk
FROM ml_models
WHERE train_at IS NOT NULL
AND accuracy IS NOT NULL)

SELECT mdl_name AS model_name,
  round(total_lifetime_accuracy/
    total_mdl_runs,2) AS
avg_lifetime_accuracy,
  ROUND(latest_accuracy,2)
  AS latest_accuracy,
  COALESCE(ROUND(latest_accuracy -
   ((total_lifetime_accuracy -
    latest_accuracy)/
    (total_mdl_runs - 1)) ,2), 0) AS
  difference
FROM model_analytics
WHERE rnk = 1
