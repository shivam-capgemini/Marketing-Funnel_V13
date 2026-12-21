view: Sheet1 {
  sql_table_name: `Market Funnel Input Data Generator.Sheet1` ;;

  : Customer_ID {
    label: ""
    type: string
    sql: ${TABLE}.`Customer ID` ;;
  }
  : Impression_Date {
    label: ""
    type: string
    sql: ${TABLE}.`Impression Date` ;;
  }
  : Channel {
    label: ""
    type: string
    sql: ${TABLE}.Channel ;;
  }
  : Product {
    label: ""
    type: string
    sql: ${TABLE}.Product ;;
  }
  : Region {
    label: ""
    type: string
    sql: ${TABLE}.Region ;;
  }
  : Location {
    label: ""
    type: string
    sql: ${TABLE}.Location ;;
  }
  : Cohort {
    label: ""
    type: string
    sql: ${TABLE}.Cohort ;;
  }
  : Campaign {
    label: ""
    type: string
    sql: ${TABLE}.Campaign ;;
  }
  : Sales_Team {
    label: ""
    type: string
    sql: ${TABLE}.`Sales Team` ;;
  }
  : Click {
    label: ""
    type: string
    sql: ${TABLE}.Click ;;
  }
  : Pages_Visited {
    label: ""
    type: string
    sql: ${TABLE}.`Pages Visited` ;;
  }
  : Lead_Generated {
    label: ""
    type: string
    sql: ${TABLE}.`Lead Generated` ;;
  }
  : MQL {
    label: ""
    type: string
    sql: ${TABLE}.MQL ;;
  }
  : MQL_Date {
    label: ""
    type: string
    sql: ${TABLE}.`MQL Date` ;;
  }
  : SQL {
    label: ""
    type: string
    sql: ${TABLE}.SQL ;;
  }
  : SQL_Date {
    label: ""
    type: string
    sql: ${TABLE}.`SQL Date` ;;
  }
  : Deal_Closed {
    label: ""
    type: string
    sql: ${TABLE}.`Deal Closed` ;;
  }
  : Deal_Close_Date {
    label: ""
    type: string
    sql: ${TABLE}.`Deal Close Date` ;;
  }
  : Deal_Amount {
    label: ""
    type: string
    sql: ${TABLE}.`Deal Amount` ;;
  }
  : Upgrade {
    label: ""
    type: string
    sql: ${TABLE}.Upgrade ;;
  }
  : Reason_MUL {
    label: ""
    type: string
    sql: ${TABLE}.`Reason MUL` ;;
  }
  : Reason_SUL {
    label: ""
    type: string
    sql: ${TABLE}.`Reason SUL` ;;
  }
  measure: avg_deal_amount_prev {
    label: "Avg Deal Amount prev"
    type: number
    sql: AVG(IF ${Deal Closed}='Y' AND ${Cp Flag}=TRUE THEN ${Deal Amount} END) ;;
  }
  measure: bounce_rate_prev {
    label: "Bounce rate prev"
    type: number
    sql: COUNT(IF ${Cp Flag}=TRUE AND ${Pages Visited}=1 THEN ${Customer ID} END) / NULLIF(COUNT(IF ${Cp Flag}=TRUE AND ${Click}=1 THEN ${Customer ID} END), 0) ;;
  }
  measure: cac_prev {
    label: "CAC prev"
    type: number
    sql: SUM(${Cost current}) / NULLIF(COUNT(DISTINCT IF ${Cp Flag}=TRUE AND ${Deal Closed}='Y' THEN ${Customer ID} END), 0) ;;
  }
  measure: cltv_prev {
    label: "CLTV prev"
    type: number
    sql: SUM(${Deal Amount current}) / NULLIF(COUNT(DISTINCT IF ${Cp Flag}=TRUE THEN ${Customer ID} END), 0) ;;
  }
  measure: ctr_prev {
    label: "CTR prev"
    type: number
    sql: COUNT(IF ${Cp Flag}=TRUE AND ${Click}=1 THEN ${Customer ID} END) / NULLIF(COUNT(IF ${Cp Flag}=TRUE THEN ${Customer ID} END), 0) ;;
  }
  measure: leads_generated_prev {
    label: "Leads Generated prev"
    type: number
    sql: COUNT(IF ${Cp Flag}=TRUE AND ${Lead Generated}='Y' THEN(${Customer ID}) END) ;;
  }
  measure: spend_current {
    label: "Spend current"
    type: number
    sql: {FIXED ${Cohort},${Product},${Region},${Channel},${Campaign}:AVG(IF ${Campaign Date}>=${Parameters}.${Parameter 1} AND ${Campaign Date}<=${Parameters}.${Start Date} THEN ${Spend} END)} ;;
  }
  measure: spend_prev {
    label: "Spend prev"
    type: number
    sql: {FIXED ${Cohort},${Product},${Region},${Channel},${Campaign}:AVG(IF ${Campaign Date}>=${Parameters}.${Parameter 6} AND ${Campaign Date}<=${Parameters}.${Parameter 7} THEN ${Spend} END)} ;;
  }
  measure: mql {
    label: "MQL "
    type: number
    sql: COUNT(IF ${MQL}='Y' AND ${Calculation_1387953144766033923}=TRUE THEN ${Customer ID} END) ;;
  }
  measure: cost_current {
    label: "Cost current"
    type: number
    sql: {FIXED ${Cohort},${Product},${Region},${Channel},${Campaign}:AVG(IF ${Campaign Date}>=${Parameters}.${Parameter 1} AND ${Campaign Date}<=${Parameters}.${Start Date} THEN ${Spend} END)} ;;
  }
  measure: deals_closed {
    label: "Deals closed "
    type: number
    sql: COUNT(IF ${Deal Closed}='Y' AND ${Calculation_1387953144766033923}=TRUE THEN ${Customer ID} END) ;;
  }
  measure: cac_current {
    label: "CAC current"
    type: number
    sql: SUM(${Calculation_1194016876930220056}) / NULLIF(COUNT(DISTINCT IF ${Calculation_1387953144766033923}=TRUE AND ${Deal Closed}='Y' THEN ${Customer ID} END), 0) ;;
  }
  measure: avg_deal_amount {
    label: "Avg Deal Amount"
    type: number
    sql: AVG(IF ${Deal Closed}='Y' AND ${Calculation_1387953144766033923}=TRUE THEN ${Deal Amount} END) ;;
  }
  measure: deal_amount_current {
    label: "Deal Amount current"
    type: number
    sql: CASE WHEN ${Deal Closed}='Y' AND ${Calculation_1387953144766033923}=TRUE THEN ${Deal Amount} END ;;
  }
  measure: impressions_current {
    label: "Impressions Current"
    type: number
    sql: COUNT(IF ${Calculation_1387953144766033923}=TRUE THEN ${Customer ID} END) ;;
  }
  measure: days_in_funnel {
    label: "Days in Funnel"
    type: number
    sql: (DATEDIFF('day',${Impression Date},${MQL Date}))+ (DATEDIFF('day',${MQL Date},${SQL Date}))+(DATEDIFF('day',${SQL Date},${Deal Close Date})) ;;
  }
  measure: open_deals_current {
    label: "Open deals Current"
    type: number
    sql: COUNT(IF ${Calculation_1387953144766033923}=TRUE THEN ${Customer ID} END)- COUNT(IF ${Deal Closed} IN ('Y','N') AND ${Calculation_1387953144766033923}=TRUE THEN ${Customer ID} END) ;;
  }
  dimension: channel_2 {
    label: "Channel 2"
    type: string
    sql: ${Channel} ;;
  }
  measure: leads_generated_current_period {
    label: "Leads Generated Current period"
    type: number
    sql: COUNT(IF ${Calculation_1387953144766033923}=TRUE THEN ${Customer ID} END) ;;
  }
  measure: mql_count {
    label: "MQL Count"
    type: number
    sql: COUNT(IF ${MQL}='Y' THEN ${Customer ID} END) ;;
  }
  dimension: cohort_legend {
    label: "Cohort Legend"
    type: string
    sql: CASE WHEN ${Cohort}=${Parameters}.${Parameter 8} THEN 'Cohort 1' WHEN ${Cohort}=${Parameters}.${Cohort Dropdown 1} THEN 'Cohort 2' ELSE 'None' END ;;
  }
  measure: ctr_current {
    label: "CTR current"
    type: number
    sql: COUNT(IF ${Calculation_1387953144766033923}=TRUE AND ${Click}=1 THEN ${Customer ID} END) / NULLIF(COUNT(IF ${Calculation_1387953144766033923}=TRUE THEN ${Customer ID} END), 0) ;;
  }
  measure: pages_visit_current {
    label: "Pages/visit current"
    type: number
    sql: SUM(IF ${Calculation_1387953144766033923}=TRUE THEN ${Pages Visited} END) / NULLIF(SUM(IF ${Calculation_1387953144766033923}=TRUE THEN ${Click} END), 0) ;;
  }
  measure: bounce_rate_current {
    label: "Bounce rate current"
    type: number
    sql: COUNT(IF ${Calculation_1387953144766033923}=TRUE AND ${Pages Visited}=1 THEN ${Customer ID} END) / NULLIF(COUNT(IF ${Calculation_1387953144766033923}=TRUE AND ${Click}=1 THEN ${Customer ID} END), 0) ;;
  }
  measure: cltv_current {
    label: "CLTV current"
    type: number
    sql: SUM(${Calculation_1194016876975099959}) / NULLIF(COUNT(DISTINCT IF ${Calculation_1387953144766033923}=TRUE THEN ${Customer ID} END), 0) ;;
  }
  measure: upgrade_current {
    label: "Upgrade current"
    type: number
    sql: AVG({FIXED ${Cohort},${Product},${Region},${Channel},${Campaign}:AVG(IF ${Campaign Date}>=${Parameters}.${Parameter 1} AND ${Campaign Date}<=${Parameters}.${Start Date} THEN ${Upgrade} END)}) ;;
  }
  measure: unqualified_leads_current {
    label: "Unqualified Leads current"
    type: number
    sql: COUNT(IF ${Calculation_1387953144766033923}=TRUE AND SQL ='N' THEN ${Customer ID} END) ;;
  }
  dimension: compare {
    label: "Compare"
    type: string
    sql: CASE ${Calculation_2291487811258753026} WHEN ${Region} THEN ${Region} WHEN ${Cohort} THEN ${Cohort} END ;;
  }
  measure: spend_demo {
    label: "spend demo"
    type: number
    sql: {FIXED ${Cohort},${Product},${Region},${Channel},${Campaign}:AVG(IF ${Campaign Date}>=${Parameters}.${Parameter 1} AND ${Campaign Date}<=${Parameters}.${Start Date} THEN ${Spend} END)} ;;
  }
  measure: leads_generated {
    label: "Leads Generated"
    type: number
    sql: COUNT(IF ${Lead Generated} = 'Y' THEN ${Customer ID} END) ;;
  }
  measure: churn_prev {
    label: "Churn prev"
    type: number
    sql: AVG({FIXED ${Cohort},${Product},${Region},${Channel},${Campaign}:AVG(IF ${Campaign Date}>=${Parameters}.${Parameter 6} AND ${Campaign Date}<=${Parameters}.${Parameter 7} THEN ${Churn} END)}) ;;
  }
  measure: upgrade_prev {
    label: "Upgrade prev"
    type: number
    sql: AVG({FIXED ${Cohort},${Product},${Region},${Channel},${Campaign}:AVG(IF ${Campaign Date}>=${Parameters}.${Parameter 6} AND ${Campaign Date}<=${Parameters}.${Parameter 7} THEN ${Upgrade} END)}) ;;
  }
  measure: cost_prev {
    label: "Cost prev"
    type: number
    sql: {FIXED ${Cohort},${Product},${Region},${Channel},${Campaign}:AVG(IF ${Campaign Date}>=${Parameters}.${Parameter 6} AND ${Campaign Date}<=${Parameters}.${Parameter 7} THEN ${Spend} END)} ;;
  }
  measure: days_in_funnel_lead_prev {
    label: "Days in Funnel Lead prev"
    type: number
    sql: CASE WHEN ${Cp Flag}=TRUE THEN (DATEDIFF('day',${Impression Date},${MQL Date})) END ;;
  }
  measure: days_in_funnel_mql_current {
    label: "Days in Funnel MQL current"
    type: number
    sql: CASE WHEN ${Calculation_1387953144766033923}=TRUE THEN (DATEDIFF('day',${MQL Date},${SQL Date})) END ;;
  }
  measure: days_in_funnel_mql_prev {
    label: "Days in Funnel MQL prev"
    type: number
    sql: CASE WHEN ${Cp Flag}=TRUE THEN (DATEDIFF('day',${MQL Date},${SQL Date})) END ;;
  }
  measure: days_in_funnel_sql_current {
    label: "Days in Funnel SQL current"
    type: number
    sql: CASE WHEN ${Calculation_1387953144766033923}=TRUE THEN (DATEDIFF('day',${SQL Date},${Deal Close Date})) END ;;
  }
  measure: days_in_funnel_sql_prev {
    label: "Days in Funnel SQL prev"
    type: number
    sql: CASE WHEN ${Cp Flag}=TRUE THEN (DATEDIFF('day',${SQL Date},${Deal Close Date})) END ;;
  }
  measure: days_in_funnel_lead_current {
    label: "Days in Funnel Lead current"
    type: number
    sql: CASE WHEN ${Calculation_1387953144766033923}=TRUE THEN (DATEDIFF('day',${Impression Date},${MQL Date})) END ;;
  }
  measure: deal_amount_prev {
    label: "Deal Amount prev"
    type: number
    sql: CASE WHEN ${Deal Closed}='Y' AND ${Cp Flag}=TRUE THEN ${Deal Amount} END ;;
  }
  measure: deals_closed_prev {
    label: "Deals closed prev"
    type: number
    sql: COUNT(IF ${Deal Closed}='Y' AND ${Cp Flag}=TRUE THEN ${Customer ID} END) ;;
  }
  measure: sql_count {
    label: "SQL Count"
    type: number
    sql: COUNT(IF ${SQL}='Y' THEN ${Customer ID} END) ;;
  }
  measure: mql_prev {
    label: "MQL prev"
    type: number
    sql: COUNT(IF ${MQL}='Y' AND ${Cp Flag}=TRUE THEN ${Customer ID} END) ;;
  }
  measure: sql {
    label: "SQL "
    type: number
    sql: COUNT(IF ${SQL}='Y' AND ${Calculation_1387953144766033923}=TRUE THEN ${Customer ID} END) ;;
  }
  measure: sql_prev {
    label: "SQL prev"
    type: number
    sql: COUNT(IF ${SQL}='Y' AND ${Cp Flag}=TRUE THEN ${Customer ID} END) ;;
  }
  measure: open_deals_prev {
    label: "Open deals prev"
    type: number
    sql: COUNT(IF ${Cp Flag}=TRUE THEN ${Customer ID} END)- COUNT(IF ${Deal Closed} IN ('Y','N') AND ${Cp Flag}=TRUE THEN ${Customer ID} END) ;;
  }
  measure: pages_visit_prev {
    label: "Pages/visit prev"
    type: number
    sql: SUM(IF ${Cp Flag} = TRUE THEN ${Pages Visited} END) / NULLIF(SUM(IF ${Cp Flag}=TRUE THEN ${Click} END), 0) ;;
  }
  measure: churn_current {
    label: "Churn current"
    type: number
    sql: AVG({FIXED ${Cohort},${Product},${Region},${Channel},${Campaign}:AVG(IF ${Campaign Date}>=${Parameters}.${Parameter 1} AND ${Campaign Date}<=${Parameters}.${Start Date} THEN ${Churn} END)}) ;;
  }
  measure: unqualified_leads_prev {
    label: "Unqualified Leads prev"
    type: number
    sql: COUNT(IF ${Cp Flag}=TRUE AND SQL ='N' THEN ${Customer ID} END) ;;
  }
}