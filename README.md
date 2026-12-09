# Operations SLA Analytics Dashboard

## Project Overview
The Operations SLA Analytics Dashboard is a data analytics project developed to monitor support ticket performance, analyze resolution time, and identify Service Level Agreement (SLA) breaches.

The dashboard helps understand ticket volume, SLA compliance, resolution performance, and operational trends through interactive Power BI visualizations.

**Note:** This project uses a simulated dataset of 600 support tickets for learning and demonstration purposes. It does not contain real company or customer data.

## Project Objectives
- Analyze total support ticket volume.
- Monitor SLA compliance and SLA breaches.
- Calculate average ticket resolution time.
- Identify priority-wise and category-wise ticket patterns.
- Analyze ticket status distribution.
- Support operational decision-making through visual insights.

## Tools & Technologies
- Power BI – Dashboard development and visualization
- SQL (MySQL) – Data querying and analysis
- Microsoft Excel / Power Query – Data cleaning and preparation
- CSV – Dataset storage
- GitHub – Project documentation and version control

## Dataset Description
The project uses a simulated support ticket dataset containing 600 records.

Key columns include:
- Ticket ID
- Created Date
- Resolved Date
- Priority
- Category
- Subcategory
- Channel
- Assigned Team
- Customer Type
- Status
- First Response Time
- Resolution Hours
- SLA Target Hours
- SLA Breached
- CSAT Score
- Reopen Count

## Key Performance Indicators (KPIs)
1. **Total Tickets:** Total number of support tickets.
2. **SLA Compliance (%):** Percentage of tickets with no recorded SLA breach.
3. **Average Resolution Time:** Average resolution time for resolved tickets.
4. **SLA Breaches:** Number of tickets marked as SLA breached.

## Dashboard Features
- Interactive Priority, Category, and Assigned Team filters.
- Monthly Ticket Volume Trend using a Line Chart.
- Tickets by Category using a Donut Chart.
- Ticket Status Distribution using a Stacked Bar Chart.
- SLA Breaches by Priority using a Bar Chart.
- KPI cards for monitoring operational performance.

## Project Structure
- `Dataset/` – Simulated support ticket dataset.
- `SQL/` – SQL scripts for data analysis and validation.
- `PowerBI/` – Power BI dashboard file.
- `Documentation/` – Project documentation and KPI definitions.
- `Validation/` – Data validation evidence and sample analysis.
- `Presentation/` – Dashboard demonstration outline.

## Key Insights
The dashboard is designed to help identify:
- Ticket volume trends over time.
- Priorities with higher SLA breaches.
- Categories generating more support tickets.
- Ticket status distribution.
- Opportunities to improve resolution performance.

## Limitations
- The dataset is simulated and does not represent actual business operations.
- Findings are intended for demonstration and learning purposes.
- SLA targets are illustrative and may differ from real organizational policies.

## Future Improvements
- Integrate real-time support ticket data.
- Automate data refresh.
- Add predictive analytics for SLA breach risk.
- Develop advanced root-cause analysis.



Data Analytics Project | Power BI | SQL | Data Visualization
