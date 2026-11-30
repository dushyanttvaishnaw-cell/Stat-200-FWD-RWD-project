# Do Fuel Type and Drive Train Affect Car Prices?

**Tested whether diesel vs. gas, and front-wheel vs. rear-wheel drive, change vehicle prices.**

Mini-project for STAT 200, UC Riverside. Built in R.

---

## Data

Automobile dataset (`Automobile_data.csv`): 201 cars with a valid price, plus fuel type, drive wheels and other specs.

## Approach

- Boxplots of price by fuel type and by drive train
- Two-sample t-tests (equal variances, alpha = 0.05)

## Results

| Question | Groups | Mean price | p-value | Answer |
|---|---|---|---|---|
| Does fuel type affect price? | Gas (181) vs. diesel (20) | $12,916 vs. $15,838 | 0.119 | **Not significant.** Diesel cars cost more on average, but the difference could be chance. |
| Does drive train affect price? | FWD (118) vs. RWD (75) | $9,245 vs. $19,758 | < 0.001 | **Yes.** Rear-wheel-drive cars cost about twice as much, in line with their use in luxury and performance cars. |

> The results above were re-run from `Stat200_project_code.R` and `Automobile_data.csv`. They match the code; the original Word report has the two p-values swapped, so trust the table above.

## Files

| File | What it is |
|---|---|
| `Stat200_project_code.R` | Data cleaning, boxplots and t-tests |
| `Automobile_data.csv` | Dataset |
| `Stat 200 mini project.docx` | Written report with executive summary and recommendations |

## Skills

R · Hypothesis testing · Two-sample t-test · Exploratory data analysis
