# 🌍 Global ICT Gender Representation Analysis (2016–2026)

An end-to-end data analytics and relational database project examining gender representation across the Information and Communication Technology (ICT) sector across 180 countries and 88 regional aggregates using **Python**, **Pandas**, and **MySQL**.

---

##  Executive Overview Dashboard

![Executive Dashboard](charts/executive_dashboard.png)

###  Key Performance Indicators (2021 Baseline)
* **47.9 Million:** Global ICT employment total in 2021.
* **+19.6%:** 5-year global industry workforce growth (2016 to 2021).
* **31.5%:** Global median female employment share across 180 sovereign nations.
* **180 Nations:** Filtered, audited, and arithmetically verified country datasets.

---

##  In-Depth Analytical Insights

### 1. Extreme Representation: Highest vs. Lowest Female Share (2021)
To benchmark structural inclusion, countries were evaluated against a 25% minimum threshold for female technical employment.

![Highest and Lowest Female Share 2021](charts/highest_lowest_share_2021.png)

* **The Low-Parity Group (< 10%):** Nations including Yemen (5.1%), Pakistan (5.7%), Afghanistan (6.1%), Bangladesh (9.2%), and Maldives (9.4%) face severe barriers to gender equity, where women hold fewer than 1 in 10 tech jobs.
* **The High-Parity Group (> 50%):** A distinct cohort of economies—including Eswatini (70.4%), Haiti (70.2%), São Tomé and Príncipe (58.2%), Nicaragua (56.9%), and Lesotho (55.5%)—report over 50% female workforce share.
* **Economic Composition Context:** Many nations with exceptionally high percentage shares have smaller overall ICT labor pools, where public administration, telecommunications utilities, and state-backed digitization represent a large portion of reported technical roles.

---

### 2. Multi-Year Representation Trajectories (2016–2026)
Evaluating selected emerging and established economies over a decade demonstrates differing regional patterns:

![Selected Countries Trend](charts/selected_countries_trend.png)

* **Eswatini:** Consistently records the highest female representation, moderating from ~86% in 2016 to ~68% by 2026 as total industry hiring diversified.
* **Botswana & New Caledonia:** Maintain consistently balanced participation, stabilizing within the 40%–55% range.
* **Honduras:** Experienced heightened volatility between 2020 and 2023, reflecting post-pandemic labor shifts before stabilizing around 32%.
* **India (The Volume Driver):** Maintained continuous, steady growth from 18.2% in 2016 to a projected 22.8% by 2026. While its percentage remains below the global median, India added **+489,700 women** to its tech workforce—the largest absolute increase worldwide.

---

### 3. The "Volume vs. Percentage" Paradox (SQL Finding)

Our relational SQL queries identified that high percentage representation does not equal high volume:

| Country | 2016 Female Emp (k) | 2021 Female Emp (k) | Absolute Growth (k) | Percentage Growth |
| :--- | :---: | :---: | :---: | :---: |
| **India** | 837.06 | 1,326.71 | **+489.65k** | **+58.5%** |
| **United States** | 1,759.97 | 2,127.80 | **+367.82k** | **+20.9%** |
| **Japan** | 739.06 | 944.86 | **+205.81k** | **+27.9%** |
| **United Kingdom** | 361.96 | 540.97 | **+179.00k** | **+49.5%** |
| **Germany** | 392.35 | 510.67 | **+118.33k** | **+30.2%** |

* **Insight:** Mature tech ecosystems and outsourcing hubs (India, USA, Japan, UK) generate the vast majority of real job creation for women globally, even when national participation ratios appear modest.

---

##  Tech Stack & Methodology

* **Languages & Libraries:** Python 3.10+, Pandas, Matplotlib, Seaborn
* **Database & Querying:** MySQL 8.0, Relational Views, CTEs, Aggregations
* **Data Source:** International Labour Organization (ILOSTAT) — Modelled Estimates (ISIC-Rev.4 Section J: Information and Communication)

---

## 📁 Repository Structure

```text
├── charts/
│   ├── executive_dashboard.png
│   ├── highest_lowest_share_2021.png
│   └── selected_countries_trend.png
├── Dataset/
│   ├── EMP_2EMP_SEX_ECO_NB_A-filtered-2026-12-09.csv
│   └── ilostat_information_communication.csv.csv
├── notebooks/
│   └── Women_Info.ipynb
├── sql/
│   └── analysis_queries.sql
├── cleaned_employment_analysis.csv
└── README.md

```

---

## 🎯 Conclusion & Recommendations

* **Gender Disparity Persists:** Despite global sector expansion to nearly 48M workers by 2021, women remain underrepresented worldwide with a **31.5% median share**.
* **Policy Focus:** For high-volume markets like India and the US, programs should prioritize female retention and senior technical leadership. For low-parity markets (< 10%), foundational investments in early STEM education and labor market access are critical.

---

## 👤 Author

* **Shanmitha** — [@Shanmitha24](https://github.com/Shanmitha24)
