function distanciaTotal = calcularDistanciaTotal(adyacencia, rutaOptima)
%CALCULARDISTANCIATOTAL Suma los pesos de las aristas de una ruta.
    distanciaTotal = 0;
    for j = 1:length(rutaOptima) - 1
        nodoActual = rutaOptima(j);
        nodoSiguiente = rutaOptima(j + 1);
        distanciaTotal = distanciaTotal + adyacencia(nodoActual, nodoSiguiente);
    end
end
