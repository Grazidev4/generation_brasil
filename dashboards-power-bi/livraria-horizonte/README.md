# 📚 Livraria Horizonte — Análise do Catálogo de Livros

## 📌 Sobre o Projeto

Este projeto consiste no desenvolvimento de um dashboard interativo no **Power BI Service**, realizado durante o bootcamp de Análise de Dados da **Generation Brasil**.

O objetivo é analisar o catálogo de livros da **Livraria Horizonte**, explorando a precificação média dos títulos, o volume total do acervo, a classificação temporal das obras (recentes e clássicos) e a distribuição por gênero literário.

Além da construção das métricas, colunas calculadas e filtros visuais, desenvolvi uma identidade visual própria em tons de grafite e rosé/malva, acompanhada de elementos gráficos temáticos que remetem ao universo literário.

---

## 🎯 Objetivos do Projeto

- Monitorar o preço médio e a quantidade total de títulos disponíveis no catálogo.
- Consolidar informações de obra e autoria para facilitar a consulta na tabela gerencial.
- Classificar os livros entre publicações recentes e clássicos.
- Analisar a distribuição por gênero entre os títulos lançados após 2010.
- Identificar os livros com maior valor agregado (preço acima de R$ 15,00).
- Permitir a filtragem dinâmica do catálogo por gênero literário.

---

## 🛠️ Ferramentas e Tecnologias

| Ferramenta | Aplicação |
|---|---|
| **Power BI Service** | Desenvolvimento e publicação do dashboard |
| **DAX** | Criação de medidas, colunas calculadas e regras de categorização |
| **Filtros de Nível Visual** | Segmentação específica por ano de lançamento e faixa de preço |
| **Design de Dashboard** | Personalização do layout, ícones e identidade visual |

---

## 📊 Estrutura do Dashboard

O relatório foi desenvolvido em uma única página, organizada em três áreas principais:

**1. Painel Lateral — KPIs e Filtros**

- **Preço Médio:** R$ 23,64.
- **Total de Livros:** 20 títulos.
- **Segmentação por Gênero:** filtro interativo com os gêneros Adventure, Business, Education, Fantasy, Historical, Mystery, Science Fiction, Self-help, Technology e Thriller.

**2. Análises Superiores — Catálogo e Lançamentos Recentes**

- **Tabela Título e Autor / Categoria:** apresenta os livros combinando título e autor em uma única coluna, acompanhados da classificação entre Recente e Clássico.
- **Livros por Gêneros (Lançados depois de 2010):** gráfico de pizza que analisa a composição por gênero apenas para obras publicadas após 2010, totalizando 15 títulos.

**3. Análise Inferior — Precificação**

- **Preço por Título (Acima de R$ 15,00):** gráfico de colunas ordenado do maior para o menor preço, destacando os títulos acima de R$ 15,00.

---

## ❓ Perguntas de Negócio Respondidas

| Pergunta | Indicador ou Visualização |
|---|---|
| Qual é o preço médio dos livros e o tamanho do catálogo? | Cartões Preço Médio (R$ 23,64) e Total de Livros (20) |
| Como identificar rapidamente o autor e a classificação de cada obra? | Tabela Título e Autor com a coluna Categoria (Recente ou Clássico) |
| Quais gêneros predominam entre os livros lançados após 2010? | Gráfico de pizza Livros por Gêneros |
| Quais são os títulos mais caros do catálogo? | Gráfico de colunas Preço por Título (Acima de R$ 15,00) |
| Como o preço médio e o acervo variam em um gênero específico? | Filtro interativo Gênero na lateral esquerda |

---

## 🧮 Métricas e Regras Aplicadas

O dashboard utiliza medidas, colunas calculadas e filtros para organizar as informações do catálogo e facilitar a análise dos livros.

| Recurso / Métrica | Aplicação no Projeto | Resultado |
|---|---|---|
| **Preço Médio (AVERAGE)** | Calcula o valor médio dos livros cadastrados no catálogo. | R$ 23,64 |
| **Total de Livros (COUNT)** | Contabiliza a quantidade total de obras no acervo. | 20 títulos |
| **Concatenação (Título e Autor)** | Combina o nome do livro e do autor no formato "Título por Autor". | Coluna na tabela |
| **Categorização Temporal** | Classifica os livros em Recente ou Clássico com base no ano de publicação. | Coluna Categoria |
| **Filtros de Visuais** | Restringe o gráfico de pizza para obras após 2010 e o gráfico de colunas para preços acima de R$ 15,00. | Segmentação focada |

---

## 💡 Principais Insights Encontrados

**💻 1. Forte concentração em Tecnologia nos lançamentos pós-2010**

Entre os **15 livros lançados depois de 2010**, o gênero **Technology** lidera com **40% (6 títulos)**, seguido por **Business, Education e Science Fiction**, com **13,33% (2 títulos)** cada.

**💰 2. Títulos de Tecnologia e Negócios lideram o ticket do catálogo**

No ranking de preços acima de R$ 15,00, obras voltadas à área técnica e corporativa ocupam o topo, com destaque para:

- **AI Revolution:** R$ 40,00.
- **Advanced Analytics:** R$ 36,00.
- **Mystery at the Manor:** R$ 16,00.

**📚 3. Equilíbrio entre obras recentes e clássicas**

A categorização do acervo permite visualizar rapidamente o mix entre lançamentos recentes, majoritariamente ligados a dados, IA e programação, e títulos clássicos de ficção, fantasia e mistério.

---

## 🎨 Identidade Visual e Personalização

O dashboard recebeu uma identidade visual própria, criada para a marca fictícia **Livraria Horizonte**, com uma proposta visual inspirada no universo literário.

**Paleta de cores:**

- Grafite escuro: utilizado no fundo principal e nos cartões dos gráficos.
- Rosé / Malva: aplicado em barras, destaques, bordas e elementos gráficos.
- Branco e cinza-claro: utilizados nos cartões de KPIs e na tipografia para proporcionar contraste e legibilidade.

**Elementos visuais personalizados:**

- Cabeçalho ilustrado com logotipo próprio da Livraria Horizonte, livro aberto estilizado e estante de biblioteca ao fundo.
- Cartões de KPIs com moldura rosé e ícones temáticos de moedas e livros.
- Ícones personalizados nos cabeçalhos dos gráficos e no painel de filtros.

---

## 🖼️ Visualização do Dashboard

<img width="1453" height="817" alt="Captura de tela de 2026-12-15 20-15-11" src="https://github.com/user-attachments/assets/1672fd45-e4fd-4f7f-935e-6ae0f830d8e5" />


---

## 📈 Conclusão

O desenvolvimento deste dashboard permitiu explorar diferentes formas de analisar e organizar um catálogo de livros, utilizando indicadores de precificação, volume de títulos, classificação temporal e distribuição por gênero literário.

A análise possibilitou identificar a predominância do gênero Technology entre os lançamentos posteriores a 2010, destacar os títulos de maior valor e visualizar a composição do acervo entre obras recentes e clássicas.

O projeto também proporcionou a aplicação prática de conceitos de análise de dados, DAX, criação de colunas calculadas, filtros e visualização de informações, demonstrando como transformar dados de um catálogo em informações organizadas e relevantes para a gestão.

---

## 📝 Observações

Este projeto utiliza uma base de dados fictícia e foi desenvolvido exclusivamente para fins educacionais e de portfólio, como parte das atividades do bootcamp de Análise de Dados da Generation Brasil.
