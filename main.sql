SELECT 
  kategoriya,
  COUNT(id) AS soni,
  SUM(jami) AS jami_sum,
  AVG(jami) AS jami_avg,
  MAX(jami) AS jami_max,
  MIN(jami) AS jami_min,
  SUM(CASE WHEN jami > 1000 THEN 1 ELSE 0 END) AS ko_p_soni,
  SUM(CASE WHEN jami < 1000 THEN 1 ELSE 0 END) AS kam_p_soni
FROM 
  statistika
GROUP BY 
  kategoriya
HAVING 
  COUNT(id) > 10
ORDER BY 
  jami_sum DESC;

SELECT 
  s1.kategoriya,
  s1.soni,
  s1.jami_sum,
  s1.jami_avg,
  s1.jami_max,
  s1.jami_min,
  s2.ko_p_soni,
  s2.kam_p_soni
FROM 
  (
    SELECT 
      kategoriya,
      COUNT(id) AS soni,
      SUM(jami) AS jami_sum,
      AVG(jami) AS jami_avg,
      MAX(jami) AS jami_max,
      MIN(jami) AS jami_min
    FROM 
      statistika
    GROUP BY 
      kategoriya
  ) s1
INNER JOIN 
  (
    SELECT 
      kategoriya,
      SUM(CASE WHEN jami > 1000 THEN 1 ELSE 0 END) AS ko_p_soni,
      SUM(CASE WHEN jami < 1000 THEN 1 ELSE 0 END) AS kam_p_soni
    FROM 
      statistika
    GROUP BY 
      kategoriya
  ) s2
ON 
  s1.kategoriya = s2.kategoriya
ORDER BY 
  s1.jami_sum DESC;

CREATE VIEW statistika_view AS
SELECT 
  kategoriya,
  COUNT(id) AS soni,
  SUM(jami) AS jami_sum,
  AVG(jami) AS jami_avg,
  MAX(jami) AS jami_max,
  MIN(jami) AS jami_min,
  SUM(CASE WHEN jami > 1000 THEN 1 ELSE 0 END) AS ko_p_soni,
  SUM(CASE WHEN jami < 1000 THEN 1 ELSE 0 END) AS kam_p_soni
FROM 
  statistika
GROUP BY 
  kategoriya;

SELECT 
  *
FROM 
  statistika_view
WHERE 
  soni > 10
ORDER BY 
  jami_sum DESC;

CREATE TABLE statistika (
  id INT,
  kategoriya VARCHAR(255),
  jami DECIMAL(10, 2)
);

INSERT INTO statistika (id, kategoriya, jami)
VALUES
  (1, 'A', 1000.00),
  (2, 'A', 2000.00),
  (3, 'B', 500.00),
  (4, 'B', 1500.00),
  (5, 'C', 3000.00),
  (6, 'C', 4000.00),
  (7, 'A', 2500.00),
  (8, 'B', 1000.00),
  (9, 'C', 3500.00),
  (10, 'A', 3000.00);

SELECT 
  kategoriya,
  SUM(jami) AS jami_sum,
  COUNT(id) AS soni
FROM 
  statistika
GROUP BY 
  kategoriya
HAVING 
  COUNT(id) > 2
ORDER BY 
  jami_sum DESC;

SELECT 
  kategoriya,
  jami,
  ROW_NUMBER() OVER (PARTITION BY kategoriya ORDER BY jami DESC) AS row_num
FROM 
  statistika
ORDER BY 
  kategoriya, jami DESC;

SELECT 
  kategoriya,
  jami,
  LAG(jami) OVER (PARTITION BY kategoriya ORDER BY jami DESC) AS prev_jami
FROM 
  statistika
ORDER BY 
  kategoriya, jami DESC;