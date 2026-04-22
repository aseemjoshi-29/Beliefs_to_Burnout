library(rempsyc); library(broom); library(flextable)
library(correlation)


#Mediation Table--------------------------------------------------------------


#creating table from the model
stats.table <- parameterEstimates(bootmodel, standardized = TRUE)


#Data selection for final output
stats.table <- stats.table[stats.table$op %in% c("~", ":="), ]


#Renaming table elements + formatting
stats.table <- stats.table |> 
  dplyr::select(lhs, rhs, est, se, pvalue, ci.lower, ci.upper) |> 
  mutate(
    `lhs` = case_when(
      `lhs` == "tmgs" ~ "Grit",
      `lhs` == "sfpq" ~ "Flow Proneness - Work",
      `lhs` == "mbiss" ~ "Burnout",
      `lhs` == "ind_fullchain" ~ "Full Chain Mediation",
      `lhs` == "ind_gms_flow" ~ "Chain 2",
      `lhs` == "ind_gms_grit" ~ "Chain 3",
      `lhs` == "total" ~ "Total Effects"
    ),
    `rhs` = case_when(
      `rhs` == "gms" ~ "Growth Mindset",
      `rhs` == "tmgs" ~ "Grit",
      `rhs` == "sfpq" ~ "Flow Proneness - Work",
      `rhs` == "a1*a2*a3" ~ "Mindset to Grit to Flow to Burnout",
      `rhs` == "b1*a3" ~ "Mindset-Flow-Burnout",
      `rhs` == "a1*b2" ~ "Mindset-Grit-Burnout",
      `rhs` == "c_prime+ind_fullchain+ind_gms_flow+ind_gms_grit" ~ "C' + Full Chain + Chain 2 + Chain 3"
    )
  )


#Renaming columns for final output
names(stats.table) <- c("Criterion", "Predictor", "Std Coefficients", "SE","pvalue",
                        "95% CI Lower", "95% CI Upper")


#Formatting extra elements as per APA guidelines
nice_tab <- nice_table(stats.table, 
                       title = "Table 1. Path Analysis and Mediation Results",
                       stars = TRUE,
                       note = "* p < .05, ** p < .01, *** p < .001",
                       spacing = 1.5
                      )

nice_tab <- bg(nice_tab, bg = "#F9F9F9", part = "all")



#Saving table to directory
save_as_image(nice_tab,
              path = "mediation_results.png")