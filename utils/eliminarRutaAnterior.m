function adyacenciaNueva = eliminarRutaAnterior(adyacencia, caminos)
%ELIMINARRUTAANTERIOR Quita aristas de rutas ya utilizadas.
    adyacenciaNueva = adyacencia;
    for i = 1:length(caminos)
        rutaAnterior = caminos{i}.ruta;
        for j = 1:length(rutaAnterior) - 1
            adyacenciaNueva(rutaAnterior(j), rutaAnterior(j + 1)) = 0;
            adyacenciaNueva(rutaAnterior(j + 1), rutaAnterior(j)) = 0;
        end
    end
end
