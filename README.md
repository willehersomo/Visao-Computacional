# Visão Computacional

Atividades e práticas da disciplina de **Visão Computacional**, feitas em **MATLAB** e, em alguns casos, em **Python**. Cada pasta traz o script e as imagens de entrada. Os trabalhos práticos também trazem as imagens geradas e o relatório em PDF.

| Pasta | Tema | Linguagem |
|-------|------|-----------|
| [Aula 05_03](Aula%2005_03%20-%20Composi%C3%A7%C3%A3o%20Colorida) | Composição colorida de bandas Landsat | MATLAB |
| [Atividade 1](Atividade%201%20-%20Corre%C3%A7%C3%A3o%20Radiom%C3%A9trica) | **Trabalho prático:** correção radiométrica | MATLAB |
| [Atividade 2](Atividade%202%20-%20Suaviza%C3%A7%C3%A3o%20de%20Imagens) | **Trabalho prático:** suavização de imagens | MATLAB |
| [Aula 23_04](Aula%2023_04%20-%20Detec%C3%A7%C3%A3o%20de%20Bordas) | Detecção de bordas (Prewitt e Laplaciano) | MATLAB |
| [Aula 30_04](Aula%2030_04%20-%20Binariza%C3%A7%C3%A3o) | Binarização local por Otsu | MATLAB |
| [Classificação: Paralelepípedo](Classifica%C3%A7%C3%A3o%20-%20Paralelep%C3%ADpedo) | Classificação supervisionada | MATLAB |
| [Classificação: K-médias](Classifica%C3%A7%C3%A3o%20-%20K-m%C3%A9dias) | Classificação não supervisionada | MATLAB + Python |
| [Fourier](Fourier) | Série e transformada de Fourier | Python |
| [Restauração: Ruído Periódico](Restaura%C3%A7%C3%A3o%20-%20Ru%C3%ADdo%20Peri%C3%B3dico) | Remoção de ruído periódico no domínio da frequência | MATLAB |

---

## Aula 05_03: composição colorida

Script: `aula_05_03.m`

Atividade em sala com as bandas 1, 2, 3, 4, 5 e 7 do sensor **Landsat ETM+**. Combina três bandas nos canais R, G e B para montar:
- a **composição em cor natural** (bandas 3-2-1);
- as **composições em falsa cor** com infravermelho (bandas 4-3-2 e 5-4-3), que realçam a vegetação e a umidade.

---

## Atividade 1: correção radiométrica

Script: `ativ1.m` · Relatório: `relatorio.pdf`

Converte uma imagem bruta de 16 bits (`IMG_0080_5.tif`, 1280 × 960) em uma **imagem de radiância**, usando os parâmetros de calibração da câmera:

1. **Normalização:** divide os valores dos pixels por 2¹⁶ e subtrai o *black level*, que é o nível de preto do sensor.
2. **Correção de vignetting:** calcula a distância `r` de cada pixel ao centro óptico `(cx, cy)` e aplica o polinômio de 6º grau `k(r)`. O fator de correção é `V = 1/k`, que compensa o escurecimento das bordas da imagem.
3. **Radiância:** aplica o modelo radiométrico com o ganho (ISO 800), o tempo de exposição e os coeficientes `a1`, `a2` e `a3`, que corrigem a dependência da linha `Y` (efeito do obturador).
4. **Saída:** reescala o resultado para 8 bits, salva como `L_IMG_0080_5.tif` e mostra lado a lado a imagem original, a imagem sem vignetting e a imagem de radiância.

| Original | Correção de vignetting | Radiância |
|:---:|:---:|:---:|
| ![](Atividade%201%20-%20Corre%C3%A7%C3%A3o%20Radiom%C3%A9trica/imagens%20geradas/imagem_original.png) | ![](Atividade%201%20-%20Corre%C3%A7%C3%A3o%20Radiom%C3%A9trica/imagens%20geradas/imagem_vignetting.png) | ![](Atividade%201%20-%20Corre%C3%A7%C3%A3o%20Radiom%C3%A9trica/imagens%20geradas/imagem_radiancia.png) |

---

## Atividade 2: suavização de imagens

Script: `ativ2.m` · Relatório: `relatorio.pdf`

Aplica três filtros de suavização espacial na imagem `m83.tif`. Todos foram **implementados manualmente**, sem usar as funções prontas de filtragem do MATLAB:

| Filtro | Como funciona |
|--------|---------------|
| **Média** | máscara k × k com todos os pesos iguais a 1/k² |
| **Mediana** | troca cada pixel pela mediana da vizinhança k × k (não linear, bom contra ruído impulsivo) |
| **Gaussiano** | máscara k × k com pesos `exp(-(x²+y²)/2σ²)`, normalizados para somar 1 |

A média e a gaussiana usam a função `aplicar_convolucao`, que aplica *zero padding* nas bordas. Os parâmetros podem ser ajustados no início do script: `k = 5` (tamanho da máscara, sempre ímpar) e `sigma = 1.5`.

| Original | Média | Mediana | Gaussiano |
|:---:|:---:|:---:|:---:|
| ![](Atividade%202%20-%20Suaviza%C3%A7%C3%A3o%20de%20Imagens/imagens%20geradas/img_original.png) | ![](Atividade%202%20-%20Suaviza%C3%A7%C3%A3o%20de%20Imagens/imagens%20geradas/img_media.png) | ![](Atividade%202%20-%20Suaviza%C3%A7%C3%A3o%20de%20Imagens/imagens%20geradas/img_mediana.png) | ![](Atividade%202%20-%20Suaviza%C3%A7%C3%A3o%20de%20Imagens/imagens%20geradas/img_gaussiana.png) |

---

## Aula 23_04: detecção de bordas

Script: `prewit.m` · Imagem: `sjaeroruido.tif` (foto aérea com ruído)

Aplica operadores de **realce de bordas**, reaproveitando a convolução manual da Atividade 2:
- **Prewitt** horizontal e vertical, combinados na **magnitude do gradiente**;
- **Prewitt diagonal**, nas duas diagonais;
- Prewitt aplicado **depois de uma suavização** (média 3 × 3 e gaussiana 5 × 5), para comparar o efeito do ruído;
- dois **filtros Laplacianos**, de segunda derivada;
- **realce *high boost***: subtrai da original uma versão borrada pela mediana (19 × 19) e soma essa máscara de volta à imagem.

---

## Aula 30_04: binarização

Script: `binarizacao.m` · Imagem: `imagem.jpeg`

Faz uma **binarização local pelo método de Otsu**: a imagem é dividida em 5 faixas horizontais, cada faixa recebe o seu próprio limiar (`graythresh`) e depois as faixas são juntadas de novo. Isso lida melhor com iluminação desigual do que um limiar único para a imagem inteira.

---

## Classificação: paralelepípedo

Script: `classificacao.m`

**Classificação supervisionada pelo método do paralelepípedo**, em um espaço de 2 bandas:
1. a partir de 10 amostras de treino de cada uma das 3 classes, calcula a caixa (mínimo e máximo em cada banda) de cada classe;
2. classifica 5 pixels desconhecidos de acordo com a caixa em que cada um cai;
3. gera um gráfico com as amostras, as caixas coloridas e os pixels classificados.

---

## Classificação: K-médias

Scripts: `media.m` (MATLAB) e `plotar.py` (Python)

**Classificação não supervisionada por K-médias**, com 9 padrões e 2 classes:
- `media.m` implementa o algoritmo: a partir das sementes iniciais `m1 = [2, 1]` e `m2 = [4, 2]`, atribui cada padrão ao centroide mais próximo (distância euclidiana), recalcula as médias e repete até convergir. A cada iteração, mostra as distâncias e as novas médias;
- `plotar.py` gera os gráficos de cada iteração, mostrando os centroides migrando.

| Iteração 1 | Iteração 2 | Iteração 3 | Iteração 4 |
|:---:|:---:|:---:|:---:|
| ![](Classifica%C3%A7%C3%A3o%20-%20K-m%C3%A9dias/iteracao1.png) | ![](Classifica%C3%A7%C3%A3o%20-%20K-m%C3%A9dias/iteracao2.png) | ![](Classifica%C3%A7%C3%A3o%20-%20K-m%C3%A9dias/iteracao3.png) | ![](Classifica%C3%A7%C3%A3o%20-%20K-m%C3%A9dias/iteracao4.png) |

---

## Fourier

Script: `06_11.py` · Imagem: `img.jpg`

Material de aula sobre o **domínio da frequência**:
- aproxima uma **onda quadrada pela série de Fourier**, com 1, 3, 5 e 10 harmônicos ímpares;
- mostra o 1º e o 3º harmônicos e a soma deles;
- calcula a **transformada de Fourier 2D** (`fft2` + `fftshift`) de imagens sintéticas e de uma foto, exibindo o espectro em escala logarítmica.

---

## Restauração: ruído periódico

Script: `restauracao.m` · Imagem: `palhaço.bmp`

Remove **ruído periódico** filtrando no domínio da frequência:
1. calcula a FFT da imagem e centraliza o espectro;
2. detecta os **picos de ruído** com um limiar de 60 % do máximo do espectro (em escala logarítmica);
3. monta uma máscara **rejeita-faixa (notch)**: zera uma vizinhança em disco em volta de cada pico e preserva um raio de 10 pixels no centro, que guarda as baixas frequências;
4. aplica a máscara e volta ao domínio espacial com a FFT inversa.

---

## Como executar

**MATLAB:** abra a pasta da atividade e rode o script pelo nome, por exemplo `ativ1` ou `restauracao`. Alguns scripts usam funções da **Image Processing Toolbox** (`imbinarize`, `graythresh`, `bwareaopen`, `strel`).

**Python:**

```bash
pip install numpy matplotlib scikit-image scipy
cd Fourier && python 06_11.py
cd "Classificação - K-médias" && python plotar.py
```
