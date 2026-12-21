view: Sheet2 {
  sql_table_name: `Market Funnel Input Data Generator.Sheet2` ;;

  : Campaign_Date {
    label: ""
    type: string
    sql: ${TABLE}.`Campaign Date` ;;
  }
  : Cohort {
    label: ""
    type: string
    sql: ${TABLE}.Cohort ;;
  }
  : Product {
    label: ""
    type: string
    sql: ${TABLE}.Product ;;
  }
  : Channel {
    label: ""
    type: string
    sql: ${TABLE}.Channel ;;
  }
  : Region {
    label: ""
    type: string
    sql: ${TABLE}.Region ;;
  }
  : Campaign {
    label: ""
    type: string
    sql: ${TABLE}.Campaign ;;
  }
  : Spend {
    label: ""
    type: string
    sql: ${TABLE}.Spend ;;
  }
  : Goals_Completed {
    label: ""
    type: string
    sql: ${TABLE}.`Goals Completed` ;;
  }
  : Retention {
    label: ""
    type: string
    sql: ${TABLE}.Retention ;;
  }
  : Upgrade {
    label: ""
    type: string
    sql: ${TABLE}.Upgrade ;;
  }
  : Churn {
    label: ""
    type: string
    sql: ${TABLE}.Churn ;;
  }
  measure: goals_completed_current {
    label: "Goals Completed current"
    type: number
    sql: CASE WHEN ${Campaign Date}>=${Parameters}.${Parameter 1} AND ${Campaign Date}<=${Parameters}.${Start Date} THEN ${Goals Completed} END ;;
  }
}