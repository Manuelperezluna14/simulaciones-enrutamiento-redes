% TFG - Simulacion de paquetes sobre grafo aleatorio binario
% Genera una red aleatoria y reparte flujo en paquetes hacia varios destinos.
% Ejecutar: arreglo2

addpath(fullfile(fileparts(mfilename('fullpath')), 'utils'));

numNodos = input('Introduce el numero de nodos: ');

adyacencia = randi([0 1], numNodos, numNodos);
disp('Matriz de adyacencia:');
disp(adyacencia);

params = solicitarParametrosSimulacion(numNodos);
simularEnrutamientoPaquetes(adyacencia, params);
