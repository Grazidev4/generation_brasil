# 🎬 Análise de Consumo — Plataforma de Streaming

## 📌 Sobre o Projeto

Este projeto consiste no desenvolvimento de um dashboard interativo no **Power BI Service**, realizado durante o bootcamp de Análise de Dados da **Generation Brasil**.

O objetivo é analisar o comportamento de consumo dos assinantes de uma plataforma de streaming, explorando indicadores relacionados ao volume de visualizações, duração das sessões e preferências dos usuários por planos de assinatura, dispositivos, gêneros e localização geográfica.

Além da construção dos indicadores estatísticos e das visualizações, desenvolvi uma identidade visual personalizada, inspirada no universo do cinema e do streaming, utilizando uma paleta de cores em roxo escuro, lilás e pink, acompanhada de elementos gráficos temáticos.

---

## 🎯 Objetivos do Projeto

- Analisar o comportamento de consumo dos assinantes.
- Identificar os dispositivos mais utilizados para acessar a plataforma.
- Comparar o tempo médio de consumo entre os planos de assinatura.
- Identificar os gêneros com maior volume de visualizações.
- Analisar a evolução mensal das visualizações.
- Utilizar métricas estatísticas para compreender a distribuição do tempo assistido.
- Desenvolver um dashboard interativo e visualmente intuitivo para apoiar a interpretação dos dados.

---

## 🛠️ Ferramentas e Tecnologias

| Ferramenta | Aplicação |
|---|---|
| **Power BI Service** | Desenvolvimento e publicação do dashboard |
| **DAX** | Construção de medidas e indicadores estatísticos |
| **Visualização de Dados** | Criação de gráficos, KPIs e filtros interativos |
| **Design de Dashboard** | Personalização do layout e identidade visual |

---

## 📊 Estrutura do Dashboard

O relatório foi desenvolvido em uma única página, organizada em três áreas principais:

**1. Painel Lateral — Filtros**

- Segmentação por Estado (UF).
- Filtro interativo que permite analisar os indicadores de acordo com a localização selecionada.

**2. Cartões de KPIs — Indicadores Principais**

- Total de Visualizações: **55 mil**
- Tempo Médio: **90,93 minutos**
- Mediana de Tempo: **88 minutos**
- Desvio Padrão: **35,26 minutos**

**3. Análises Visuais — Gráficos**

- Evolução Mensal de Visualizações.
- Visualizações por Dispositivo.
- Tempo Médio Assistido por Plano.
- Visualizações por Gênero.

---

## ❓ Perguntas de Negócio Respondidas

| Pergunta | Indicador ou Visualização |
|---|---|
| Qual o volume total de sessões registradas? | Total de Visualizações |
| Quanto tempo, em média, os usuários assistem? | Tempo Médio, Mediana e Desvio Padrão |
| Como as visualizações evoluíram ao longo do tempo? | Evolução Mensal de Visualizações |
| Quais dispositivos são mais utilizados? | Visualizações por Dispositivo |
| O plano de assinatura influencia no tempo assistido? | Tempo Médio Assistido por Plano |
| Quais gêneros atraem maior audiência? | Visualizações por Gênero |
| Como o consumo se comporta em cada estado? | Filtro interativo por Estado (UF) |

---

## 🧮 Métricas e Análises Estatísticas

Para proporcionar uma análise mais completa, o dashboard utiliza indicadores de volume, tendência central e dispersão.

| Métrica | Função | Resultado |
|---|---|---|
| **Total de Visualizações (COUNT)** | Contabiliza o volume de sessões registradas. | 55 mil |
| **Média (AVERAGE)** | Calcula a duração média das sessões. | 90,93 min |
| **Mediana (MEDIAN)** | Identifica o valor central da distribuição. | 88 min |
| **Desvio Padrão (STDEV.P / STDEV.S)** | Mede a dispersão dos tempos em relação à média. | 35,26 min |

**Interpretação estatística:**

A média de 90,93 minutos e a mediana de 88 minutos apresentam valores próximos, indicando pouca diferença entre as duas medidas de tendência central.

O desvio padrão de 35,26 minutos demonstra uma variação considerável na duração das sessões em relação à média.

---

## 💡 Principais Insights Encontrados

**📺 1. Preferência por Smart TV e Celular**

A Smart TV lidera o volume de visualizações, representando **39,99% (21,99 mil)** do total. Em seguida, aparece o Celular, com **30,01% (16,5 mil)**.

Juntos, esses dispositivos concentram aproximadamente **70% do consumo** da plataforma.

**📊 2. Engajamento semelhante entre os planos**

O tempo médio assistido apresenta pouca variação entre os planos:

- Premium: 91,15 minutos.
- Básico: 91,01 minutos.
- Padrão: 90,73 minutos.

Os resultados indicam um comportamento de consumo bastante semelhante entre os diferentes tipos de assinatura.

**🎭 3. Preferência por gêneros**

Drama e Ação aparecem entre os gêneros de maior audiência. O gênero Drama registra aproximadamente **10,68 mil visualizações**, enquanto Documentário apresenta o menor volume, com **4,11 mil visualizações**.

**📅 4. Evolução e sazonalidade mensal**

Entre janeiro de 2025 e julho de 2026, o volume mensal de visualizações oscila predominantemente entre **2.800 e 3.000 registros**, com quedas pontuais observadas em fevereiro de 2025 e fevereiro de 2026.

---

## 🎨 Identidade Visual e Personalização

O dashboard recebeu uma identidade visual própria, inspirada na estética de plataformas de streaming e no universo cinematográfico.

**Paleta de cores:**

- Roxo escuro: `#120c1c`
- Grafite: `#1c1e26`
- Lilás: `#c084fc`
- Pink: `#ec4899`

**Elementos visuais personalizados:**

- Fundo escuro com composição em tons de roxo e grafite.
- Ícones temáticos de cinema, como claquete, pipoca e rolo de filme.
- Ícones personalizados nos cartões de indicadores e gráficos.
- Organização visual voltada à clareza, hierarquia das informações e facilidade de leitura.

---

## 🖼️ Visualização do Dashboard

<img width="1249" height="701" alt="Captura de tela de 2026-12-15 19-55-09" src="https://github.com/user-attachments/assets/6e11061e-3b51-4ca8-b65f-65800ee85453" />

---

## 📈 Conclusão

O desenvolvimento deste dashboard permitiu explorar diferentes formas de analisar o comportamento dos consumidores de uma plataforma de streaming.

A combinação de indicadores estatísticos, filtros interativos e visualizações gráficas possibilitou identificar padrões de consumo, preferências por dispositivos e gêneros, além de comparar o engajamento entre os planos de assinatura.

O projeto também proporcionou a aplicação prática de conceitos de análise de dados, estatística descritiva, DAX e storytelling com dados, reforçando a importância de transformar informações em insights visuais e compreensíveis.

---

## 📝 Observações

Este projeto utiliza uma base de dados fictícia e foi desenvolvido exclusivamente para fins educacionais e de portfólio, como parte das atividades do bootcamp de Análise de Dados da Generation Brasil.
