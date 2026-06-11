% TFG - Generacion y visualizacion de arbol aleatorio
% Crea un arbol con padres aleatorios y lo representa en 2D.
% Ejecutar: generar_arbol_aleatorio

numNodos = input('Introduce el numero de nodos del arbol: ');
if isempty(numNodos)
    numNodos = 10;
end

parentNodes = randi([0, numNodos - 1], 1, numNodos - 1) + 1;
treeEdges = [(1:numNodos - 1); parentNodes];
G = graph(treeEdges(2, :), treeEdges(1, :), numNodos);

layout = rand(numNodos, 2);
plot(G, 'XData', layout(:, 1), 'YData', layout(:, 2), ...
    'NodeColor', 'r', 'MarkerSize', 10, 'LineWidth', 1.5);
title(sprintf('Arbol aleatorio con %d nodos', numNodos));
