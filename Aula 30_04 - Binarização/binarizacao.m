img = im2double(imread('imagem.jpeg'));
if size(img, 3) == 3
    img = rgb2gray(img);
end

[linhas, colunas] = size(img);
salto = floor(linhas / 5); 

fatia1 = img(1 : salto, :);
fatia2 = img(salto + 1 : 2 * salto, :);
fatia3 = img(2 * salto + 1 : 3 * salto, :);
fatia4 = img(3 * salto + 1 : 4 * salto, :);
fatia5 = img(4 * salto + 1 : end, :);

bin1 = imbinarize(fatia1, graythresh(fatia1));
bin2 = imbinarize(fatia2, graythresh(fatia2));
bin3 = imbinarize(fatia3, graythresh(fatia3));
bin4 = imbinarize(fatia4, graythresh(fatia4));
bin5 = imbinarize(fatia5, graythresh(fatia5));


img_final = [bin1; bin2; bin3; bin4; bin5]; 

figure;
imshow(img_final);
title('Binarização  (Otsu)');