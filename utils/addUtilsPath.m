function addUtilsPath()
%ADDUTILSPATH Anade la carpeta utils al path de MATLAB.
    utilsDir = fileparts(mfilename('fullpath'));
    if ~contains(path, utilsDir)
        addpath(utilsDir);
    end
end
