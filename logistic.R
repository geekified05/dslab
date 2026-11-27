df <- read.csv("https://stats.oarc.ucla.edu/stat/data/binary.csv")

df$rank <- factor(df$rank)

model <- glm(admit ~ gre + gpa + rank,
             data = df, family = binomial)

print(summary(model))

new <- data.frame(gre = 650, gpa = 3.5, rank = "2")

prob <- predict(model, newdata = new, type = "response")

print(prob)
print(ifelse(prob >= 0.5, "Admitted", "Not admitted"))

print(1 - model$deviance / model$null.deviance)

print(anova(model, test = "Chisq"))





p <- predict(model, type = "response")

pred <- ifelse(p >= 0.5, 1, 0)

print(table(Actual = df$admit, Predicted = pred))

print(mean(pred == df$admit))