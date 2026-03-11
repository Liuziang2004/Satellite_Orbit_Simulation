function simu1_1
clc; close all;

%% =========================
%  Interactive 3D Multi-Satellite Scene
%  Added 2 typical HEO satellites:
%  9) MOLNIYA 3-50  -> Molniya-type HEO
% 10) Sirius FM-2   -> Tundra-type HEO
%% =========================

%% constants
mu = 398600.4418;      % km^3/s^2
Re = 6378.137;         % km

%% display / scene settings
axisLim = 70000;       % enlarged to comfortably include Tundra apogee
orbitSampleNum = 720;

%% satellites
sat = struct([]);

% 1) China Space Station
sat(1).name  = 'CSS (TIANHE)';
sat(1).a     = 6763.693;
sat(1).e     = 0.0006965;
sat(1).i     = 41.4661;
sat(1).raan  = 201.3850;
sat(1).argp  = 279.9751;
sat(1).M0    = 80.0301;
sat(1).color = [1.0 0.3 0.3];

% 2) BeiDou GEO-1
sat(2).name  = 'BEIDOU 3G1';
sat(2).a     = 42164.0;
sat(2).e     = 0.00012;
sat(2).i     = 2.7;
sat(2).raan  = 80.0;
sat(2).argp  = 0.0;
sat(2).M0    = 0.0;
sat(2).color = [1.0 0.85 0.2];

% 3) BeiDou GEO-2
sat(3).name  = 'BEIDOU 3 G2';
sat(3).a     = 42164.0;
sat(3).e     = 0.00020;
sat(3).i     = 2.5;
sat(3).raan  = 140.0;
sat(3).argp  = 0.0;
sat(3).M0    = 120.0;
sat(3).color = [1.0 0.7 0.0];

% 4) BeiDou IGSO-1
sat(4).name  = 'BEIDOU 3 IGSO-1';
sat(4).a     = 42172.537;
sat(4).e     = 0.002582;
sat(4).i     = 58.6;
sat(4).raan  = 120.0;
sat(4).argp  = 270.0;
sat(4).M0    = 0.0;
sat(4).color = [0.2 0.9 1.0];

% 5) BeiDou IGSO-2
sat(5).name  = 'BEIDOU 3 IGSO-2';
sat(5).a     = 42168.237;
sat(5).e     = 0.003737;
sat(5).i     = 55.2;
sat(5).raan  = 240.0;
sat(5).argp  = 270.0;
sat(5).M0    = 180.0;
sat(5).color = [0.0 0.7 1.0];

% 6) BeiDou MEO-1
sat(6).name  = 'BEIDOU-3 M1';
sat(6).a     = 27913.287;
sat(6).e     = 0.001249;
sat(6).i     = 56.6;
sat(6).raan  = 0.0;
sat(6).argp  = 0.0;
sat(6).M0    = 0.0;
sat(6).color = [0.2 1.0 0.4];

% 7) BeiDou MEO-2
sat(7).name  = 'BEIDOU-3 M2';
sat(7).a     = 27913.337;
sat(7).e     = 0.000982;
sat(7).i     = 56.6;
sat(7).raan  = 120.0;
sat(7).argp  = 0.0;
sat(7).M0    = 180.0;
sat(7).color = [0.0 0.8 0.2];

% 8) Dong Fang Hong-1
sat(8).name  = 'Dong Fang Hong-1';
sat(8).a     = 7590.637;
sat(8).e     = 0.103746;
sat(8).i     = 68.44;
sat(8).raan  = 45.0;
sat(8).argp  = 20.0;
sat(8).M0    = 240.0;
sat(8).color = [1.0 0.2 1.0];

% 9) MOLNIYA 3-50 (typical Molniya-type HEO)
% Public shape/size numbers based on current CelesTrak Molniya table.
sat(9).name  = 'MOLNIYA 3-50 (HEO)';
sat(9).a     = ((Re + 2238) + (Re + 38123)) / 2;
sat(9).e     = 0.6755736;
sat(9).i     = 63.51;
sat(9).raan  = 300.0;     % display orientation chosen for visual separation
sat(9).argp  = 270.0;     % standard Molniya-style apogee dwell orientation
sat(9).M0    = 0.0;
sat(9).color = [1.0 0.45 0.45];

% 10) Sirius FM-2 (typical Tundra-type HEO)
% Public orbit type is Tundra; perigee/apogee/inclination from public mission descriptions.
sat(10).name  = 'Sirius FM-2 (HEO)';
sat(10).a     = ((Re + 23975) + (Re + 46983)) / 2;
sat(10).e     = (((Re + 46983) - (Re + 23975)) / ((Re + 46983) + (Re + 23975)));
sat(10).i     = 63.4;
sat(10).raan  = 30.0;     % display orientation chosen for visual separation
sat(10).argp  = 270.0;    % standard Tundra-style high-latitude dwell orientation
sat(10).M0    = 180.0;
sat(10).color = [0.95 0.95 0.45];

Nsat = numel(sat);

%% precompute static full orbit curves
orbitXYZ = cell(Nsat,1);
for k = 1:Nsat
    nuVec = linspace(0, 2*pi, orbitSampleNum);
    xyz = zeros(3, orbitSampleNum);
    Q = rotz_local(sat(k).raan) * rotx_local(sat(k).i) * rotz_local(sat(k).argp);
    for m = 1:orbitSampleNum
        nu = nuVec(m);
        r = sat(k).a * (1 - sat(k).e^2) / (1 + sat(k).e*cos(nu));
        r_pf = [r*cos(nu); r*sin(nu); 0];
        xyz(:,m) = Q * r_pf;
    end
    orbitXYZ{k} = xyz;
end

%% figure and axes
fig = figure( ...
    'Name', 'Interactive Multi-Satellite Scene', ...
    'NumberTitle', 'off', ...
    'Color', 'k', ...
    'Position', [80, 60, 1600, 940]);

ax = axes('Parent', fig, 'Position', [0.05 0.08 0.68 0.86]);
hold(ax, 'on');
axis(ax, 'equal');
axis(ax, axisLim * [-1 1 -1 1 -1 1]);
grid(ax, 'on');
set(ax, 'Color', 'k', ...
    'XColor', [0.85 0.85 0.85], ...
    'YColor', [0.85 0.85 0.85], ...
    'ZColor', [0.85 0.85 0.85], ...
    'GridColor', [0.35 0.35 0.35], ...
    'GridAlpha', 0.3);

xlabel(ax, 'X (km)', 'Color', 'w');
ylabel(ax, 'Y (km)', 'Color', 'w');
zlabel(ax, 'Z (km)', 'Color', 'w');
titleHandle = title(ax, 'Interactive 3D Multi-Satellite Scene', 'Color', 'w', 'FontSize', 16);

%% Earth with topo.mat
[xe, ye, ze] = sphere(240);
try
    load topo topo topomap1
    surf(ax, Re*xe, Re*ye, Re*ze, flipud(topo), ...
        'FaceColor', 'texturemap', ...
        'EdgeColor', 'none', ...
        'FaceLighting', 'gouraud', ...
        'AmbientStrength', 0.45, ...
        'DiffuseStrength', 0.75, ...
        'SpecularStrength', 0.12);
    colormap(ax, topomap1);
catch
    warning('未能加载 MATLAB 内置 topo.mat，将使用纯色地球代替。');
    surf(ax, Re*xe, Re*ye, Re*ze, ...
        'FaceColor', [0.08 0.25 0.65], ...
        'EdgeColor', 'none', ...
        'FaceLighting', 'gouraud', ...
        'AmbientStrength', 0.35, ...
        'DiffuseStrength', 0.7, ...
        'SpecularStrength', 0.15);
end

material(ax, 'dull');
camlight(ax, 'headlight');
camlight(ax, 'right');

%% equator
th = linspace(0, 2*pi, 500);
plot3(ax, Re*cos(th), Re*sin(th), zeros(size(th)), '--', ...
    'Color', [0.75 0.75 0.75], 'LineWidth', 0.8);

%% control panel
panel = uipanel( ...
    'Parent', fig, ...
    'Title', 'Controls', ...
    'FontSize', 11, ...
    'ForegroundColor', 'w', ...
    'BackgroundColor', [0.12 0.12 0.12], ...
    'Position', [0.76 0.05 0.22 0.90]);

uicontrol(panel, 'Style', 'text', ...
    'String', 'Time Flow Speed', ...
    'Units', 'normalized', ...
    'Position', [0.08 0.93 0.84 0.035], ...
    'BackgroundColor', [0.12 0.12 0.12], ...
    'ForegroundColor', 'w', ...
    'FontSize', 11, ...
    'FontWeight', 'bold', ...
    'HorizontalAlignment', 'left');

speedPopup = uicontrol(panel, ...
    'Style', 'popupmenu', ...
    'String', {'High  (9600x real-time)', 'Medium (4800x real-time)', 'Low   (2400x real-time)'}, ...
    'Value', 1, ...
    'Units', 'normalized', ...
    'Position', [0.08 0.89 0.84 0.04], ...
    'BackgroundColor', 'w', ...
    'ForegroundColor', 'k', ...
    'FontSize', 10);

uicontrol(panel, 'Style', 'text', ...
    'String', 'Camera Preset', ...
    'Units', 'normalized', ...
    'Position', [0.08 0.84 0.84 0.035], ...
    'BackgroundColor', [0.12 0.12 0.12], ...
    'ForegroundColor', 'w', ...
    'FontSize', 11, ...
    'FontWeight', 'bold', ...
    'HorizontalAlignment', 'left');

cameraNames = {'Default 3D'};
for k = 1:Nsat
    cameraNames{end+1} = ['Plane View - ' sat(k).name]; %#ok<AGROW>
end

cameraPopup = uicontrol(panel, ...
    'Style', 'popupmenu', ...
    'String', cameraNames, ...
    'Value', 1, ...
    'Units', 'normalized', ...
    'Position', [0.08 0.80 0.84 0.04], ...
    'BackgroundColor', 'w', ...
    'ForegroundColor', 'k', ...
    'FontSize', 10, ...
    'Callback', @(~,~)applyCameraPreset());

uicontrol(panel, 'Style', 'text', ...
    'String', 'Orbit Display', ...
    'Units', 'normalized', ...
    'Position', [0.08 0.745 0.84 0.03], ...
    'BackgroundColor', [0.12 0.12 0.12], ...
    'ForegroundColor', 'w', ...
    'FontSize', 11, ...
    'FontWeight', 'bold', ...
    'HorizontalAlignment', 'left');

orbitGlobalCheckbox = uicontrol(panel, ...
    'Style', 'checkbox', ...
    'String', 'Show all orbit lines', ...
    'Value', 1, ...
    'Units', 'normalized', ...
    'Position', [0.08 0.71 0.84 0.04], ...
    'BackgroundColor', [0.12 0.12 0.12], ...
    'ForegroundColor', [0.95 0.95 0.95], ...
    'FontSize', 10, ...
    'Callback', @(~,~)applyAllVisibility());

uicontrol(panel, 'Style', 'text', ...
    'String', 'Show / Hide Satellites', ...
    'Units', 'normalized', ...
    'Position', [0.08 0.665 0.84 0.035], ...
    'BackgroundColor', [0.12 0.12 0.12], ...
    'ForegroundColor', 'w', ...
    'FontSize', 11, ...
    'FontWeight', 'bold', ...
    'HorizontalAlignment', 'left');

%% objects
orbitLines = gobjects(Nsat,1);
satPoints  = gobjects(Nsat,1);
satLabels  = gobjects(Nsat,1);
checkBoxes = gobjects(Nsat,1);

visibleFlag = true(Nsat,1);

for k = 1:Nsat
    xyz = orbitXYZ{k};

    orbitLines(k) = plot3(ax, xyz(1,:), xyz(2,:), xyz(3,:), ...
        '-', 'Color', sat(k).color * 0.7 + 0.2, 'LineWidth', 1.0, 'Visible', 'on');

    satPoints(k) = plot3(ax, NaN, NaN, NaN, 'o', ...
        'MarkerFaceColor', sat(k).color, ...
        'MarkerEdgeColor', 'w', ...
        'MarkerSize', 7, ...
        'Visible', 'on');

    satLabels(k) = text(ax, NaN, NaN, NaN, ['  ' sat(k).name], ...
        'Color', sat(k).color, ...
        'FontSize', 9, ...
        'FontWeight', 'bold', ...
        'Visible', 'on');

    ypos = 0.625 - (k-1)*0.055;
    checkBoxes(k) = uicontrol(panel, ...
        'Style', 'checkbox', ...
        'String', sat(k).name, ...
        'Value', 1, ...
        'Units', 'normalized', ...
        'Position', [0.08 ypos 0.84 0.038], ...
        'BackgroundColor', [0.12 0.12 0.12], ...
        'ForegroundColor', sat(k).color, ...
        'FontSize', 9.5, ...
        'Callback', @(src,~)toggleSatellite(src, k));
end

uicontrol(panel, 'Style', 'text', ...
    'String', sprintf(['说明:\n' ...
                       '新增两颗 HEO:\n' ...
                       'MOLNIYA 3-50 与 Sirius FM-2\n' ...
                       '可在相机预设中查看各自轨道平面\n\n' ...
                       'High   = 9600x 真实时间流速\n' ...
                       'Medium = 4800x 真实时间流速\n' ...
                       'Low    = 2400x 真实时间流速']), ...
    'Units', 'normalized', ...
    'Position', [0.08 0.03 0.84 0.09], ...
    'BackgroundColor', [0.12 0.12 0.12], ...
    'ForegroundColor', [0.9 0.9 0.9], ...
    'FontSize', 9.2, ...
    'HorizontalAlignment', 'left');

%% initial positions
simTime = 0;
wallClock = tic;
lastWall = toc(wallClock);

for k = 1:Nsat
    r = getPositionECI(simTime, sat(k), mu);
    set(satPoints(k), 'XData', r(1), 'YData', r(2), 'ZData', r(3));
    set(satLabels(k), 'Position', r.');
end

applyAllVisibility();
applyCameraPreset();

%% main loop
while ishandle(fig)
    currentWall = toc(wallClock);
    wallDt = currentWall - lastWall;
    lastWall = currentWall;

    speedMode = get(speedPopup, 'Value');
    switch speedMode
        case 1
            simDt = 9600 * wallDt;
        case 2
            simDt = 4800 * wallDt;
        case 3
            simDt = 2400 * wallDt;
        otherwise
            simDt = 9600 * wallDt;
    end

    simTime = simTime + simDt;

    for k = 1:Nsat
        r = getPositionECI(simTime, sat(k), mu);
        set(satPoints(k), 'XData', r(1), 'YData', r(2), 'ZData', r(3));
        set(satLabels(k), 'Position', r.');
        applySingleVisibility(k);
    end

    simHour = simTime / 3600;
    set(titleHandle, 'String', sprintf('Interactive 3D Multi-Satellite Scene  |  t = %.2f h', simHour));

    drawnow limitrate;
end

%% nested functions

    function toggleSatellite(src, idx)
        visibleFlag(idx) = logical(get(src, 'Value'));

        if get(cameraPopup, 'Value') ~= 1
            set(cameraPopup, 'Value', 1);
            applyDefaultCamera();
        end

        applySingleVisibility(idx);
    end

    function applySingleVisibility(idx)
        if visibleFlag(idx)
            satVis = 'on';
        else
            satVis = 'off';
        end

        set(satPoints(idx), 'Visible', satVis);
        set(satLabels(idx), 'Visible', satVis);

        orbitMasterOn = logical(get(orbitGlobalCheckbox, 'Value'));
        if orbitMasterOn && visibleFlag(idx)
            orbitVis = 'on';
        else
            orbitVis = 'off';
        end
        set(orbitLines(idx), 'Visible', orbitVis);
    end

    function applyAllVisibility()
        for ii = 1:Nsat
            applySingleVisibility(ii);
        end
    end

    function applyDefaultCamera()
        camtarget(ax, [0 0 0]);
        campos(ax, axisLim * [1.4 1.0 0.8]);
        camup(ax, [0 0 1]);
        camproj(ax, 'orthographic');
    end

    function applyCameraPreset()
        mode = get(cameraPopup, 'Value');

        if mode == 1
            applyDefaultCamera();
            applyAllVisibility();
            return;
        end

        satIdx = mode - 1;

        visibleFlag(:) = false;
        visibleFlag(satIdx) = true;
        for ii = 1:Nsat
            set(checkBoxes(ii), 'Value', visibleFlag(ii));
        end

        set(orbitGlobalCheckbox, 'Value', 1);
        applyAllVisibility();

        Q = rotz_local(sat(satIdx).raan) * rotx_local(sat(satIdx).i) * rotz_local(sat(satIdx).argp);
        nVec = Q * [0;0;1];
        pVec = Q * [1;0;0];

        nVec = nVec / norm(nVec);
        pVec = pVec / norm(pVec);

        camDist = axisLim * 2.0;
        camtarget(ax, [0 0 0]);
        campos(ax, (camDist * nVec).');
        camup(ax, pVec.');
        camproj(ax, 'orthographic');
    end

    function r_eci = getPositionECI(t, satItem, muValue)
        n = sqrt(muValue / satItem.a^3);
        M = deg2rad(satItem.M0) + n * t;
        M = mod(M, 2*pi);

        E = solveKepler_local(M, satItem.e);
        nu = 2 * atan2( sqrt(1+satItem.e)*sin(E/2), sqrt(1-satItem.e)*cos(E/2) );
        r  = satItem.a * (1 - satItem.e*cos(E));

        r_pf = [r*cos(nu); r*sin(nu); 0];
        Q = rotz_local(satItem.raan) * rotx_local(satItem.i) * rotz_local(satItem.argp);
        r_eci = Q * r_pf;
    end

    function E = solveKepler_local(M, e)
        E = M;
        for it = 1:30
            f  = E - e*sin(E) - M;
            fp = 1 - e*cos(E);
            dE = -f / fp;
            E  = E + dE;
            if abs(dE) < 1e-12
                break;
            end
        end
    end

    function R = rotx_local(a_deg)
        a = deg2rad(a_deg);
        R = [1 0 0;
             0 cos(a) -sin(a);
             0 sin(a)  cos(a)];
    end

    function R = rotz_local(a_deg)
        a = deg2rad(a_deg);
        R = [ cos(a) -sin(a) 0;
              sin(a)  cos(a) 0;
              0       0      1];
    end

end