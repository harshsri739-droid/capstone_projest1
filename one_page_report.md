# Requirements & KPI Definition

## 1. Project Overview

**Project:** Blinkit SLA Analytics

**Business situation:** The director's opening request is: "Build me a real-time dashboard of every late order across all stores."

The actual business decision is whether to add riders or staff to a specific dark-store cluster during specific hours, or to hold back new-customer promotions in that area.

The director currently receives one weekly compliance figure averaged across the whole city. She needs to identify which clusters and hour bands are underperforming.

The review happens weekly, so a weekly analytical view is sufficient.

## 2. Stakeholder Grid

| Stakeholder | Interest | Influence | Quadrant | Action |
|---|---|---|---|---|
| Regional Operations Director | Cares a lot | Can approve or block | Manage Closely | Agree KPI, review results weekly and support decisions. |
| Dark-Store Managers | Cares a lot | Cannot approve the overall project | Keep Informed | Share cluster and hour-band performance. |
| Rider-Fleet Lead | Cares a lot | Can change staffing decisions | Manage Closely | Use bottleneck findings to plan rider allocation. |
| Finance Team | Cares less | Can approve or block budgets | Keep Satisfied | Explain the cost and operational impact of proposed changes. |
| Data / Analytics Team | Cares a lot | Can change the analytical work | Manage Closely | Validate source data, calculations and official KPI figures. |
| Category Team | Cares less | Can influence promotions | Keep Satisfied | Share category-level findings relevant to promotions. |
| Customer Support Team | Cares a lot | Cannot approve the project | Keep Informed | Use customer complaints as supporting context, not as the KPI source. |

**Official-number owners:** The Data / Analytics Team is responsible for validating the figures calculated from the official `orders` source. The Regional Operations Director owns the business KPI and its target. Operational delivery records are the source for delivery-time measurements.

## 3. Questions and Playback

### Rewritten questions

| Original poor question | Improved open-ended question | Why the original was poor |
|---|---|---|
| Do you want a bar chart or a line chart? | How do you currently identify underperforming clusters and hour bands? | It asks about chart preference instead of the business problem. |
| Should it be real-time? | How frequently do you review delivery performance, and when do you need the information to make a decision? | It assumes real-time data is necessary without understanding the decision cycle. |
| Do you need every late order listed? | What information would help you decide where additional riders or staff are needed? | It focuses on a long list rather than actionable information. |

### Playback

The director initially requested a real-time dashboard showing every late order across all stores. However, her actual requirement is to identify underperforming dark-store clusters and hour bands so that she can make better weekly decisions about rider allocation, staffing and promotions. I will build a weekly analytical view showing Sub-10-Minute Compliance by city, cluster and hour band, with trends and bottleneck patterns to support those decisions.

## 4. Ask → Need → Build

| Ask | Need | Build |
|---|---|---|
| Real-time dashboard | Identify which cluster needs operational attention | Weekly cluster and hour-band performance view |
| Every late order listed | Understand where delivery performance is weak | Ranked bottleneck cells and compliance percentages |
| One city-wide compliance figure | Compare individual clusters and hour bands | City, cluster and hour-band segmentation |
| Information for staffing decisions | Know where rider capacity may need review | Focus analysis of the weakest and strongest cells |

### Need statement

The Regional Operations Director needs to identify underperforming clusters and hour bands every week so that she can make informed rider-allocation, staffing and promotion decisions.

## 5. KPI Definition

| Field | Definition |
|---|---|
| Name | Sub-10-Minute Compliance |
| Definition | Percentage of delivered orders completed within 10 minutes or less. |
| Question answered | What percentage of delivered orders meet the 10-minute delivery SLA? |
| Formula | (Number of delivered orders where `delivery_minutes <= 10` / Total number of delivered orders) × 100 |
| Counted on | Delivered orders only. Cancelled orders are excluded. |
| Date used | `order_date` |
| Cut by | City, cluster, hour band and category |
| Target | At least 80% in every cluster and every hour band |
| Deadline | End of the next quarter |
| Starting point | To be filled after Part B Task 3. |
| Owner | Regional Operations Director |
| Source | `orders` table in `blinkit_sla.db` |

### SLA boundary note

The rule is `delivery_minutes <= 10`, meaning an order delivered in exactly 10 minutes is on time. Using `< 10` would exclude orders delivered in exactly 10 minutes and produce a different compliance percentage. The two overall figures will be recorded after Part B Task 3 so that the KPI definition and SQL calculations use the same rule.

## 6. Decision Log

| Date | Decision | Roles involved | Why it matters |
|---|---|---|---|
| 2026-12-09 | Use Sub-10-Minute Compliance as the main KPI. | Regional Operations Director and Data / Analytics Team | Keeps the project focused on the business outcome. |
| 2026-12-09 | Count delivery times of exactly 10 minutes as on time (`<= 10`). | Regional Operations Director and Data / Analytics Team | Ensures one consistent SLA calculation. |
| 2026-12-09 | Use a weekly review rather than a real-time dashboard. | Regional Operations Director and Operations Team | Matches the actual decision frequency. |

## 7. Out of Scope

- **Real-time dashboard refresh:** The director reviews performance weekly and cannot act on daily updates.
- **Individual customer-level investigation:** The main goal is to identify cluster and hour-band performance patterns, not investigate every individual order.
- **Automatic rider allocation:** The analysis will support management decisions; it will not automatically change staffing.
- **Predicting delivery delays:** The available project data supports historical analysis, not a validated prediction system.

## 8. Starting Point

**Overall Sub-10-Minute Compliance:** Pending Part B Task 3.

**Boundary comparison:** Pending Part B Task 3. Record both the `<= 10` and `< 10` results here.

