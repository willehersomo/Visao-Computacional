import numpy as np # as imagens são lidas como numpy arrays
from matplotlib import pyplot as plt # é preciso chamar os submódulos
import matplotlib as mpl
from skimage import io, filters
from skimage.filters.rank import mean, median
from scipy.ndimage import zoom
import os
import scipy.ndimage as ndi
from skimage.morphology import disk, ball, square

# %% INTRODUÇÃO

# %%% Aproximação de uma onda quadrada por Fourier


# Parâmetros do sinal
L = np.pi                      # Período da função
x = np.linspace(-L, L, 1000)   # Domínio (mil pontos igualmente espaçados)

# Função onda quadrada ideal para comparação

# A função sign(sin(x)) gera uma onda quadrada:
#  +1 quando sin(x) > 0
#  -1 quando sin(x) < 0

def square_wave(x):
    return np.sign(np.sin(x))         # Onda quadrada de amplitude ±1

""" Se sin(x) > 0, resultado = +1
Se sin(x) < 0, resultado = −1
Se sin(x) = 0, resultado = 0 """


# Lista de número de termos (harmônicos ímpares) usados
num_terms_list = [1, 3, 5, 10]

plt.figure(figsize=(8, 5))


# Loop principal: calcula a série de Fourier
# para cada número de termos

# Geração de uma figura para cada número de termos
for N in num_terms_list:
    
    # Inicializa o vetor y com zeros
    # Ele armazenará a aproximação da onda quadrada

    y = np.zeros_like(x)

    # Construção da série de Fourier (somente termos ímpares)
    for n in range(1, 2*N, 2):
        # Soma cada termo da série:
        # (1/n) * sin(n*x)
        y += (1 / n) * np.sin(n * x)

    # Multiplicação pelo fator da série de Fourier
    y = (4 / np.pi) * y

    # Plot
    plt.plot(x, y, linewidth=2, label=f'Fourier N={N}')

# Onda quadrada ideal
plt.plot(x, square_wave(x), 'r--', linewidth=1.5, label='Onda quadrada ideal')

plt.xlabel('x')
plt.ylabel('f(x)')
plt.grid(True)
plt.axis([-np.pi, np.pi, -1.5, 1.5])
plt.legend()
plt.show()



fs = 100            # Frequência de amostragem (Hz)
f0 = 5              # Frequência fundamental do sinal (Hz)

# Número de amostras correspondente a dois períodos do sinal fundamental
# Período fundamental T0 = 1 / f0
# Número de amostras por período = fs / f0
# Para dois períodos: N = 2 * fs / f0
N = int(2 * fs / f0)

# Vetor de índice discreto (tempo discreto)
n = np.arange(N)

# Frequência angular fundamental (rad/amostra)
# ω = 2πf0 / fs
omega = 2 * np.pi * f0 / fs

img = io.imread('img.jpg', as_gray=True)
# Harmônicos da série de Fourier

# 1º harmônico (frequência fundamental)
# Representa a componente senoidal básica do sinal
s1 = np.sin(omega * n)

# 3º harmônico
# Frequência três vezes maior, com amplitude reduzida (1/3)
s3 = (1 / 3) * np.sin(3 * omega * n)

# Aproximação da onda quadrada
# A série de Fourier da onda quadrada inclui apenas harmônicos ímpares
# e é multiplicada por um fator de normalização 4/pi
square_approx = (4 / np.pi) * (s1 + s3)

# Plotagem dos sinais

plt.figure(figsize=(8, 6))

# 1º harmônico
plt.subplot(3, 1, 1)
plt.stem(n, s1)
plt.grid(True)

# 3º harmônico
plt.subplot(3, 1, 2)
plt.stem(n, s3)
plt.grid(True)

# Soma dos harmônicos — aproximação da onda quadrada
plt.subplot(3, 1, 3)
plt.stem(n, square_approx)
plt.grid(True)

plt.tight_layout()
plt.show()


a = np.zeros((256, 256))

# Definindo uma região retangular com valor 1
a[97:158, 117:138] = 1

# Mostrando a imagem original
plt.figure()
plt.imshow(a, cmap='gray')
plt.title("Imagem no domínio espacial")
plt.axis('off')
plt.show()


a2 = np.fft.fft2(a)

# Centraliza o espectro de frequência (baixas frequências no centro)
a2 = np.fft.fftshift(a2)

# Escala logarítmica para melhor visualização
visual = 25 * np.log(1 + np.abs(a2))

# Exibe o espectro de Fourier
plt.figure()
plt.imshow(visual, cmap='gray')
plt.title("Espectro de Fourier (escala log)")
plt.axis('off')
plt.show()

a = np.zeros((256, 256))
a[38:98,58:78] = 1

plt.figure()
plt.imshow(a, cmap='gray')
plt.title("Imagem no domínio espacial")
plt.axis('off')
plt.show()

a2 = np.fft.fft2(a)
a2 = np.fft.fftshift(a2)
visual = 25 * np.log(1 + np.abs(a2))

plt.figure()
plt.imshow(visual, cmap='gray')
plt.title("Espectro de Fourier (escala log)")
plt.axis('off')
plt.show()

# Barra horizontal

a = np.zeros((256, 256))
a[118:138,98:158] = 1

plt.figure()
plt.imshow(a, cmap='gray')
plt.title("Imagem no domínio espacial")
plt.axis('off')
plt.show()

a2 = np.fft.fft2(a)
a2 = np.fft.fftshift(a2)
visual = 25 * np.log(1 + np.abs(a2))

plt.figure()
plt.imshow(visual, cmap='gray')
plt.title("Espectro de Fourier (escala log)")
plt.axis('off')
plt.show()

# Barra inclinada

x, y = np.meshgrid(np.arange(1, 257), np.arange(1, 257))

b = ((x + y < 269) & (x + y > 242) & (x - y > -47) & (x - y < 53))

# Converte booleano para inteiro (0 e 1)
b = b.astype(float)

plt.figure()
plt.imshow(b, cmap='gray')
plt.title("Imagem binária no domínio espacial")
plt.axis('off')
plt.show()

b2 = np.fft.fft2(b)
b2 = np.fft.fftshift(b2)

visual = 20 * np.log(1 + np.abs(b2))

plt.figure()
plt.imshow(visual, cmap='gray')
plt.title("Espectro de Fourier (escala log)")
plt.axis('off')
plt.show()


# plotando um filtro passa-baixa ideal
img_f = np.fft.fftshift(np.fft.fft2(img))

visual = 20 * np.log(1 + np.abs(img_f))

plt.figure()
plt.imshow(visual, cmap='gray')
plt.title("Espectro de Fourier (escala log)")
plt.axis('off')
plt.show()


def hideal(shape, r):
    R, C = shape
    y = np.zeros((R, C), dtype=float)

    for i in range(R):
        for j in range(C):
            if (i - R / 2) ** 2 + (j - C / 2) ** 2 <= r**2:
                y[i, j] = 1
    return y


def hhigh(shape, r):
    return 1 - hideal(shape, r)


radii = [15, 10, 5]  # raios usados para comparação

fig, axes = plt.subplots(1, len(radii) + 2, figsize=(4 * (len(radii) + 2), 4))
axes[0].imshow(img, cmap='gray')
axes[0].set_title('Original')
axes[0].axis('off')

for ax, r in zip(axes[1:1 + len(radii)], radii):
    h_ideal = hideal(img_f.shape, r)
    filt_ideal = img_f * h_ideal

    filt_ideal_r = np.abs(np.fft.ifft2(np.fft.fftshift(filt_ideal)))
    filt_ideal_r = np.clip(filt_ideal_r, 0, 255).astype(np.uint8)

    ax.imshow(filt_ideal_r, cmap='gray')
    ax.set_title(f'Passa-baixa, raio = {r}')
    ax.axis('off')

for ax, r in zip(axes[1 + len(radii):], radii):
    h_high = hhigh(img_f.shape, r)
    filt_high = img_f * h_high

    filt_high_r = np.abs(np.fft.ifft2(np.fft.fftshift(filt_high)))
    filt_high_r = np.clip(filt_high_r, 0, 255).astype(np.uint8)

    ax.imshow(filt_high_r, cmap='gray')
    ax.set_title(f'Passa-altas, raio = {r}')
    ax.axis('off')

plt.tight_layout()
plt.show()


def hbutter(shape, D0, n=2):
    R, C = shape
    y = np.zeros((R, C), dtype=float)

    for i in range(R):
        for j in range(C):
            d = np.sqrt((i - R / 2) ** 2 + (j - C / 2) ** 2)
            y[i, j] = 1 / (1 + (d / D0) ** (2 * n))
    return y


def hbutter_high(shape, D0, n=2):
    return 1 - hbutter(shape, D0, n)


cutoffs = [15, 10, 5]  # valores de corte para comparação

fig, axes = plt.subplots(1, len(cutoffs) + 2, figsize=(4 * (len(cutoffs) + 2), 4))
axes[0].imshow(img, cmap='gray')
axes[0].set_title('Original')
axes[0].axis('off')

for ax, D0 in zip(axes[1:1 + len(cutoffs)], cutoffs):
    h_butter = hbutter(img_f.shape, D0)
    filt_butter = img_f * h_butter

    filt_butter_r = np.abs(np.fft.ifft2(np.fft.fftshift(filt_butter)))
    filt_butter_r = np.clip(filt_butter_r, 0, 255).astype(np.uint8)

    ax.imshow(filt_butter_r, cmap='gray')
    ax.set_title(f'Butterworth PB, D0 = {D0}')
    ax.axis('off')

for ax, D0 in zip(axes[1 + len(cutoffs):], cutoffs):
    h_butter_high = hbutter_high(img_f.shape, D0)
    filt_butter_high = img_f * h_butter_high

    filt_butter_high_r = np.abs(np.fft.ifft2(np.fft.fftshift(filt_butter_high)))
    filt_butter_high_r = np.clip(filt_butter_high_r, 0, 255).astype(np.uint8)

    ax.imshow(filt_butter_high_r, cmap='gray')
    ax.set_title(f'Butterworth PA, D0 = {D0}')
    ax.axis('off')

plt.tight_layout()
plt.show()


def hgauss(shape, sigma):
    R, C = shape
    y = np.zeros((R, C), dtype=float)

    for i in range(R):
        for j in range(C):
            d = np.sqrt((i - R / 2) ** 2 + (j - C / 2) ** 2)
            y[i, j] = np.exp(-(d ** 2) / (2 * sigma ** 2))
    return y


def hgauss_high(shape, sigma):
    return 1 - hgauss(shape, sigma)


sigmas = [15, 10, 5]

fig, axes = plt.subplots(1, len(sigmas) + 2, figsize=(4 * (len(sigmas) + 2), 4))
axes[0].imshow(img, cmap='gray')
axes[0].set_title('Original')
axes[0].axis('off')

for ax, sigma in zip(axes[1:1 + len(sigmas)], sigmas):
    h_gauss = hgauss(img_f.shape, sigma)
    filt_gauss = img_f * h_gauss

    filt_gauss_r = np.abs(np.fft.ifft2(np.fft.fftshift(filt_gauss)))
    filt_gauss_r = np.clip(filt_gauss_r, 0, 255).astype(np.uint8)

    ax.imshow(filt_gauss_r, cmap='gray')
    ax.set_title(f'Gaussiano PB, sigma = {sigma}')
    ax.axis('off')

for ax, sigma in zip(axes[1 + len(sigmas):], sigmas):
    h_gauss_high = hgauss_high(img_f.shape, sigma)
    filt_gauss_high = img_f * h_gauss_high

    filt_gauss_high_r = np.abs(np.fft.ifft2(np.fft.fftshift(filt_gauss_high)))
    filt_gauss_high_r = np.clip(filt_gauss_high_r, 0, 255).astype(np.uint8)

    ax.imshow(filt_gauss_high_r, cmap='gray')
    ax.set_title(f'Gaussiano PA, sigma = {sigma}')
    ax.axis('off')

plt.tight_layout()
plt.show()


