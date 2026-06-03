# 1. Data inladen
data <- read.csv(text = "brand,model,sales,engine
opel,cadet,5000000,ice
for,escort,4000000,ice
kia,ev6,100000,ev
vw,id3,80000,ev", strip.white = TRUE)

# Een unieke naam maken voor elke auto (merk + model) voor de grafiek
data$car <- paste(data$brand, data$model, sep = " ")

# 2. De Plot maken (Staafdiagram van de Sales)
# We gebruiken 'barplot', een standaard R functie die direct werkt
barplot(data$sales, 
        names.arg = data$car, 
        col = c("blue", "blue", "green", "green"), # Blauw voor ICE, groen voor EV
        main = "Autoverkoop per model",
        xlab = "Auto",
        ylab = "Verkopen (Sales)",
        las = 1, # Zorgt dat de getallen op de y-as horizontaal staan
        cex.names = 0.8) # Maakt de tekst van de namen iets kleiner zodat het past

# 3. Het Regressiemodel (Sales ~ Engine)
# Omdat je 'multiple regression' vroeg maar er één onafhankelijke variabele is, 
# is dit een simpele lineaire regressie. Wil je later meer variabelen? 
# Dan voeg je die toe met een plusje, bijv: sales ~ engine + brand
model <- lm(sales ~ engine, data = data)

# Toon de resultaten van het model
summary(model)
