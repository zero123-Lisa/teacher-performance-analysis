CREATE DATABASE teacher_analysis;
USE teacher_analysis;
/* 功能说明：计算教师30日内试听课转化率及百分位排名 */
/* 风险提示：窗口函数需MySQL 8.0+版本支持 */
WITH conversion_data AS (
  SELECT
    t.teacher_id,
    t.teacher_name,
    COUNT(DISTINCT tl.lesson_id) AS total_trials,
    SUM(tl.is_converted) AS converted_students,
    /* 转化率 = 转化学生数 / 试听课数 */
    ROUND(SUM(tl.is_converted) * 1.0 / COUNT(DISTINCT tl.lesson_id), 2) AS conversion_rate
  FROM teachers t
  LEFT JOIN trial_lessons tl 
    ON t.teacher_id = tl.teacher_id
    AND tl.lesson_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY) -- 动态30天范围
  GROUP BY t.teacher_id, t.teacher_name
),
percentile_calc AS (
  SELECT
    *,
    /* 计算转化率百分位排名 */
    PERCENT_RANK() OVER (ORDER BY conversion_rate DESC) AS percentile_rank
  FROM conversion_data
)
SELECT
  teacher_id,
  teacher_name,
  total_trials,
  converted_students,
  conversion_rate,
  percentile_rank,
  /* 标记前20%与后20% */
  CASE 
    WHEN percentile_rank <= 0.2 THEN 'TOP 20%'
    WHEN percentile_rank >= 0.8 THEN 'BOTTOM 20%'
    ELSE 'MIDDLE'
  END AS performance_tier
FROM percentile_calc
ORDER BY conversion_rate DESC;