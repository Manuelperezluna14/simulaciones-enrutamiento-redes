function caminos = agregarNuevoCamino(caminos, rutaOptima, paquetesRestantes, paquetesNodo)
%AGREGARNUEVOCAMINO Anade una ruta y el numero de paquetes que la usan.
    nuevoCamino.ruta = rutaOptima;
    if paquetesRestantes > paquetesNodo
        nuevoCamino.numPaquetes = paquetesNodo;
    else
        nuevoCamino.numPaquetes = paquetesRestantes;
    end
    caminos{end + 1} = nuevoCamino;
end
