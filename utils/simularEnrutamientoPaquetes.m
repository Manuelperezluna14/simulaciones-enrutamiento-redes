function caminosPorDestino = simularEnrutamientoPaquetes(adyacencia, params, opciones)
%SIMULARENRUTAMIENTOPAQUETES Reparte paquetes entre rutas con Dijkstra.
    if nargin < 3
        opciones = struct();
    end
    if ~isfield(opciones, 'mostrarDistancia')
        opciones.mostrarDistancia = false;
    end
    if ~isfield(opciones, 'matrizDistancias')
        opciones.matrizDistancias = adyacencia;
    end

    caminosPorDestino = cell(1, params.numNodosSalida);

    for i = 1:params.numNodosSalida
        nodoSalida = params.nodosSalida(i);
        energiaSalida = params.energiasSalida(i);
        caminos = {};

        if params.nodoEntrada > 0 && params.nodoEntrada <= params.numNodos ...
                && nodoSalida > 0 && nodoSalida <= params.numNodos

            numPaquetes = ceil(energiaSalida / params.tamanoPaquete);
            paquetesNodo = params.flujoMaximo / params.tamanoPaquete;
            rutas = ceil(energiaSalida / params.flujoMaximo);
            paquetesRestantes = numPaquetes;

            for j = 1:rutas
                [rutaOptima, ~] = dijkstraShortestPath(adyacencia, params.nodoEntrada, nodoSalida);

                if j > 1
                    adyacenciaNueva = eliminarRutaAnterior(adyacencia, caminos);
                    [rutaOptima, ~] = dijkstraShortestPath(adyacenciaNueva, params.nodoEntrada, nodoSalida);
                end

                rutaExistente = false;
                for k = 1:length(caminos)
                    if isequal(caminos{k}.ruta, rutaOptima)
                        rutaExistente = true;
                        break;
                    end
                end

                if ~rutaExistente
                    caminos = agregarNuevoCamino(caminos, rutaOptima, paquetesRestantes, paquetesNodo);
                end

                paquetesRestantes = paquetesRestantes - paquetesNodo;
            end

            mensaje = sprintf( ...
                'Caminos seguidos por los paquetes en la ruta %d, con salida %d, con un total de paquetes %d', ...
                i, nodoSalida, numPaquetes);
            disp(mensaje);

            for k = 1:length(caminos)
                rutaStr = sprintf('%d ', caminos{k}.ruta);
                fprintf(' Ruta: %s, Paquetes: %d\n', rutaStr, caminos{k}.numPaquetes);

                if opciones.mostrarDistancia
                    distanciaTotal = calcularDistanciaTotal(opciones.matrizDistancias, caminos{k}.ruta);
                    fprintf('   Distancia total: %.4f\n', distanciaTotal);
                end
            end

            caminosPorDestino{i} = caminos;
        else
            disp('Nodo de entrada o nodo de salida invalido');
            caminosPorDestino{i} = {};
        end
    end
end
