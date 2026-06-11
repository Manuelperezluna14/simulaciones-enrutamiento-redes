% TFG - Simulacion definitiva sobre grafo aleatorio simetrico
% Version refactorizada de programas/simulacion.m (sep 2023).
% Grafo de fuerzas, calculo de rutas posibles y enrutamiento de paquetes.
% Ejecutar: simulacion

addpath(fullfile(fileparts(mfilename('fullpath')), 'utils'));

numNodos = input('Introduce el numero de nodos: ');

adyacencia = randi([0 1], numNodos, numNodos);
adyacencia = triu(adyacencia, 1) + triu(adyacencia, 1)';
adyacencia(logical(eye(numNodos))) = 0;

disp('Matriz de adyacencia:');
disp(adyacencia);

figure;
G = graph(adyacencia);
p = plot(G, 'Layout', 'force');
p.NodeColor = 'b';
p.MarkerSize = 8;
p.LineWidth = 1.5;

flujoMaximo = input('Ingrese energia maxima por nodo: ');
nodoEntrada = input('Ingrese el nodo de entrada: ');
numNodosSalida = input('Ingrese el numero de nodos de salida: ');

params.flujoMaximo = flujoMaximo;
params.nodoEntrada = nodoEntrada;
params.numNodosSalida = numNodosSalida;
params.numNodos = numNodos;
params.nodosSalida = zeros(1, numNodosSalida);
params.energiasSalida = zeros(1, numNodosSalida);

for i = 1:numNodosSalida
    params.nodosSalida(i) = input(sprintf('Ingrese el nodo de salida %d: ', i));
end

for i = 1:numNodosSalida
    maximoEnFila = sum(adyacencia(nodoEntrada, :));
    maximoEnColumna = sum(adyacencia(:, params.nodosSalida(i)));
    numRutasMax = min(maximoEnFila, maximoEnColumna);
    disp(['La cantidad de rutas posibles es: ' num2str(numRutasMax)]);

    params.energiasSalida(i) = input(sprintf( ...
        'Ingrese la energia de salida para el nodo %d: ', params.nodosSalida(i)));
end

params.tamanoPaquete = input('Ingrese el tamano del paquete: ');

simularEnrutamientoPaquetes(adyacencia, params);
