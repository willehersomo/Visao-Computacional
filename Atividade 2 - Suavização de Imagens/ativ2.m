function out = filtro_media(img, k)
    kernel = zeros(k, k);
    
    peso = 1 / (k * k);
    
    for i = 1:k
        for j = 1:k
            kernel(i, j) = peso;
        end
    end
    
    out = aplicar_convolucao(img, kernel);
end



function out = filtro_gaussiana(img, k, sigma)
    kernel = zeros(k, k);
    centro = floor(k/2) + 1;
    soma = 0;
    
    for i = 1:k
        for j = 1:k
            x = i - centro;
            y = j - centro;
            kernel(i, j) = exp(-(x^2 + y^2) / (2 * sigma^2));
            soma = soma + kernel(i, j);
        end
    end
    
    kernel = kernel / soma;
    out = aplicar_convolucao(img, kernel);
end



function out = filtro_mediana(img, k)
    [linhas, colunas] = size(img);
    pad = floor(k/2);
    
    img_padded = zeros(linhas + 2*pad, colunas + 2*pad);
    img_padded(pad+1 : end-pad, pad+1 : end-pad) = img;
    
    out = zeros(linhas, colunas);
    
    for i = 1:linhas
        for j = 1:colunas
            vizinhanca = img_padded(i : i+k-1, j : j+k-1);
            
            vetor_ordenado = sort(vizinhanca(:));
            
            indice_meio = floor((k*k)/2) + 1;
            out(i, j) = vetor_ordenado(indice_meio);
        end
    end
end



function out = aplicar_convolucao(img, kernel)
    [linhas, colunas] = size(img);
    k = size(kernel, 1);
    pad = floor(k/2);
    
    img_padded = zeros(linhas + 2*pad, colunas + 2*pad);
    img_padded(pad+1 : end-pad, pad+1 : end-pad) = img;
    
    out = zeros(linhas, colunas);
    
    for i = 1:linhas
        for j = 1:colunas
            regiao = img_padded(i : i+k-1, j : j+k-1);
            
            out(i, j) = sum(sum(regiao .* kernel));
        end
    end
end



img_original = imread('m83.tif'); 

if size(img_original, 3) == 3
    img_original = rgb2gray(img_original);
end

img_double = double(img_original);

%alterar as variáveis conforme necessidade do usurio aqui
k = 5;       % Tamanho da máscara 
sigma = 1.5; % Desvio padrão filtro Gaussiano

if mod(k, 2) == 0
    k = k + 1;
end

disp('Processando Filtro de Média');
img_media = filtro_media(img_double, k);

disp('Processando Filtro de Mediana');
img_mediana = filtro_mediana(img_double, k);

disp('Processando Filtro Gaussiano');
img_gaussiana = filtro_gaussiana(img_double, k, sigma);

figure('Name', 'Trabalho Prático - Suavização Espacial', 'Position', [100, 100, 1000, 800]);

subplot(2, 2, 1);
imshow(uint8(img_double));
title('Imagem Original');

subplot(2, 2, 2);
imshow(uint8(img_media));
title(sprintf('Filtro de Média (%dx%d)', k, k));

subplot(2, 2, 3);
imshow(uint8(img_mediana));
title(sprintf('Filtro de Mediana (%dx%d)', k, k));

subplot(2, 2, 4);
imshow(uint8(img_gaussiana));
title(sprintf('Filtro Gaussiano (%dx%d, \\sigma=%.1f)', k, k, sigma));
