# Calculate percentages for pie chart
impact_data <- data %>%
  count(`What type of impact have AI applications had on your learning process?`) %>%
  mutate(percentage = n / sum(n) * 100)

# Create pie chart with percentages
ggplot(impact_data, aes(x = "", y = n, fill = `What type of impact have AI applications had on your learning process?`)) +
  geom_bar(stat = "identity", width = 1) +
  coord_polar("y", start = 0) +
  geom_text(aes(label = paste0(round(percentage, 1), "%")), 
            position = position_stack(vjust = 0.5)) +
  labs(title = "Impact of AI Applications on Learning Process",
       fill = "Type of Impact") +
  scale_fill_manual(values = c("red", "green")) +
  theme_void() +
  theme(legend.position = "right")

