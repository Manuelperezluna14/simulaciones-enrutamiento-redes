% RUN_TESTS Pruebas automaticas para ejecutar en MATLAB.
% Uso: cd('.../entregas'); run('tests/run_tests.m')

fprintf('=== Tests TFG ===\n');

rootDir = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(rootDir, 'utils'));

errores = {};

try
    adj = [0 1 4 0; 1 0 2 5; 4 2 0 1; 0 5 1 0];
    [ruta, dist] = dijkstraShortestPath(adj, 1, 4);
    assert(isequal(ruta, [1 2 3 4]), 'Dijkstra: ruta incorrecta');
    assert(abs(dist - 4) < 1e-9, 'Dijkstra: distancia incorrecta');
    fprintf('OK dijkstraShortestPath\n');
catch ME
    errores{end+1} = ME.message;
end

try
    caminos = {struct('ruta', [1 2 3], 'numPaquetes', 1)};
    nueva = eliminarRutaAnterior(adj, caminos);
    assert(nueva(1, 2) == 0 && nueva(2, 1) == 0, 'eliminarRutaAnterior fallo');
    fprintf('OK eliminarRutaAnterior\n');
catch ME
    errores{end+1} = ME.message;
end

try
    d = calcularDistanciaTotal(adj, [1 2 3 4]);
    assert(abs(d - 4) < 1e-9, 'calcularDistanciaTotal fallo');
    fprintf('OK calcularDistanciaTotal\n');
catch ME
    errores{end+1} = ME.message;
end

try
    rng(42);
    [arbol, coords, distM] = generarRedMST(5);
    assert(size(arbol, 1) == 5, 'generarRedMST: tamano incorrecto');
    assert(all(sum(arbol > 0, 2) > 0), 'generarRedMST: nodos aislados');
    fprintf('OK generarRedMST\n');
catch ME
    errores{end+1} = ME.message;
end

try
    params.numNodos = 4;
    params.nodoEntrada = 1;
    params.nodosSalida = 4;
    params.energiasSalida = 6;
    params.flujoMaximo = 2;
    params.tamanoPaquete = 1;
    params.numNodosSalida = 1;
    res = simularEnrutamientoPaquetes(adj, params);
    assert(~isempty(res{1}), 'simularEnrutamientoPaquetes sin rutas');
    fprintf('OK simularEnrutamientoPaquetes\n');
catch ME
    errores{end+1} = ME.message;
end

if isempty(errores)
    fprintf('\nTODOS LOS TESTS PASARON\n');
else
    fprintf('\nERRORES:\n');
    for i = 1:length(errores)
        fprintf('  - %s\n', errores{i});
    end
    error('Tests fallidos');
end
