% TFG - Simulacion con animacion de la ultima ruta
% Grafo aleatorio simetrico, enrutamiento de paquetes y animacion visual.
% Ejecutar: graficacion

addpath(fullfile(fileparts(mfilename('fullpath')), 'utils'));

numNodos = input('Introduce el numero de nodos: ');

adyacencia = randi([0 1], numNodos, numNodos);
adyacencia = triu(adyacencia, 1) + triu(adyacencia, 1)';
adyacencia(logical(eye(numNodos))) = 0;

disp('Matriz de adyacencia:');
disp(adyacencia);

params = solicitarParametrosSimulacion(numNodos);
caminosPorDestino = simularEnrutamientoPaquetes(adyacencia, params);

ultimaRuta = [];
for i = 1:length(caminosPorDestino)
    if ~isempty(caminosPorDestino{i})
        ultimaRuta = caminosPorDestino{i}{end}.ruta;
    end
end

if ~isempty(ultimaRuta)
    animarRuta(adyacencia, ultimaRuta);
end
