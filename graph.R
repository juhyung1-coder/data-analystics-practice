# 필요한 패키지 불러오기
library(readxl)
library(dplyr)
library(ggplot2)

# 엑셀 파일 불러오기
df <- read_excel("dplyr_practice_1000.xlsx", sheet = "dplyr_practice")

# 부서별 평균 임금 계산
summary <- df %>%
  group_by(Department) %>%
  summarise(Average_Salary = mean(Salary, na.rm = TRUE)) %>%
  arrange(desc(Average_Salary))

# 무지개색 막대 그래프 그리기
ggplot(summary, aes(x = reorder(Department, -Average_Salary), y = Average_Salary, fill = Department)) +
  geom_bar(stat = "identity", color = "black") +
  scale_fill_manual(values = rainbow(length(unique(summary$Department)))) +
  geom_text(aes(label = round(Average_Salary, 0)), vjust = -0.5, size = 3.5) +
  labs(title = "Average Salary by Department",
       x = "Department",
       y = "Average Salary (CAD)") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

