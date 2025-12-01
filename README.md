\# TalentPulse Corp - HR Analytics \& Employee Attrition Study
Developed By : Kyloni Anna Sofia

\## Project Overview

This intermediate portfolio project bridges the gap between relational database querying and cloud-based data visualization. Using an enterprise human resources infrastructure dataset (`hr\\\_analytics`), we extracted analytical insights via SQL regarding employee turnover (Attrition). We then transferred those metrics into a cloud-hosted \*\*Google Colab Workspace\*\*, deploying Python (`pandas`, `matplotlib`, `seaborn`) with full English inline documentation to turn raw tables into data-driven storytelling.



\## Core Analytical Discoveries



\### 1. Departmental Attrition Highpoints

\* \*\*Research \& Development (R\&D):\*\* Registered the highest loss velocity at a \*\*33.33% Attrition Rate\*\*.

\* \*\*Sales:\*\* Followed closely at \*\*28.57%\*\*.

\* \*\*Research:\*\* Demonstrated perfect stability (\*\*0.0% Churn\*\*).



\### 2. Work-Life Balance \& Overtime Exhaustion

\* \*\*Overtime Employees Attrition Rate:\*\* \*\*55.56%\*\* of personnel working extra hours left the company.

\* \*\*Non-Overtime Employees Attrition Rate:\*\* \*\*0.00%\*\* (Perfect retention).



\---



\## Technical Pipeline \& Workspace Execution



\### Phase 1: Data Aggregation (MySQL Workbench Layer)

```sql

USE hr\\\_analytics;



\\-- Track structural attrition rates against internal overtime logs

SELECT 

\&#x20;   overtime,

\&#x20;   COUNT(\\\*) AS total\\\_employees,

\&#x20;   SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS total\\\_left,

\&#x20;   ROUND((SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(\\\*)) \\\* 100, 2) AS attrition\\\_rate

FROM employees

GROUP BY overtime;







Phase 2: Cloud Business Intelligence Layer (Google Colab Workspace)

Google Colab Implementation Steps:

\* Navigate to colab.research.google.com and initialize a clean Notebook environment.



\* Embed the production-ready script below inside a designated code execution cell.



\* Run the cell block to compile data frames and execute dynamic data visualization structures.





\\# ===================================================================

\\# TALENTPULSE CORP - DATA STORIES \\\& WORKFORCE VISUALIZATION

\\# Author: Portfolio Project Integration Pipeline

\\# ===================================================================



import matplotlib.pyplot as plt

import seaborn as sns

import pandas as pd



\\# Set professional plotting grid style for global layouts

sns.set\\\_theme(style="whitegrid")



\\# --- DATA EXTRACTS FROM SQL AGGREGATION LAYERS ---



\\# Target dataset representing departmental churn rates (Query 1 results)

data\\\_dept = {

\&#x20;   'Department': \\\['R\\\&D', 'Sales', 'Research'],

\&#x20;   'Attrition\\\_Rate': \\\[33.33, 28.57, 0.0]

}

df\\\_dept = pd.DataFrame(data\\\_dept)



\\# Target dataset representing overtime fatigue metrics (Query 3 results)

overtime\\\_labels = \\\['Left (Yes)', 'Stayed (No)']

overtime\\\_sizes = \\\[55.56, 44.44]



\\# --- DASHBOARD VISUALIZATION STRUCTURING ---



\\# Initialize subplot canvas container for multi-chart distribution

fig, axes = plt.subplots(1, 2, figsize=(14, 5))



\\# Graph A: Plotting Categorical Bar Charts (Departmental Rates)

colors = \\\['#e53e3e', '#dd6b20', '#3182ce']

bars = axes\\\[0].bar(df\\\_dept\\\['Department'], df\\\_dept\\\['Attrition\\\_Rate'], color=colors, width=0.5)

axes\\\[0].set\\\_title('Attrition Rate (%) by Department', fontsize=12, fontweight='bold', pad=10)

axes\\\[0].set\\\_ylabel('Percentage (%)')

axes\\\[0].set\\\_ylim(0, 45)



\\# Append dynamic string percentage objects over target bar matrices

for bar in bars:

\&#x20;   yval = bar.get\\\_height()

\&#x20;   axes\\\[0].text(bar.get\\\_x() + bar.get\\\_width()/2.0, yval + 1, f'{yval}%', ha='center', va='bottom', fontweight='bold')



\\# Graph B: Plotting Proportion Pie Charts (Overtime Impact Dynamics)

axes\\\[1].pie(overtime\\\_sizes, labels=overtime\\\_labels, autopct='%1.2f%%', startangle=90, 

\&#x20;        colors=\\\['#e53e3e', '#cbd5e0'], explode=(0.05, 0), textprops={'fontweight':'bold'})

axes\\\[1].set\\\_title('Attrition Breakdown for Employees Working Overtime', fontsize=12, fontweight='bold', pad=10)



\\# Apply spacing constraints and commit render pipeline to workspace screen

plt.tight\\\_layout()

plt.show()
