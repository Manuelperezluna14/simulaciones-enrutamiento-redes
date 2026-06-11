function [rutaOptima, distanciaOptima] = dijkstraShortestPath(adyacencia, nodoInicial, nodoFinal)
%DIJKSTRASHORTESTPATH Ruta mas corta con el algoritmo de Dijkstra.
    numNodos = size(adyacencia, 1);
    distancia = inf(1, numNodos);
    visitado = false(1, numNodos);
    rutaAnterior = zeros(1, numNodos);

    distancia(nodoInicial) = 0;

    for i = 1:numNodos
        nodoActual = encontrarNodoMinimo(distancia, visitado);
        if nodoActual == 0
            break;
        end
        visitado(nodoActual) = true;

        for j = 1:numNodos
            if adyacencia(nodoActual, j) && ~visitado(j)
                distanciaNueva = distancia(nodoActual) + adyacencia(nodoActual, j);
                if distanciaNueva < distancia(j)
                    distancia(j) = distanciaNueva;
                    rutaAnterior(j) = nodoActual;
                end
            end
        end
    end

    rutaOptima = nodoFinal;
    while rutaAnterior(rutaOptima(1)) ~= 0
        rutaOptima = [rutaAnterior(rutaOptima(1)), rutaOptima];
    end

    distanciaOptima = distancia(nodoFinal);
end

function nodoMinimo = encontrarNodoMinimo(distancia, visitado)
    distanciaMinima = inf;
    nodoMinimo = 0;
    for i = 1:length(distancia)
        if ~visitado(i) && distancia(i) < distanciaMinima
            distanciaMinima = distancia(i);
            nodoMinimo = i;
        end
    end
end
