% TFG - Prototipo basico de Dijkstra
% Grafo aleatorio de 10 nodos y ruta mas corta para dos pares origen-destino.
% Ejecutar: tfg

addpath(fullfile(fileparts(mfilename('fullpath')), 'utils'));

numNodos = 10;
adyacencia = randi([0 1], numNodos, numNodos);

disp('Matriz de adyacencia:');
disp(adyacencia);

nodoEntrada1 = input('Ingrese el nodo de entrada para el primer paquete: ');
nodoEntrada2 = input('Ingrese el nodo de entrada para el segundo paquete: ');
nodoSalida1 = input('Ingrese el nodo de salida para el primer paquete: ');
nodoSalida2 = input('Ingrese el nodo de salida para el segundo paquete: ');

[rutaOptima1, distanciaOptima1] = dijkstraShortestPath(adyacencia, nodoEntrada1, nodoSalida1);
[rutaOptima2, distanciaOptima2] = dijkstraShortestPath(adyacencia, nodoEntrada2, nodoSalida2);

fprintf('\nRuta optima para el primer paquete (nodo %d -> %d):\n', nodoEntrada1, nodoSalida1);
fprintf('Ruta: %s\n', sprintf('%d ', rutaOptima1));
fprintf('Distancia: %.2f\n', distanciaOptima1);

fprintf('\nRuta optima para el segundo paquete (nodo %d -> %d):\n', nodoEntrada2, nodoSalida2);
fprintf('Ruta: %s\n', sprintf('%d ', rutaOptima2));
fprintf('Distancia: %.2f\n', distanciaOptima2);
