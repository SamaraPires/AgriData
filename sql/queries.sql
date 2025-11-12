-- Question 1: Total milk production for the year 2023
SELECT SUM(Value) AS total_milk_2023
FROM milk_production
WHERE Year = 2023;

-- Question 2: States with cheese production > 100 million in April 2023
SELECT s.State, c.Value AS cheese_production
FROM cheese_production c
JOIN state_lookup s ON c.State_ANSI = s.State_ANSI
WHERE c.Year = 2023
  AND c.Period = 'APR'
  AND c.Value > 100000000
ORDER BY c.Value DESC;

-- Question 4: State names with ANSI codes; what number is Iowa?
SELECT State, State_ANSI
FROM state_lookup
WHERE UPPER(State) = 'IOWA';

-- Question 6: States where both honey and milk were produced in 2022
SELECT s.State, m.State_ANSI
FROM milk_production m
INNER JOIN honey_production h
  ON m.State_ANSI = h.State_ANSI AND m.Year = h.Year
JOIN state_lookup s
  ON m.State_ANSI = s.State_ANSI
WHERE m.Year = 2022
GROUP BY m.State_ANSI;

-- Check if State_ANSI 35 produced both
SELECT m.State_ANSI
FROM milk_production m
INNER JOIN honey_production h
  ON m.State_ANSI = h.State_ANSI AND m.Year = h.Year
WHERE m.Year = 2022 AND m.State_ANSI = 35;

-- Question 5: Total yogurt production for states that also produced cheese in 2022
SELECT SUM(y.Value) AS total_yogurt_2022
FROM yogurt_production y
WHERE y.Year = 2022
  AND y.State_ANSI IN (
    SELECT DISTINCT c.State_ANSI
    FROM cheese_production c
    WHERE c.Year = 2022
  );

-- Optional: yogurt totals per state
SELECT s.State, SUM(y.Value) AS total_yogurt_2022
FROM yogurt_production y
JOIN state_lookup s ON y.State_ANSI = s.State_ANSI
WHERE y.Year = 2022
  AND y.State_ANSI IN (
    SELECT DISTINCT c.State_ANSI
    FROM cheese_production c
    WHERE c.Year = 2022
  )
GROUP BY s.State
ORDER BY total_yogurt_2022 DESC;

-- Question 8: States missing from milk_production in 2023
SELECT s.State, s.State_ANSI
FROM state_lookup s
LEFT JOIN milk_production m
  ON s.State_ANSI = m.State_ANSI AND m.Year = 2023
WHERE m.State_ANSI IS NULL
ORDER BY s.State;

-- Count of missing states
SELECT COUNT(*) AS missing_states_2023
FROM state_lookup s
LEFT JOIN milk_production m
  ON s.State_ANSI = m.State_ANSI AND m.Year = 2023
WHERE m.State_ANSI IS NULL;

-- Question 9: All states with their cheese production in April 2023
SELECT s.State, IFNULL(c.Value, 0) AS cheese_production
FROM state_lookup s
LEFT JOIN cheese_production c
  ON s.State_ANSI = c.State_ANSI
     AND c.Year = 2023
     AND c.Period = 'APR'
ORDER BY s.State;

-- Check if Delaware produced any cheese in April 2023
SELECT s.State, c.Value AS cheese_production
FROM state_lookup s
LEFT JOIN cheese_production c
  ON s.State_ANSI = c.State_ANSI
     AND c.Year = 2023
     AND c.Period = 'APR'
WHERE s.State = 'DELAWARE';

-- Question 10: Average coffee production for years where honey production exceeded 1 million
SELECT AVG(Value) AS avg_coffee_production
FROM coffee_production
WHERE Year IN (
    SELECT DISTINCT Year
    FROM honey_production
    WHERE Value > 1000000
);

-- Optional: Year-wise average coffee production
SELECT Year, AVG(Value) AS avg_coffee_production
FROM coffee_production
WHERE Year IN (
    SELECT DISTINCT Year
    FROM honey_production
    WHERE Value > 1000000
)
GROUP BY Year
ORDER BY Year;

-- Additional: Total yogurt production for states in 2022 that also have cheese production in 2023
SELECT SUM(y.Value) AS total_yogurt_2022_for_cheese_2023
FROM yogurt_production y
WHERE y.Year = 2022
  AND y.State_ANSI IN (
    SELECT DISTINCT c.State_ANSI
    FROM cheese_production c
    WHERE c.Year = 2023
  );
