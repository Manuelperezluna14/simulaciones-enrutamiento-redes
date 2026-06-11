% TFG - Script principal: MST + enrutamiento de paquetes
% Genera una red con arbol de expansion minimo y simula el envio de paquetes
% desde un nodo origen hacia varios destinos con Dijkstra.
% Ejecutar: entrega

addpath(fullfile(fileparts(mfilename('fullpath')), 'utils'));

numNodos = input('Introduce el numero de nodos: ');

[arbolExpansion, coordenadas, matrizDistancias] = generarRedMST(numNodos);
visualizarMST(arbolExpansion, coordenadas);

disp('Matriz de distancias (aristas del MST):');
disp(matrizDistancias);
disp('Conexiones entre nodos:');
disp(arbolExpansion);

params = solicitarParametrosSimulacion(numNodos);
simularEnrutamientoPaquetes(arbolExpansion, params);
