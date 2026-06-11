% TFG - Grafo dirigido jerárquico con conexiones cruzadas
% Construye un árbol enraizado aleatorio, añade aristas entre ramas y muestra
% la matriz de adyacencia. No incluye simulación de paquetes.
% Ejecutar: prueba
% Solicitar el número de nodos al usuario
numNodos = input('Ingrese el número de nodos que desea en el grafo: ');

% Crear el grafo dirigido
G = digraph();

% Generar coordenadas aleatorias para los nodos
coordenadas = rand(numNodos, 2);

% Agregar nodos al grafo
G = addnode(G, numNodos);

% Función para calcular la distancia euclidiana entre dos nodos
calcularDistancia = @(nodo1, nodo2) norm(coordenadas(nodo1, :) - coordenadas(nodo2, :));

% Agregar aristas para conectar los nodos más cercanos en cada nivel
for nivel = 1:numNodos-1
    nodosEnNivelActual = find(indegree(G) == nivel);
    nodosEnSiguienteNivel = find(outdegree(G) == nivel+1);
    
    for nodoActual = nodosEnNivelActual
        distanciaMinima = inf;
        nodoMasCercano = -1;
        
        for nodoSiguiente = nodosEnSiguienteNivel
            distancia = calcularDistancia(nodoActual, nodoSiguiente);
            if distancia < distanciaMinima
                distanciaMinima = distancia;
                nodoMasCercano = nodoSiguiente;
            end
        end
        
        % Conectar el nodo actual con el nodo más cercano en el siguiente nivel
        G = addedge(G, nodoActual, nodoMasCercano);
    end
end

% Asignar nombres a los nodos como números enteros
nombresNodos = cellstr(num2str((1:numNodos)'));
G.Nodes.Name = nombresNodos;

% Encontrar un nodo aleatorio para ser el nodo raíz (predecesor en la matriz 'pred')
nodoRaiz = randi(numNodos);

% Matriz de predecesores
pred = zeros(1, numNodos);
pred(nodoRaiz) = nodoRaiz;
for i = 1:numNodos-1
    pred(i+1) = randi(i);
end

% Construir el grafo rootedTree
rootedTree = digraph(pred(pred~=0), find(pred~=0), [], G.Nodes.Name);
disp(pred)
% Plot del grafo rootedTree
figure;
plot(rootedTree, 'Layout', 'layered');
title('Grafo rootedTree centrado alrededor de un nodo aleatorio (nodo raíz)');

% Inicializar el contador de antecesores para cada nodo
contadorAntecesores = zeros(1, numNodos);
contadorAntecesores(nodoRaiz) = 1; % El nodo raíz tiene un antecesor (él mismo)

% Agregar conexiones adicionales entre nodos de distintas ramas
numConexionesAdicionales = round(numNodos/3);
% Inicializar una matriz para registrar las conexiones existentes
conexionesExistentes = zeros(1, numNodos);
% Conectamos nodos de distintas ramas
for i = 1:numConexionesAdicionales
    nodo1 = randi(numNodos);
    nodo2 = randi(numNodos);
    
    % Verificamos si los nodos seleccionados están conectados y nodo2 tiene más antecesores que nodo1
    while nodo2 == nodo1 || pred(nodo2) < pred(nodo1) || conexionesExistentes(1, nodo2) || conexionesExistentes(1, nodo1)
        nodo1 = randi(numNodos);
        nodo2 = randi(numNodos);
    end
    % Incrementar el contador de antecesores para nodo2
    contadorAntecesores(nodo2) = contadorAntecesores(nodo1) + 1;
    
    % Agregar el enlace entre los nodos seleccionados
    G = addedge(G, nodo1, nodo2);
     % Registrar la conexión establecida en ambas direcciones (evitar conexiones dobles)
    conexionesExistentes(1, nodo1) = 1;
    conexionesExistentes(1, nodo2) = 1;
end

% Plot del grafo completo con conexiones adicionales
figure;
plot(G, 'Layout', 'layered');
title('Grafo con conexiones adicionales entre nodos de distintas ramas');

% Obtener la matriz de adyacencia completa (incluyendo conexiones adicionales)
matrizAdyacenciaCompleta = zeros(numNodos);
aristas = outedges(G);
aristas = aristas(:, 2:3);
for i = 1:size(aristas, 1)
    nodo1 = aristas(i, 1);
    nodo2 = aristas(i, 2);
    matrizAdyacenciaCompleta(nodo1, nodo2) = 1;
end

% Mostrar la matriz de adyacencia completa con etiquetas de nodos
disp("Matriz de adyacencia completa:");
disp(array2table(matrizAdyacenciaCompleta, 'VariableNames', G.Nodes.Name, 'RowNames', G.Nodes.Name));
