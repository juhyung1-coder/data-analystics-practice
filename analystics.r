library(readxl)
library(dplyr)

# 엑셀 파일 불러오기
df <- read_excel("dplyr_practice_1000.xlsx", sheet = "dplyr_practice")

# 부서별 임금 요약
summary <- df %>%
  group_by(Department) %>%
  summarise(
    Employee_Count = n(),
    Average_Salary = mean(Salary, na.rm = TRUE),
    Minimum_Salary = min(Salary, na.rm = TRUE),
    Maximum_Salary = max(Salary, na.rm = TRUE)
  )

print(summary)

