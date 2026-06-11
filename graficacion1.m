% TFG - Simulacion con animacion por cada ruta encontrada
% Igual que graficacion.m, pero anima cada ruta del listado de caminos.
% Ejecutar: graficacion1

addpath(fullfile(fileparts(mfilename('fullpath')), 'utils'));

numNodos = input('Introduce el numero de nodos: ');

adyacencia = randi([0 1], numNodos, numNodos);
adyacencia = triu(adyacencia, 1) + triu(adyacencia, 1)';
adyacencia(logical(eye(numNodos))) = 0;

disp('Matriz de adyacencia:');
disp(adyacencia);

params = solicitarParametrosSimulacion(numNodos);
caminosPorDestino = simularEnrutamientoPaquetes(adyacencia, params);

for i = 1:length(caminosPorDestino)
    for k = 1:length(caminosPorDestino{i})
        animarRuta(adyacencia, caminosPorDestino{i}{k}.ruta);
    end
end
