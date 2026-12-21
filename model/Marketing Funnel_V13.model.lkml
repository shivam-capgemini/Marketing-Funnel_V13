
connection: "Market Funnel Input Data Generator"

include: "/views/*.view.lkml"
include: "/dashboards/*.dashboard"

explore: Sheet1 {
  join: Sheet2 {
    type: left_outer
    sql_on: ${Sheet1.=} = ${Sheet2.Cohort} ;;
    relationship: one_to_many
  }
}
