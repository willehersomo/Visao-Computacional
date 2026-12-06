
X = [1 2; 2 3; 2 4; 3 4; 4 5; 4 4; 4 6; 5 7; 6 5];
num_padroes = size(X, 1);

% Sementes iniciais
M = [2 1; 4 2];
num_classes = size(M, 1);

iteracao = 1;
convergencia = false;
classes_anteriores = zeros(num_padroes, 1);
classes_atuais = zeros(num_padroes, 1);

while ~convergencia
    fprintf('\n--- Iteracao %d ---\n', iteracao);
    
    for i = 1:num_padroes
        distancias = zeros(num_classes, 1);
        for j = 1:num_classes
            distancias(j) = sqrt((X(i,1) - M(j,1))^2 + (X(i,2) - M(j,2))^2);
        end
        
        [~, classe_escolhida] = min(distancias);
        classes_atuais(i) = classe_escolhida;
        
        fprintf('x%d: d(m1)=%.2f, d(m2)=%.2f -> Classe %d\n', i, distancias(1), distancias(2), classe_escolhida);
    end
    
    % Plotagem do espaco multiespectral
    figure('Name', sprintf('Iteracao %d', iteracao), 'Position', [100, 100, 600, 500]);
    hold on; grid on;
    title(sprintf('Espaco Multiespectral - Iteracao %d', iteracao));
    xlabel('x'); ylabel('y');
    
    cores = ['b', 'r'];
    for j = 1:num_classes
        padroes_classe = X(classes_atuais == j, :);
        if ~isempty(padroes_classe)
            scatter(padroes_classe(:,1), padroes_classe(:,2), 100, cores(j), 'filled', 'DisplayName', sprintf('Padroes Classe %d', j));
        end
        scatter(M(j,1), M(j,2), 200, cores(j), 'p', 'filled', 'MarkerEdgeColor', 'k', 'DisplayName', sprintf('Media m%d', j));
    end
    legend('Location', 'best');
    hold off;
    
    if isequal(classes_atuais, classes_anteriores)
        convergencia = true;
        fprintf('\nConvergencia atingida na iteracao %d.\n', iteracao);
    else
        for j = 1:num_classes
            padroes_classe = X(classes_atuais == j, :);
            if ~isempty(padroes_classe)
                M(j,:) = mean(padroes_classe, 1);
            end
        end
        fprintf('Novas Medias: m1=[%.2f, %.2f], m2=[%.2f, %.2f]\n', M(1,1), M(1,2), M(2,1), M(2,2));
        
        classes_anteriores = classes_atuais;
        iteracao = iteracao + 1;
    end
end