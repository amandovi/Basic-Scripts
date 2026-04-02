# Packages
suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
  library(tidyr)
  library(stringr)
  library(lubridate)
  library(patchwork)   # for multi-panel layouts
  library(scales)
})

# -------------------------------
# 0) Plotting Helpers
# -------------------------------

# Create output directory for figures
fig_dir <- "figs"
if (!dir.exists(fig_dir)) dir.create(fig_dir, recursive = TRUE)

# Unified save function
save_plot <- function(plot_obj, filename, width = 9, height = 6.5, dpi = 300) {
  ggsave(filename = file.path(fig_dir, filename),
         plot = plot_obj, width = width, height = height, dpi = dpi, bg = "white")
}

# Publication theme
theme_pub <- function(base_size = 11) {
  theme_minimal(base_size = base_size) +
    theme(
      text = element_text(color = "black"),
      panel.grid.major = element_line(color = "grey85", linewidth = 0.3),
      panel.grid.minor = element_line(color = "grey92", linewidth = 0.2),
      axis.title = element_text(face = "bold"),
      axis.text = element_text(color = "black"),
      plot.title = element_text(face = "bold", size = base_size + 1, hjust = 0),
      legend.position = "right",
      legend.title = element_text(face = "bold")
    )
}

# Compact point style for dense time series
pt_size <- 0.6
pt_alpha <- 0.6