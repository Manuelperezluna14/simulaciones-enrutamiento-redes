% TFG - Arbol de expansion minimo (solo topologia)
% Coloca nodos en el plano, construye el MST y lo visualiza.
% No incluye simulacion de paquetes.
% Ejecutar: spanningtree

addpath(fullfile(fileparts(mfilename('fullpath')), 'utils'));

numNodos = input('Introduce el numero de nodos: ');

[arbolExpansion, coordenadas, ~] = generarRedMST(numNodos);
visualizarMST(arbolExpansion, coordenadas);

disp('Conexiones entre nodos:');
disp(arbolExpansion);
