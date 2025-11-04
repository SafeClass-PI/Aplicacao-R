dadoscpu_stressado <- c(
  34.3, 66.6, 53.3, 38.1, 47.6, 69.3, 29.1, 48.8, 66.2, 45.7, 47.0, 52.2, 67.7, 46.9, 48.8, 48.6,
  74.3, 74.1, 63.2, 56.4, 60.4, 67.5, 43.3, 64.2, 41.3, 47.3, 61.2, 38.7, 51.3, 44.5, 50.7, 26.6,
  35.7, 46.6, 61.6, 51.2, 52.9, 60.3, 44.9, 56.3, 45.4, 36.3, 49.1, 59.4, 56.6, 52.9, 76.2, 57.3,
  63.3, 75.2, 39.1, 42.5, 70.2, 45.4, 53.7, 63.9, 61.8, 70.2, 67.7, 63.6, 45.6, 61.3, 56.6, 39.8,
  67.6, 61.2, 52.2, 50.9, 41.4, 55.5, 59.3, 45.3, 64.9, 41.9, 26.8, 63.9, 49.2, 52.3, 45.2, 36.1,
  66.1, 46.3, 70.1, 61.7, 50.3, 42.4, 45.9, 41.4, 73.4, 54.8, 63.9, 41.4, 55.2, 64.6, 49.6, 63.6,
  42.9, 39.3, 57.5, 49.5, 60.0, 33.7, 60.3, 78.3, 52.6, 53.2, 55.3, 34.4, 58.4, 36.5, 48.9, 65.9,
  45.7, 59.0, 63.7, 56.2, 39.6, 50.5, 73.0, 33.2, 50.6, 47.7, 53.4, 61.3, 69.0, 50.6, 61.6, 59.2,
  59.1, 47.3, 42.7, 41.9, 45.2, 57.4, 61.2, 57.4, 47.3, 70.8, 67.8, 50.2, 45.3, 53.9, 66.2, 57.2,
  59.2, 51.6, 58.2, 68.6, 51.3, 54.6, 56.1, 56.2, 38.3, 34.2, 42.3, 54.6, 58.3, 47.3, 67.4, 52.0,
  54.7, 51.9, 53.9, 60.9, 60.2, 43.2, 67.7, 41.8, 52.2, 50.6, 41.6, 52.2, 45.5, 52.1, 57.6, 67.6,
  56.6, 47.2, 49.4, 54.5, 53.7, 67.3, 66.6, 50.1, 47.2, 28.3, 47.2, 42.3, 50.1, 57.2, 54.8, 52.6,
  55.3, 52.4, 55.3, 25.5, 50.6, 53.2, 50.2, 51.7, 60.9, 47.1, 74.2, 60.3, 52.9, 51.6, 52.9, 43.1,
  52.9, 56.3, 59.3, 59.3, 50.6, 38.2, 47.0, 69.0, 61.9, 56.2, 46.1, 52.9, 41.1, 47.2, 50.9, 50.1,
  63.4, 38.1, 44.7, 38.9, 41.0, 53.8, 36.7, 61.2, 50.7, 53.3, 57.4, 48.9, 63.9, 51.9, 59.2, 52.1

)

categoria <- ifelse(dadoscpu_stressado < limite_alertaa, "Normal",
                    ifelse(dadoscpu_stressado < limite_criticoo, "Alerta", "Crítico"))

 limite_alertaa <-quantile(dadoscpu_stressado, 0.50)
# alerta da cpu stressada. segundo quartil.
print(limite_alertaa)

limite_criticoo <-quantile(dadoscpu_stressado, 0.75)
# limite da cpu stressada. terceiro quartil.
print(limite_criticoo)











length(dadoscpu_stressado)
# total de dados é de 240



###############################################################################
###############################################################################
dadosdisco_estressado <- c(
  91.2, 96.6, 78.2, 88.9, 94.9, 79.5, 96.6, 69.3, 96.4, 96.0, 84.6, 91.6, 95.1, 80.3, 91.2, 66.9,
  96.2, 96.1, 86.7, 89.6, 86.3, 94.3, 85.2, 93.9, 98.5, 99.3, 95.3, 89.4, 96.1, 98.1, 90.3, 92.7,
  89.6, 91.5, 90.8, 97.2, 95.6, 92.3, 94.1, 98.6, 95.0, 91.9, 94.4, 92.1, 94.0, 91.2, 94.3, 93.6,
  91.3, 96.0, 94.4, 97.0, 93.2, 94.7, 93.7, 95.3, 93.2, 94.1, 95.1, 93.5, 95.7, 94.2, 94.6, 93.6,
  93.4, 94.9, 94.8, 93.1, 94.0, 93.9, 93.8, 93.7, 93.6, 93.5, 93.4, 93.3, 93.2, 93.1, 93.0, 92.9,
  92.8, 92.7, 92.6, 92.5, 92.4, 92.3, 92.2, 92.1, 92.0, 91.9, 91.8, 91.7, 91.6, 91.5, 91.4, 91.3,
  91.2, 91.1, 91.0, 90.9, 90.8, 90.7, 90.6, 90.5, 90.4, 90.3, 90.2, 90.1, 90.0, 89.9, 89.8, 89.7,
  89.6, 89.5, 89.4, 89.3, 89.2, 89.1, 89.0, 88.9, 88.8, 88.7, 88.6, 88.5, 88.4, 88.3, 88.2, 88.1,
  88.0, 87.9, 87.8, 87.7, 87.6, 87.5, 87.4, 87.3, 87.2, 87.1, 87.0, 86.9, 86.8, 86.7, 86.6, 86.5,
  86.4, 86.3, 86.2, 86.1, 86.0, 85.9, 85.8, 85.7, 85.6, 85.5, 85.4, 85.3, 85.2, 85.1, 85.0, 84.9,
  84.8, 84.7, 84.6, 84.5, 84.4, 84.3, 84.2, 84.1, 84.0, 83.9, 83.8, 83.7, 83.6, 83.5, 83.4, 83.3,
  83.2, 83.1, 83.0, 82.9, 82.8, 82.7, 82.6, 82.5, 82.4, 82.3, 82.2, 82.1, 82.0, 81.9, 81.8, 81.7,
  81.6, 81.5, 81.4, 81.3, 81.2, 81.1, 81.0, 80.9, 80.8, 80.7, 80.6, 80.5, 80.4, 80.3, 80.2, 80.1,
  80.0, 79.9, 79.8, 79.7, 79.6, 79.5, 79.4, 79.3, 79.2, 79.1, 79.0, 78.9, 78.8, 78.7, 78.6, 78.5,
  78.4, 78.3, 78.2, 78.1, 78.0, 77.9, 77.8, 77.7, 77.6, 77.5, 77.4, 77.3, 77.2, 77.1, 77.0, 76.9
)


length(dadosdisco_estressado)

# alerta da cpu stressada. segundo quartil.
limite_alerta <- quantile(dadosdisco_estressado, 0.50)
print(limite_alerta)
# limite da cpu stressada. terceiro quartil.
limite_critico <- quantile(dadosdisco_estressado, 0.75)
print(limite_critico)





categoria <- ifelse(dadosdisco_estressado < limite_alerta, "Normal",
                    ifelse(dadosdisco_estressado < limite_critico, "Alerta", "Crítico"))


############################################################################
############################################################################
#Memória RAM
uso_ram <- c(
  46.3, 44.8, 47.5, 49.1, 41.7, 45.9, 43.2, 46.8, 50.2, 44.1,
  60.5, 63.1, 68.4, 65.9, 70.2, 66.8, 63.7, 69.5, 64.8, 67.2,
  78.3, 80.7, 83.1, 85.5, 79.8, 81.4, 84.6, 77.9, 82.5, 79.3,
  88.2, 91.5, 93.8, 89.7, 94.1, 92.4, 90.8, 95.2, 91.9, 93.1,
  70.5, 68.9, 72.3, 74.1, 69.4, 71.7, 73.5, 70.8, 75.2, 68.6,
  46.8, 49.3, 51.0, 53.6, 48.2, 50.5, 47.9, 52.1, 49.7, 51.4,
  61.2, 64.8, 67.1, 65.3, 68.9, 70.1, 63.5, 66.2, 69.4, 67.8,
  79.1, 82.3, 80.8, 84.5, 81.7, 85.9, 79.5, 83.4, 86.1, 80.2,
  89.3, 92.7, 94.1, 91.5, 95.4, 93.8, 97.2, 90.9, 94.6, 96.3,
  72.4, 75.1, 70.9, 73.6, 77.2, 74.5, 76.3, 71.8, 73.9, 75.7,
  47.5, 50.8, 52.6, 48.9, 51.3, 53.5, 49.7, 50.9, 52.1, 47.8,
  61.7, 64.2, 66.4, 68.1, 70.7, 69.2, 67.9, 65.8, 68.6, 66.9,
  79.6, 81.3, 83.9, 82.1, 80.4, 85.2, 84.6, 82.7, 86.8, 88.1,
  90.4, 92.6, 91.2, 93.9, 95.5, 94.8, 96.3, 93.4, 91.7, 97.5,
  72.1, 70.5, 73.9, 75.8, 74.2, 71.6, 76.4, 72.9, 74.8, 70.7,
  45.9, 48.4, 47.2, 49.6, 50.1, 51.8, 48.7, 46.3, 52.4, 50.9,
  63.4, 66.7, 68.5, 70.3, 67.1, 69.9, 65.2, 68.8, 71.5, 66.4,
  80.5, 83.7, 82.9, 84.1, 81.8, 85.6, 87.2, 83.4, 86.9, 84.7,
  90.8, 92.3, 95.9, 94.5, 93.7, 96.2, 91.6, 97.8, 94.9, 95.3,
  73.5, 75.9, 77.3, 76.5, 72.6, 78.8, 74.4, 77.1, 75.6, 76.8,
  48.1, 50.4, 52.9, 49.5, 51.1, 53.8, 50.6, 49.9, 52.3, 48.7,
  62.5, 64.9, 66.8, 68.2, 67.5, 69.7, 65.1, 66.3, 70.5, 68.9,
  79.9, 82.2, 83.5, 81.1, 85.7, 80.6, 84.3, 86.4, 83.8, 87.5,
  91.2, 93.6, 92.4, 95.8, 94.1, 97.3, 96.1, 95.4, 98.2, 93.9
)
summary(uso_ram)

length(uso_ram)
# alerta da RAM stressada. segundo quartil.
limite_alertaRAM <- quantile(uso_ram, 0.50)
print(limite_alertaRAM)
# limite da RAM stressada. terceiro quartil.
limite_criticoRAM <- quantile(uso_ram, 0.75)
print(limite_criticoRAM)



categoria <- ifelse(uso_ram < limite_alertaRAM, "Normal",
                    ifelse(uso_ram < limite_criticoRAM, "Alerta", "Crítico"))

dados_limites <- data.frame(
  Componente = c("CPU", "CPU", "Disco", "Disco", "RAM", "RAM"),
  Tipo_Limite = c("Alerta", "Crítico", "Alerta", "Crítico", "Alerta", "Crítico"),
  Valor = c(limite_alertaa, limite_criticoo,
            limite_alerta, limite_critico,
            limite_alertaRAM, limite_criticoRAM)
)

print(dados_limites)

library(ggplot2)

histograma <- ggplot(dados_limites, aes(x = Componente, y = Valor, fill = Tipo_Limite)) +
  geom_bar(stat = "identity", position = "dodge", color = "black") +
  labs(
    title = "Comparação dos Limites de Alerta e Crítico dos Componentes",
    x = "Componente de Hardware",
    y = "Valor do Limite (%)"
  ) +
  scale_fill_manual(values = c("Alerta" = "orange", "Crítico" = "red")) +
  theme_minimal(base_size = 14)

print(histograma)

############################################################################
############################################################################
# Regressão linear
cpu <- c(limite_alertaa, limite_criticoo)
disco <- c(limite_alerta, limite_critico)
ram <- c(limite_alertaRAM, limite_criticoRAM)

#CPU X RAM
modelo_cpu_ram <- lm(ram ~ cpu)
summary(modelo_cpu_ram)

library(ggplot2)
ggplot(data.frame(cpu, ram), aes(x = cpu, y = ram)) +
  geom_point(size = 3, color = "steelblue") +
  geom_smooth(method = "lm", se = FALSE, color = "red", linewidth = 1) +
  labs(title = "Regressão Linear: Limites CPU x RAM",
       subtitle = paste("R² =", round(summary(modelo_cpu_ram)$r.squared, 3)),
       x = "Limites CPU",
       y = "Limites RAM") +
  theme_minimal()

#o gráfico mostra que conforme os limites críticos da CPU aumentam, os limites da RAM também sobem, indicando
#que os dois componentes têm comportamento semelhante de carga ou alerta.


#CPU x DISCO
modelo_cpu_disco <- lm(disco ~ cpu)
summary(modelo_cpu_disco)

ggplot(data.frame(cpu, disco), aes(x = cpu, y = disco)) +
  geom_point(size = 3, color = "orange") +
  geom_smooth(method = "lm", se = FALSE, color = "red", linewidth = 1) +
  labs(title = "Regressão Linear: Limites CPU x Disco",
       subtitle = paste("R² =", round(summary(modelo_cpu_disco)$r.squared, 3)),
       x = "Limites CPU",
       y = "Limites Disco") +
  theme_minimal()

# “O gráfico indica uma relação fraca entre os limites da CPU e do Disco, o que sugere que
# os dois componentes podem ter alertas configurados de forma independente.”

# DISCO X RAM
modelo_disco_ram <- lm(ram ~ disco)
summary(modelo_disco_ram)

ggplot(data.frame(disco, ram), aes(x = disco, y = ram)) +
  geom_point(size = 3, color = "green4") +
  geom_smooth(method = "lm", se = FALSE, color = "red", linewidth = 1) +
  labs(title = "Regressão Linear: Limites Disco x RAM",
       subtitle = paste("R² =", round(summary(modelo_disco_ram)$r.squared, 3)),
       x = "Limites Disco",
       y = "Limites RAM") +
  theme_minimal()


#“A regressão Disco × RAM mostra forte relação positiva:
# quando o Disco é mais exigido
# e seus limites aumentam, a RAM tende a seguir o mesmo comportamento.”

