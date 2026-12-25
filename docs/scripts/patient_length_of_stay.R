# Synthetic Healthcare Analytics: Length of Stay Summary Script
# Uses only synthetic data (no PHI / real patient data)

summarize_los <- function(input_path = "data/synthetic_los.csv",
                          output_path = "output/los_summary.csv") {
  if (!file.exists(input_path)) {
    set.seed(400)
    df <- data.frame(
      patient_id = sprintf("SYN-%04d", 1:100),
      department = sample(c("Cardiology", "Orthopedics", "General"), 100, replace = TRUE),
      los_days = round(rgamma(100, shape = 2.2, scale = 2.0), 1)
    )
  } else {
    df <- read.csv(input_path, stringsAsFactors = FALSE)
  }

  summary_tbl <- aggregate(
    los_days ~ department,
    data = df,
    FUN = function(x) c(n = length(x), mean = round(mean(x), 2), median = round(median(x), 2))
  )

  dir.create(dirname(output_path), recursive = TRUE, showWarnings = FALSE)
  write.csv(summary_tbl, output_path, row.names = FALSE)
  return(summary_tbl)
}

if (sys.nframe() == 0) {
  print(summarize_los())
}
