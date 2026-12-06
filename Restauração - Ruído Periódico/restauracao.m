I = imread('palhaço.bmp');

if ndims(I) == 3
    I = rgb2gray(I);
end

I = im2double(I);        
F = fft2(I);
Fshift = fftshift(F);
Espectro = log(1 + abs(Fshift));

maxE = max(Espectro(:));
limiar = 0.6 * maxE;
picos = Espectro > limiar;

picos = bwareaopen(picos, 2);
numPicos = bwconncomp(picos).NumObjects;

[m, n] = size(I);
centro = round([m, n] / 2);

H = ones(m, n);

[rr, cc] = ndgrid(1:m, 1:n);
distCentro = sqrt((rr - centro(1)).^2 + (cc - centro(2)).^2);
raioPreservar = 10;
H(distCentro <= raioPreservar) = 1;   

ccProps = bwconncomp(picos);
labels = labelmatrix(ccProps);

for k = 1:ccProps.NumObjects
    mask = labels == k;
    se = strel('disk', 5);
    maskDil = imdilate(mask, se);
    H(maskDil) = 0;
end

H(distCentro <= raioPreservar) = 1;

Fshift_filt = Fshift .* H;

Fshift_filt(H == 0) = 0;

F_filt = ifftshift(Fshift_filt);
I_rec = real(ifft2(F_filt));

I_rec = mat2gray(I_rec);

% Exibição
figure('Name','Analise de Ruido Periodico','NumberTitle','off');
subplot(2,2,1), imshow(I), title('Imagem Original (grayscale)');
subplot(2, 2, 2), imshow(picos), title('Picos');
subplot(2,2,3), imshow(I_rec), title('Imagem filtrada (ruido periodico removido)');
