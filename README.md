# Sociological Analysis of Digital Consumption
### The First Week After the Launch of Oblivion Remastered — A SQL-Based Study

**Published in:** *Bulletin of the Transilvania University of Brașov*, Series VII: Social Sciences • Law, Vol. 18(67) No. 1 – 2025  
**DOI:** [10.31926/but.ssl.2025.18.67.1](https://doi.org/10.31926/but.ssl.2025.18.67.1)  
**Affiliation:** Transilvania University of Brașov

---

## Abstract

This paper analyses the digital consumption patterns of players during the first week after the launch of *The Elder Scrolls IV: Oblivion Remastered* (April 2025). Using **PostgreSQL** and **Power BI**, nine datasets were integrated to calculate Pearson correlations between social and economic indicators: playtime, reviews, revenue, followers, concurrent users, top-seller rank, and Google Trends data.

The results are interpreted through four classical sociological frameworks — Social Exchange Theory (Blau), Symbolic Capital (Bourdieu), Rational Action (Weber), and Fashion Theory (Simmel) — demonstrating that computational tools can serve as a methodological bridge between data science and sociological inquiry.

---

## Key Findings

| Correlation | r value | Theoretical Framework |
|---|---|---|
| Reviews ↔ Revenue | **+0.99** | Blau (1964) — Social Exchange |
| Top-seller rank ↔ Revenue | **+0.84** | Bourdieu (1979) — Symbolic Capital |
| Followers ↔ Copies sold | **+0.59** | Bourdieu (1979) — Symbolic Capital |
| Viewers ↔ Copies sold | **–0.83** | Simmel (1904) — Fashion Theory |
| Google Trends ↔ Followers | **–0.93** | Simmel (1904) — Fashion Theory |
| Concurrent users ↔ Reviews | **+0.42** | Weber (1922) — Rational Action |
| Playtime ↔ Concurrent users | **+0.31** | Weber (1922) — Rational Action |

---

## Methodology

| Tool | Purpose |
|------|---------|
| PostgreSQL | Database integration (9 tables), JOIN operations, Pearson correlation calculation |
| Power BI | Dynamic dashboards and result visualisation |
| Gamalytic | Game analytics data source |
| Google Trends | Search interest time series |
| TwitchTracker | Streaming platform statistics |

---

## Theoretical Frameworks Tested

- **Social Exchange Theory** — Blau (1964): reviews and playtime as symbolic contributions generating measurable economic outcomes
- **Symbolic Capital** — Bourdieu (1979): followers, rankings, and visibility as symbolic assets convertible into material gain
- **Rational Action** — Weber (1922): purchase and engagement decisions driven by community signals and quality indicators
- **Fashion Theory** — Simmel (1904): volatile peaks of online interest that do not sustain long-term community engagement

---

## Repository Structure

```
├── README.md
├── paper/
│   └── sociological-analysis-of-digital-consumption.pdf
└── sql/
    └── oblivion_analysis.sql
```

---

## SQL Usage

The queries in `oblivion_analysis.sql` are designed for **PostgreSQL**. To reproduce the analysis:

1. Create a PostgreSQL database and import the nine source tables (followers, revenue, reviews, copies_sold, average_playtime, concurrent_users, google_trends, top_seller_rank, twitch_stats) indexed by `date`
2. Run the script:
   ```bash
   psql -d your_database -f sql/oblivion_analysis.sql
   ```

---

## Citation

> Pârvan, Ș.-E. et al. (2025). Sociological Analysis of Digital Consumption in the First Week After the Launch of Oblivion Remastered Using SQL. *Bulletin of the Transilvania University of Brașov*, Series VII, 18(67)(1). https://doi.org/10.31926/but.ssl.2025.18.67.1

---

## Contact

✉️ edy.parvan@yahoo.com
