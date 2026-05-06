#1. Maak een kleine dataset (bijv. verkoopcijfers)
#2. Maak een histogram van de dataset
#3. Maak een boxplot van de dataset
#4. Maak een scatterplot van de dataset
#1. Maak een kleine dataset (bijv. verkoopcijfers)
verkoopcijfers <- c(100, 150, 200, 250,
                    300, 350, 400, 450, 500, 550)
#2. Maak een histogram van de dataset
hist(verkoopcijfers, main = "Histogram van Verkoopcijfers", xlab = "Verkoopcijfers", ylab = "Frequentie", col = "blue")

#3. Maak een boxplot van de dataset
boxplot(verkoopcijfers, main = "Boxplot van Verkoopcijfers", lab = "Verkoopcijfers", col = "orange")

#4. Maak een scatterplot van de dataset
# Voor een scatterplot hebben we twee variabelen nodig. Laten we een tweede dataset maken voor de maanden.
maanden <- 1:10
plot(maanden, verkoopcijfers, main = "Scatterplot van Verkoopcijfers per
 Maand", xlab = "Maanden", ylab = "Verkoopcijfers", col = "green", pch = 16)
  


      
