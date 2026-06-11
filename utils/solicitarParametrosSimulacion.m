function params = solicitarParametrosSimulacion(numNodos)
%SOLICITARPARAMETROSSIMULACION Pide por consola los datos de la simulacion.
    params.flujoMaximo = input('Ingrese el flujo maximo por nodo: ');
    params.nodoEntrada = input('Ingrese el nodo de entrada: ');
    params.numNodosSalida = input('Ingrese el numero de nodos de salida: ');

    params.nodosSalida = zeros(1, params.numNodosSalida);
    params.energiasSalida = zeros(1, params.numNodosSalida);

    for i = 1:params.numNodosSalida
        params.nodosSalida(i) = input(sprintf('Ingrese el nodo de salida %d: ', i));
        params.energiasSalida(i) = input(sprintf( ...
            'Ingrese la energia de salida para el nodo %d: ', params.nodosSalida(i)));
    end

    params.tamanoPaquete = input('Ingrese el tamano del paquete: ');
    params.numNodos = numNodos;
end
