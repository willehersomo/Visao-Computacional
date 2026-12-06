# Visão Computacional

Atividades práticas da disciplina de **Visão Computacional**, feitas em **MATLAB** (também compatível com GNU Octave). Cada pasta traz o script, as imagens de entrada, as imagens geradas e o relatório em PDF.

| Atividade | Tema |
|-----------|------|
| [Atividade 1](Atividade%201%20-%20Corre%C3%A7%C3%A3o%20Radiom%C3%A9trica) | Correção radiométrica |
| [Atividade 2](Atividade%202%20-%20Suaviza%C3%A7%C3%A3o%20de%20Imagens) | Suavização de imagens |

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

## Como executar

Abra a pasta da atividade no MATLAB ou no Octave e rode o script:

```matlab
ativ1   % na pasta da Atividade 1
ativ2   % na pasta da Atividade 2
```
