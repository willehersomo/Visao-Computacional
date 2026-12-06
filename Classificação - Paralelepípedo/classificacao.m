
% Classe 1
C1 = [16 13; 18 13; 20 13; 11 12; 17 12; 8 11; 14 11; 10 10; 4 9; 7 9];
% Classe 2
C2 = [8 8; 9 7; 6 7; 8 6; 5 5; 7 5; 4 4; 6 3; 4 2; 3 2];
% Classe 3
C3 = [19 6; 19 3; 17 8; 17 1; 16 4; 14 5; 13 8; 13 1; 11 6; 11 3];

pixels = [5 9; 9 8; 15 9; 14 7; 20 13];
labels = {'x_1=[5,9]', 'x_2=[9,8]', 'x_3=[15,9]', 'x_4=[14,7]', 'x_5=[20,13]'};
results = {'Classe 1', 'Classe 2', 'Classe 1', 'Classe 3', 'Classe 1'};

box1 = [min(C1(:,1)) max(C1(:,1)) min(C1(:,2)) max(C1(:,2))]; 
box2 = [min(C2(:,1)) max(C2(:,1)) min(C2(:,2)) max(C2(:,2))];
box3 = [min(C3(:,1)) max(C3(:,1)) min(C3(:,2)) max(C3(:,2))];

fprintf('=== Paralelepípedos ===\n');
fprintf('Classe 1: B1=[%d,%d]  B2=[%d,%d]\n', box1(1),box1(2),box1(3),box1(4));
fprintf('Classe 2: B1=[%d,%d]  B2=[%d,%d]\n', box2(1),box2(2),box2(3),box2(4));
fprintf('Classe 3: B1=[%d,%d]  B2=[%d,%d]\n', box3(1),box3(2),box3(3),box3(4));

figure('Color','white','Position',[100 100 820 620]);
hold on; grid on; box on;

alpha_val = 0.12;

fill([box1(1) box1(2) box1(2) box1(1) box1(1)], ...
     [box1(3) box1(3) box1(4) box1(4) box1(3)], ...
     [0.2 0.4 0.9], 'FaceAlpha', alpha_val, 'EdgeColor', [0.1 0.2 0.8], ...
     'LineWidth', 2, 'LineStyle', '-');

fill([box2(1) box2(2) box2(2) box2(1) box2(1)], ...
     [box2(3) box2(3) box2(4) box2(4) box2(3)], ...
     [0.1 0.75 0.3], 'FaceAlpha', alpha_val, 'EdgeColor', [0.0 0.55 0.1], ...
     'LineWidth', 2, 'LineStyle', '-');

fill([box3(1) box3(2) box3(2) box3(1) box3(1)], ...
     [box3(3) box3(3) box3(4) box3(4) box3(3)], ...
     [0.95 0.5 0.1], 'FaceAlpha', alpha_val, 'EdgeColor', [0.85 0.3 0.0], ...
     'LineWidth', 2, 'LineStyle', '-');

h1 = scatter(C1(:,1), C1(:,2), 70, [0.1 0.2 0.8], 's', ...
    'filled', 'MarkerEdgeColor','k', 'LineWidth',0.8, 'DisplayName','Treino C1');
h2 = scatter(C2(:,1), C2(:,2), 70, [0.0 0.55 0.1], 'd', ...
    'filled', 'MarkerEdgeColor','k', 'LineWidth',0.8, 'DisplayName','Treino C2');
h3 = scatter(C3(:,1), C3(:,2), 70, [0.85 0.3 0.0], '^', ...
    'filled', 'MarkerEdgeColor','k', 'LineWidth',0.8, 'DisplayName','Treino C3');

 pixel_colors = {[0.1 0.2 0.8], [0.0 0.55 0.1], [0.1 0.2 0.8], [0.85 0.3 0.0], [0.1 0.2 0.8]};

 for i = 1:size(pixels,1)
    scatter(pixels(i,1), pixels(i,2), 180, pixel_colors{i}, 'p', ...
        'filled', 'MarkerEdgeColor','k', 'LineWidth',1.2);
     text(pixels(i,1)+0.3, pixels(i,2)+0.25, ...
        sprintf('$%s$\n(%s)', labels{i}, results{i}), ...
        'FontSize', 9, 'Interpreter','latex', ...
        'Color', pixel_colors{i}, 'FontWeight','bold', ...
        'BackgroundColor','white','Margin',1);
end

 text(box1(1)+0.2, box1(4)-0.3, 'Classe 1', 'FontSize',12, ...
    'Color',[0.1 0.2 0.8], 'FontWeight','bold');
text(box2(1)+0.2, box2(4)-0.3, 'Classe 2', 'FontSize',12, ...
    'Color',[0.0 0.55 0.1], 'FontWeight','bold');
text(box3(1)+0.2, box3(4)-0.3, 'Classe 3', 'FontSize',12, ...
    'Color',[0.85 0.3 0.0], 'FontWeight','bold');

 legend([h1 h2 h3], {'Treino Classe 1','Treino Classe 2','Treino Classe 3'}, ...
    'Location','northeast', 'FontSize',10);

xlabel('Banda 1', 'FontSize',13, 'FontWeight','bold');
ylabel('Banda 2', 'FontSize',13, 'FontWeight','bold');
title('Classificação por Paralelepípedos', 'FontSize',14, 'FontWeight','bold');

xlim([0 23]); ylim([0 16]);
xticks(0:1:23); yticks(0:1:16);
set(gca, 'FontSize', 10);

 xline(box1(1), '--', 'Color',[0.1 0.2 0.8], 'Alpha',0.4, 'LineWidth',0.8);
xline(box1(2), '--', 'Color',[0.1 0.2 0.8], 'Alpha',0.4, 'LineWidth',0.8);

hold off;

 fprintf('\n=== Classificação dos Pixels ===\n');
for i = 1:size(pixels,1)
    fprintf('x%d = [%d %d]  ->  %s\n', i, pixels(i,1), pixels(i,2), results{i});
end