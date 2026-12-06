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

img = im2double(imread('sjaeroruido.tif')); 

% filtros Prewitt (horiz/vert/diagonais)
prewit_x = [-1,-1,-1; 0, 0, 0; 1, 1, 1];
prewit_y = [-1, 0, 1; -1, 0, 1; -1, 0, 1];
prewit_diagonal_1 = [0, 1, 1;  -1, 0, 1; -1, -1, 0];
prewit_diagonal_2 = [-1, -1, 0; -1, 0, 1; 0, 1, 1];

% aplicar Prewitt diagonal
dg1 = aplicar_convolucao(img, prewit_diagonal_1);
dg2 = aplicar_convolucao(img, prewit_diagonal_2);
magnitude_diag1 = sqrt(dg1.^2);
magnitude_diag2 = sqrt(dg2.^2);

figure;
subplot(1,2,1), imshow(magnitude_diag1, []), title('Diagonal Prewitt 1');
subplot(1,2,2), imshow(magnitude_diag2, []), title('Diagonal Prewitt 2');

gx = aplicar_convolucao(img, prewit_x);
gy = aplicar_convolucao(img, prewit_y);
magnitude = sqrt(gx.^2 + gy.^2);

figure;
subplot(2,3,1), imshow(magnitude, []), title('Prewitt Magnitude');
subplot(2,3,2), imshow(img, []), title('Original');

h_mean = fspecial('average', 3);      
h_gauss = fspecial('gaussian', [5 5], 1); 

img_mean = aplicar_convolucao(img, h_mean);
img_gauss = aplicar_convolucao(img, h_gauss);

gx_mean = aplicar_convolucao(img_mean, prewit_x);
gy_mean = aplicar_convolucao(img_mean, prewit_y);
mag_mean = sqrt(gx_mean.^2 + gy_mean.^2);

gx_gauss = aplicar_convolucao(img_gauss, prewit_x);
gy_gauss = aplicar_convolucao(img_gauss, prewit_y);
mag_gauss = sqrt(gx_gauss.^2 + gy_gauss.^2);

laplaciano_a = [0, -1, 0; -1, 4, -1; 0, -1, 0];
laplaciano_b = [0, -1, 0; -1, 5, -1; 0, -1, 0];

lap_a = aplicar_convolucao(img, laplaciano_a);
lap_b = aplicar_convolucao(img, laplaciano_b);

magnitude_a = abs(lap_a);
magnitude_b = abs(lap_b); 

figure;
subplot(1,3,1), imshow(img, []), title('Imagem Original');
subplot(1,3,2), imshow(magnitude_a, []), title('Filtro Laplaciano A');
subplot(1,3,3), imshow(magnitude_b, []), title('Filtro Laplaciano B ');

img_borrada = filtro_mediana(img, 19); 

mascara = img - img_borrada;

k = 1;
img_nitida = img + (k * mascara);

figure;
subplot(1,3,1), imshow(img, []), title('1. Original');
subplot(1,3,2), imshow(mascara, []), title('2. Máscara (Mediana)');
subplot(1,3,3), imshow(img_nitida, []), title('3. Imagem High Boost');