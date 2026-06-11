function [arbolExpansion, coordenadas, matrizDistancias] = generarRedMST(numNodos)
%GENERARREDMST Crea un arbol de expansion minimo desde coordenadas aleatorias.
    coordenadas = rand(numNodos, 2);
    distancias = pdist(coordenadas);
    matrizDistancias = squareform(distancias);

    G = graph(matrizDistancias);
    T = minspantree(G);
    arbolExpansion = full(adjacency(T));

    matrizDistancias(arbolExpansion == 0) = 0;
    arbolExpansion = conectarNodosAislados(arbolExpansion, matrizDistancias, numNodos);
end

function arbolExpansion = conectarNodosAislados(arbolExpansion, matrizDistancias, numNodos)
    nodosAislados = find(sum(arbolExpansion, 2) == 0);

    while ~isempty(nodosAislados)
        disp('Conexiones adicionales para eliminar nodos aislados:');
        for i = 1:length(nodosAislados)
            nodoActual = nodosAislados(i);
            distanciaMinima = inf;
            nodoConexion = 0;

            for j = 1:numNodos
                if j ~= nodoActual && matrizDistancias(nodoActual, j) > 0 ...
                        && matrizDistancias(nodoActual, j) < distanciaMinima
                    distanciaMinima = matrizDistancias(nodoActual, j);
                    nodoConexion = j;
                end
            end

            if nodoConexion ~= 0
                arbolExpansion(nodoActual, nodoConexion) = distanciaMinima;
                arbolExpansion(nodoConexion, nodoActual) = distanciaMinima;
                fprintf('Nodo %d - Nodo %d: %.4f\n', nodoActual, nodoConexion, distanciaMinima);
            else
                fprintf('No se encontro conexion valida para el nodo %d\n', nodoActual);
            end
        end
        nodosAislados = find(sum(arbolExpansion, 2) == 0);
    end
end
