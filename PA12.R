# PA12
# Juwan Burden
# 11/29/26
# R script for graphing fuel efficiency based on engine displacement

# Loading Required Packages
library(ggplot2)

# Create the line plot using the built-in mtcars dataset
fuel_plot <- ggplot(data = mtcars, aes(x = disp, y = mpg, group = factor(cyl), color = factor(cyl))) +
  # Add the line layer with adjusted transparency
  geom_line(alpha = 0.8, linewidth = 1) +
  # Add informative titles, axis labels, and caption
  labs(
    title = "Fuel Efficiency vs. Engine Displacement by Cylinder Count",
    subtitle = "Comparison of miles per gallon across engine sizes",
    x = "Engine Displacement",
    y = "Miles Per Gallon",
    caption = "Source: 1974 Motor Trend US magazine (mtcars dataset)"
  ) +
  # Customize the legend title and labels for the discrete cylinder variable
  scale_color_discrete(
    name = "Number of Cylinders",
    labels = c("4 Cylinders", "6 Cylinders", "8 Cylinders")
  ) +
  # Apply a clean, minimal base theme
  theme_minimal() +
  # Fine-tune legend placement and text formatting
  theme(
    legend.position = "bottom",
    plot.title = element_text(size = 14, face = "bold", hjust = 0),
    plot.subtitle = element_text(size = 11, color = "gray30", hjust = 0),
    axis.title = element_text(size = 10, face = "bold"),
    legend.title = element_text(size = 10, face = "bold"),
    legend.text = element_text(size = 9)
  )

# Display the plot
print(fuel_plot)

# Save the plot as a PNG file
ggsave(
  filename = "fuel_efficiency_plot.png",
  plot = fuel_plot,
  width = 8,
  height = 5,
  dpi = 300
)
