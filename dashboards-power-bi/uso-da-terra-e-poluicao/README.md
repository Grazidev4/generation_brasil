# 🌿 Uso da Terra e Média de Poluição — Análise Ambiental

## 📌 Sobre o Projeto

Este projeto consiste no desenvolvimento de um dashboard interativo no **Power BI Service**, realizado durante o bootcamp de Análise de Dados da **Generation Brasil**.

O objetivo é analisar o impacto da ocupação do solo (**Agrícola, Floresta e Urbano**) sobre indicadores ambientais e aquáticos, investigando a ocorrência de eventos de poluição, os níveis de nutrientes (Nitrogênio e Fósforo), a turbidez da água em relação às chuvas e o reflexo desses fatores na densidade da população de peixes.

Além da construção das métricas e análises visuais, desenvolvi uma identidade visual limpa em tons de roxo-escuro, lilás e branco, estruturando um bloco executivo de insights dividido em três frentes de diagnóstico ambiental.

---

## 🎯 Objetivos do Projeto

- Monitorar o total de eventos de poluição, a média de pH da água e a densidade média da população de peixes.
- Analisar a relação entre o volume de chuvas e o nível de turbidez da água nos diferentes tipos de uso da terra.
- Comparar as concentrações médias de Nitrogênio e Fósforo entre áreas de Floresta, Agrícola e Urbana.
- Avaliar o impacto direto dos eventos de poluição sobre a fauna aquática (população de peixes).
- Sintetizar os principais achados analíticos em insights claros para apoiar decisões de controle ambiental.

---

## 🛠️ Ferramentas e Tecnologias

| Ferramenta | Aplicação |
|---|---|
| **Power BI Service** | Desenvolvimento e publicação do dashboard |
| **DAX** | Construção de medidas de soma e médias dos indicadores ambientais |
| **Visualização de Dados** | Criação de KPIs, gráfico de dispersão, colunas agrupadas e barras |
| **Storytelling com Dados** | Estruturação do painel de insights em três pilares de diagnóstico |

---

## 📊 Estrutura do Dashboard

O relatório foi desenvolvido em uma única página, organizada em quatro áreas principais:

**1. Painel Lateral — Filtros**

- Segmentação por **Uso da Terra** (*Agrícola, Floresta e Urbano*).
- Filtro interativo que recalcula todos os indicadores e gráficos de acordo com o tipo de solo selecionado.

**2. Cartões de KPIs — Indicadores Principais**

- **Total de Eventos de Poluição:** 27
- **Média de pH da Água:** 75,33 *(conforme registro da base)*
- **Média da População de Peixes:** 149,04

**3. Análises Visuais — Gráficos**

- **Relação entre Chuva e Turbidez por Uso da Terra:** gráfico de dispersão cruzando volume de chuva, índice de turbidez e tipo de ocupação do solo.
- **Média de Nitrogênio e Fósforo por Uso da Terra:** gráfico de colunas agrupadas comparando a concentração média dos dois nutrientes em cada ambiente.
- **Média da População de Peixes por Evento de Poluição:** gráfico de barras comparando a densidade de peixes em cenários sem evento (`0`) e com evento de poluição (`1`).

**4. Bloco Executivo — Insights**

- Quadro dividido em três colunas temáticas (**Nutrientes por Solo**, **Queda na Fauna** e **Turbidez e Chuva**), resumindo as evidências encontradas nos gráficos.

---

## ❓ Perguntas de Negócio Respondidas

| Pergunta | Indicador ou Visualização |
|---|---|
| Quantos eventos de poluição foram registrados no total? | Cartão **Total de Eventos de Poluição (27)** |
| Qual a média de pH e da população de peixes na base analisada? | Cartões **Média de pH da Água (75,33)** e **Média da População de Peixes (149,04)** |
| A chuva é o único fator que eleva a turbidez da água? | Gráfico de dispersão **Relação entre Chuva e Turbidez por Uso da Terra** |
| Qual tipo de uso da terra concentra maiores níveis de Nitrogênio e Fósforo? | Gráfico de colunas **Média de Nitrogênio e Fósforo por Uso da Terra** |
| Quanto a população de peixes cai quando ocorre um evento de poluição? | Gráfico de barras **Média da População de Peixes por Evento de Poluição** |
| Como os indicadores se comportam isoladamente em áreas agrícolas, urbanas ou de floresta? | Filtro interativo **Uso da Terra** na barra lateral |

---

## 🧮 Métricas e Análises Utilizadas

| Métrica | Função | Resultado |
|---|---|---|
| **Total de Eventos de Poluição (SUM)** | Soma o total de ocorrências de poluição registradas na base. | 27 |
| **Média de pH da Água (AVERAGE)** | Calcula o valor médio do indicador de pH registrado nos pontos analisados. | 75,33 |
| **Média da População de Peixes (AVERAGE)** | Calcula a densidade média de peixes por hectare. | 149,04 |
| **Média de Nitrogênio e Fósforo (AVERAGE)** | Compara a concentração média dos nutrientes por categoria de solo. | ~31 a ~77 |

---

## 💡 Principais Insights Encontrados

**🌱 1. Nutrientes por Solo (Concentração de Fósforo)**

O ambiente **Urbano** concentra a maior média de Fósforo (**~77**), seguido pelo ambiente **Agrícola** (**~64**), enquanto a área de **Floresta** apresenta os menores índices, evidenciando a necessidade de maior controle de efluentes urbanos e fertilizantes agrícolas.

**🐟 2. Queda na Fauna Aquática**

Nos **27 eventos de poluição** registrados (`1`), a densidade média de peixes cai drasticamente de **182** (cenário sem poluição `0`) para **118 por hectare** — uma redução de aproximadamente **35%** na população.

**🌧️ 3. Turbidez e Chuva (Peso da Ocupação do Solo)**

Os picos de turbidez (**acima de 120**) ocorrem mesmo em dias mais secos (baixo volume de chuva), indicando que o tipo de ocupação e manejo do solo influencia mais a turbidez da água do que a chuva isolada.

---

## 🎨 Identidade Visual e Personalização

O dashboard recebeu uma identidade visual própria em tons de roxo e lilás, priorizando o contraste e a leitura rápida dos indicadores ambientais:

**Paleta de cores:**

- Roxo profundo: `#2D1B4E` (barra lateral, títulos e barras de destaque).
- Lilás médio e suave: `#9353D3` e `#E9D8FD` (fundo em degradê, séries secundárias e cartões de insight).
- Branco: `#FFFFFF` (cartões de KPIs e fundos dos gráficos para máxima legibilidade).
- Pink / Magenta: `#D53F8C` (destaque categórico para áreas de Floresta no gráfico de dispersão).

**Elementos visuais personalizados:**

- Barra lateral roxa com ícone 3D de análise e funil de segmentação.
- Cartões de KPIs com ícones temáticos (alerta químico, gota de pH e gráfico com peixe).
- Bloco inferior estruturado com ícones ilustrativos para cada um dos três pilares de insight.

---

## 🖼️ Visualização do Dashboard

<img width="1389" height="778" alt="Captura de tela de 2026-12-15 20-19-18" src="https://github.com/user-attachments/assets/260fe2dc-6c21-4acf-bc45-e22460fc045d" />


---

## 📝 Observações

Este projeto utiliza uma base de dados fictícia e foi desenvolvido exclusivamente para fins educacionais e de portfólio, como parte das atividades do bootcamp de Análise de Dados da Generation Brasil.
