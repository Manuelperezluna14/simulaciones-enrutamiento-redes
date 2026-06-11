% TFG - MST + enrutamiento + distancia total por ruta
% Igual que entrega.m, mostrando ademas la distancia euclidiana de cada ruta.
% Ejecutar: spanningtreerutadist

addpath(fullfile(fileparts(mfilename('fullpath')), 'utils'));

numNodos = input('Introduce el numero de nodos: ');

[arbolExpansion, coordenadas, matrizDistancias] = generarRedMST(numNodos);
visualizarMST(arbolExpansion, coordenadas);

disp('Matriz de distancias (aristas del MST):');
disp(matrizDistancias);
disp('Conexiones entre nodos:');
disp(arbolExpansion);

params = solicitarParametrosSimulacion(numNodos);
opciones.mostrarDistancia = true;
opciones.matrizDistancias = matrizDistancias;
simularEnrutamientoPaquetes(arbolExpansion, params, opciones);
