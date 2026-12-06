% Atividade em sala
% R G B -> Comp. Natural
% BGR -> Comp falsa cor (infravermelho)
% Deve-se ler cada uma delas

B1 = imread("Banda_ETM+1.tif");
B2 = imread("Banda_ETM+2.tif");
B3 = imread("Banda_ETM+3.tif");
B4 = imread("Banda_ETM+4.tif");
B5 = imread("Banda_ETM+5.tif");
B7 = imread("Banda_ETM+7.tif");


%composição natural
BGR123 = cat(3, B3, B2, B1);
figure, imshow(BGR123);

% composição falsa cor (infravermelho)
BGR234= cat(3, B4, B3, B2);
figure, imshow(BGR432);

BGR345 = cat(3, B5, B4, B3);
figure, imshow(BGR345);

BGR342 = cat(3, B2, B4, B2);
figure, imshow(BGR342);




