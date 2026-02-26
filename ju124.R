bitcoin <- read.csv("C:/Users/EFG/Downloads/btc_mensal2.csv - Página1.csv")
head(bitcoin)
str(bitcoin)

#limpeza de dados 
#Converter caractere para numero
bitcoin$preco<- gsub("[^0-9]","",bitcoin$preco)

#Trocar virgula por ponto 
bitcoin$preco<- gsub(",",".", bitcoin$preco)

#converter para calculo em numero 
bitcoin$preco<- as.numeric (bitcoin$preco)

#3 Passo - maior ou menor preço 
#maior preço 
max(bitcoin$preco)
#menor preço 
min(bitcoin$preco)
#média de preço 
mean(bitcoin$preco) 

#4 passo - Gráfico de evolução do preço 
library(ggplot2)
  ggplot(bitcoin, aes(x=mes, y=preco, group=1))+ 
    geom_line(size=1.2)+ 
    geom_point(size=3)+ 
    labs(
      title = "Evolução do preço do Bitcoin", 
      x="mês",
      y="preço"
    )
  