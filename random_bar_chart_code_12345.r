# R script to create a bar chart
# Sample data
categories <- c("Product A", "Product B", "Product C", "Product D", "Product E")
values <- c(15, 24, 36, 42, 28)

# Create the bar chart
barplot(values,
        names.arg = categories,
        main = "Sales by Product",
        xlab = "Products",
        ylab = "Sales",
        col = "steelblue",
        border = "black")

# Optional: Save the chart as an image
# png("bar_chart.png", width = 800, height = 600)
# barplot(values,
#         names.arg = categories,
#         main = "Sales by Product",
#         xlab = "Products",
#         ylab = "Sales",
#         col = "steelblue",
#         border = "black")
# dev.off()