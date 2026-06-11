function animarRuta(adyacencia, rutaOptima)
%ANIMARRUTA Anima el recorrido de un paquete sobre un layout de fuerzas.
    G = graph(adyacencia);
    p = plot(G, 'Layout', 'force');
    p.NodeColor = 'b';
    p.MarkerSize = 8;
    p.LineWidth = 1.5;

    xNodos = p.XData;
    yNodos = p.YData;

    hold on;
    paquete = plot(xNodos(rutaOptima(1)), yNodos(rutaOptima(1)), ...
        'ro', 'MarkerFaceColor', 'r');

    for i = 1:length(rutaOptima) - 1
        x1 = xNodos(rutaOptima(i));
        y1 = yNodos(rutaOptima(i));
        x2 = xNodos(rutaOptima(i + 1));
        y2 = yNodos(rutaOptima(i + 1));

        numSteps = 100;
        stepX = (x2 - x1) / numSteps;
        stepY = (y2 - y1) / numSteps;

        for j = 1:numSteps
            set(paquete, 'XData', x1 + j * stepX, 'YData', y1 + j * stepY);
            drawnow;
            pause(0.05);
        end
    end

    hold off;
end
