function visualizarMST(arbolExpansion, coordenadas)
%VISUALIZARMST Dibuja el arbol de expansion minimo con etiquetas de nodos.
    figure;
    gplot(arbolExpansion, coordenadas, 'o-');
    hold on;
    scatter(coordenadas(:, 1), coordenadas(:, 2), 'filled', ...
        'MarkerEdgeColor', 'k', 'MarkerFaceColor', 'r');

    dx = 0.02;
    dy = 0.02;
    for i = 1:size(coordenadas, 1)
        text(coordenadas(i, 1) + dx, coordenadas(i, 2) + dy, num2str(i), ...
            'FontSize', 12, 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle');
    end

    hold off;
    axis equal;
end
