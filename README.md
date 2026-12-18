---
editor_options: 
  markdown: 
    wrap: 72
---

# Have State College Winters Changed Since 1980?

**Group members:** Dylan Stahl

**Question:** Have State College winters (December to February) become
warmer and less snowy since 1980, and does winter temperature move with
the rise in atmospheric CO2?

## Data sources

| Data | Source | License / terms |
|----|----|----|
| NOAA GHCN-Daily, State College station (USC00368449), Dec 1, 1980 to Dec 1, 2026 | [NOAA NCEI Climate Data Online](https://www.ncdc.noaa.gov/cdo-web/datasets/GHCND/stations/GHCND:USC00368449/detail) | Public NOAA data, free to use; cite NOAA NCEI |
| Mauna Loa annual mean CO2 | [NOAA Global Monitoring Laboratory](https://gml.noaa.gov/ccgg/trends/data.html) | Public NOAA data, free to use; cite NOAA GML (see header of the file) |

Original files are in `data/raw/` and are never edited:
`state_college_data.csv` and `co2_data.txt`.

## Plan

1.  **Question and data.** Winter temperature and snowfall at State
    College since 1980, joined with annual CO2.
2.  **Wrangling steps.**
    (1) `filter()` to December-February days and `mutate()` a winter
        year (December counts toward the following year's winter) and a
        daily mean temperature from TMAX and TMIN;
    (2) `group_by()` and `summarise()` to one row per winter (mean
        temperature, total snowfall, number of days);
    (3) `left_join()` with annual CO2 by year, checking row counts;
    (4) `pivot_longer()` to put temperature and snowfall in one table
        for plotting.
3.  **Functions.** `welch_compare()` and `trend_per_decade()` in
    `R/functions.R`, each used for temperature and for snowfall.
4.  **Analysis.** Linear trend per decade with a 95% CI; Welch
    two-sample t-test (95% CI) for 1981-2000 versus 2006-2025;
    correlation of winter temperature with CO2 (association only).
5.  **Graphics.** Distributions, early versus recent boxplots, a
    narrative trend graphic, and temperature versus CO2 colored by
    decade.

## Files

```         
stat184-stahl/
  README.md         front page
  report.qmd        Quarto report
  references.bib    citations used by the report
  report.html       rendered report
  report.docx       second rendered format
  R/functions.R     helper functions used by the report
  data/raw/         original data files (unedited)
```
