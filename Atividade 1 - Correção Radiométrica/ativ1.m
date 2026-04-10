arquivo = 'IMG_0080_5.tif';
img = imread(arquivo);

mrows = 960;
ncols = 1280;
ISO = 800;
Bits = 16;
gain = ISO / 100;
blackLevel = 4800;
exposureTime = 1/34; 

a1 = 0.00036494025950395686;
a2 = 8.8666518209275022e-08;
a3 = 1.4911493946260918e-05;

cx = 697.57412520205469; 
cy = 483.3379020042467;  

k0 = -0.00011488197737851787;
k1 = 1.183167572859751e-06;
k2 = -1.171867123703797e-08;
k3 = 3.3530562168475598e-11;
k4 = -4.1718260305381848e-14;
k5 = 1.8823938615703626e-17;

p = double(img) / (2^Bits);
p_BL = blackLevel / (2^Bits);

[X, Y] = meshgrid(1:ncols, 1:mrows);

r = sqrt((X - cx).^2 + (Y - cy).^2);

k = 1 + k0.*r + k1.*r.^2 + k2.*r.^3 + k3.*r.^4 + k4.*r.^5 + k5.*r.^6;
V = 1 ./ k;

I_cv = p .* V; 

denom = exposureTime + a2.*Y - a3.*exposureTime.*Y;

L = V .* (a1 / gain) .* ((p - p_BL) ./ denom);

L_min = min(L(:));
L_max = max(L(:));
L_scaled = uint8(255 * (L - L_min) / (L_max - L_min));

figure('Name', 'Trabalho Prático - Correção Radiométrica', 'Position', [100, 100, 1200, 400]);

subplot(1, 3, 1);
imshow(img, []);
title('Imagem Original');

subplot(1, 3, 2);
imshow(I_cv, []);
title('Correção Vignetting (I_{cv})');

subplot(1, 3, 3);
imshow(L_scaled);
title('Imagem de Radiância (L)');

saida = 'L_IMG_0080_5.tif';
imwrite(L_scaled, saida, 'Compression', 'none');
