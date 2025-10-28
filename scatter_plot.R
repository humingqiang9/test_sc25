#!/usr/bin/env Rscript

# Генерация случайных данных
set.seed(42)  # Для воспроизводимости
n <- 100
x <- rnorm(n)
y <- 2 * x + rnorm(n, sd = 0.5)  # Линейная зависимость с небольшим шумом

# Создание случайного имени файла для сохранения графика
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Построение диаграммы рассеяния
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X", 
     ylab = "Y", 
     pch = 19,  # Тип точки
     col = "blue"  # Цвет точек
)
abline(lm(y ~ x), col = "red")  # Линия регрессии
dev.off()  # Закрытие графического устройства

cat("График сохранен в файл:", random_name, "\n")