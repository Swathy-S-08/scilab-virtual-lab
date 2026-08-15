// =========================================================
//  physics_experiments.sci
//  Physics Lab simulations for Scilab Virtual Lab (SVL).
// =========================================================

function ProjectileMotion()
    C = SVL_Config();
    fig = SVL_NewWindow('Physics Lab - Projectile Motion');
    SVL_AddBreadcrumb(fig, 'Physics Lab > Projectile Motion');

    SVL_AddTitle(fig, 'PROJECTILE MOTION', 'Set launch conditions, then plot the trajectory.');

    SVL_AddInput(fig, 'Initial speed u (m/s, 1-100)', 'pm_speed', '30', 470);
    SVL_AddInput(fig, 'Launch angle theta (deg, 0-90)', 'pm_angle', '45', 425);
    SVL_AddInput(fig, 'Initial height h (m, 0-50)', 'pm_height', '0', 380);
    SVL_AddInput(fig, 'Gravity g (m/s^2, 1-20)', 'pm_gravity', '9.81', 335);

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Run Projectile Motion', ...
        'Position', [80, 270, 200, 44], ...
        'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, 'FontName', C.FontName, 'FontWeight', 'bold', ...
        'FontSize', C.ButtonFontSize, 'Callback', 'SVL_RunProjectileMotion();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [300, 270, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''pm_speed'';''pm_angle'';''pm_height'';''pm_gravity''], [''30'';''45'';''0'';''9.81'']); SVL_RunProjectileMotion();');
        
    SVL_AddExperimentAxes('pm_axes');
    SVL_AddResultBox(fig, 'pm_result');
    SVL_AddTheoryButton(fig, 'SVL_TheoryProjectileMotion();');
    SVL_AddPhysicsBackButton(fig);
    SVL_RunProjectileMotion();
endfunction

function SVL_RunProjectileMotion()
    u = SVL_ReadNumber('pm_speed', 30);
    angleDeg = SVL_ReadNumber('pm_angle', 45);
    h0 = SVL_ReadNumber('pm_height', 0);
    g = SVL_ReadNumber('pm_gravity', 9.81);

    if g <= 0 then
        g = 9.81;
    end

    theta = angleDeg * %pi / 180;
    uy = u * sin(theta);
    ux = u * cos(theta);
    disc = uy^2 + 2 * g * h0;
    if disc < 0 then
        disc = 0;
    end
    tf = (uy + sqrt(disc)) / g;
    if tf <= 0 then
        tf = 1;
    end

    t = linspace(0, tf, 250);
    x = ux * t;
    y = h0 + uy * t - 0.5 * g * t.^2;
    y(y < 0) = 0;

    SVL_ClearAxes('pm_axes');
    plot(x, y, 'b-');
    xgrid();
    xlabel('Horizontal distance (m)');
    ylabel('Height (m)');
    xtitle('Projectile trajectory');

    maxHeight = h0 + (uy^2) / (2 * g);
    rangeValue = ux * tf;
    result = msprintf('Formula: x=u cos(theta)t, y=h+u sin(theta)t-0.5gt^2 | Time: %.2f s | Max height: %.2f m | Range: %.2f m', tf, maxHeight, rangeValue);
    SVL_SetResult('pm_result', result);
endfunction

function SVL_TheoryProjectileMotion()
    lines = ['Projectile motion describes an object launched into the air under gravity.'; ...
             'Horizontal velocity stays constant while vertical velocity changes due to acceleration g.'; ...
             'Formula: x = u cos(theta)t and y = h + u sin(theta)t - 0.5gt^2.'; ...
             'u is launch speed, theta is launch angle, h is starting height, and g is gravitational acceleration.'];
    SVL_ShowTheory('Theory: Projectile Motion', lines);
endfunction

function Pendulum()
    C = SVL_Config();
    fig = SVL_NewWindow('Physics Lab - Pendulum');
    SVL_AddBreadcrumb(fig, 'Physics Lab > Pendulum');

    SVL_AddTitle(fig, 'SIMPLE PENDULUM', 'Small-angle pendulum model with angular displacement plot.');

    SVL_AddInput(fig, 'Length L (m, 0.1-5)', 'pend_length', '1', 470);
    SVL_AddInput(fig, 'Initial angle (deg, 1-30)', 'pend_angle', '15', 425);
    SVL_AddInput(fig, 'Gravity g (m/s^2, 1-20)', 'pend_gravity', '9.81', 380);
    SVL_AddInput(fig, 'Simulation time (s, 2-30)', 'pend_time', '10', 335);

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Run Pendulum', ...
        'Position', [80, 270, 200, 44], ...
        'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, 'FontName', C.FontName, 'FontWeight', 'bold', ...
        'FontSize', C.ButtonFontSize, 'Callback', 'SVL_RunPendulum();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [300, 270, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''pend_length'';''pend_angle'';''pend_gravity'';''pend_time''], [''1'';''15'';''9.81'';''10'']); SVL_RunPendulum();');

    SVL_AddExperimentAxes('pend_axes');
    SVL_AddResultBox(fig, 'pend_result');
    SVL_AddTheoryButton(fig, 'SVL_TheoryPendulum();');
    SVL_AddPhysicsBackButton(fig);
    SVL_RunPendulum();
endfunction

function SVL_RunPendulum()
    L = SVL_ReadNumber('pend_length', 1);
    theta0Deg = SVL_ReadNumber('pend_angle', 15);
    g = SVL_ReadNumber('pend_gravity', 9.81);
    totalTime = SVL_ReadNumber('pend_time', 10);

    if L <= 0 then L = 1; end
    if g <= 0 then g = 9.81; end
    if totalTime <= 0 then totalTime = 10; end

    theta0 = theta0Deg * %pi / 180;
    omega = sqrt(g / L);
    period = 2 * %pi / omega;

    t = linspace(0, totalTime, 350);
    theta = theta0 * cos(omega * t);

    SVL_ClearAxes('pend_axes');
    plot(t, theta * 180 / %pi, 'm-');
    xgrid();
    xlabel('Time (s)');
    ylabel('Angle (degrees)');
    xtitle('Pendulum angular displacement');

    result = msprintf('Formula: T=2*pi*sqrt(L/g) | Computed T: %.2f s | omega=sqrt(g/L): %.2f rad/s | Small-angle model', period, omega);
    SVL_SetResult('pend_result', result);
endfunction

function SVL_TheoryPendulum()
    lines = ['A simple pendulum converts gravitational potential energy and kinetic energy as it swings.'; ...
             'For small angles, the motion is close to simple harmonic motion.'; ...
             'Formula: T = 2*pi*sqrt(L/g), where T is the time for one complete swing.'; ...
             'L is string length, initial angle sets starting displacement, and g controls how strongly gravity restores the motion.'];
    SVL_ShowTheory('Theory: Simple Pendulum', lines);
endfunction

function SHM()
    C = SVL_Config();
    fig = SVL_NewWindow('Physics Lab - Simple Harmonic Motion');
    SVL_AddBreadcrumb(fig, 'Physics Lab > Simple Harmonic Motion');

    SVL_AddTitle(fig, 'SIMPLE HARMONIC MOTION', 'Explore displacement, velocity, and acceleration.');

    SVL_AddInput(fig, 'Amplitude A (m, 0.1-10)', 'shm_amp', '2', 470);
    SVL_AddInput(fig, 'Angular freq omega (rad/s, 0.5-20)', 'shm_omega', '3', 425);
    SVL_AddInput(fig, 'Phase phi (deg, 0-360)', 'shm_phase', '0', 380);
    SVL_AddInput(fig, 'Simulation time (s, 2-30)', 'shm_time', '8', 335);

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Run SHM', ...
        'Position', [80, 270, 200, 44], ...
        'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, 'FontWeight', 'bold', 'FontName', C.FontName, ...
        'FontSize', C.ButtonFontSize, 'Callback', 'SVL_RunSHM();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [300, 270, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''shm_amp'';''shm_omega'';''shm_phase'';''shm_time''], [''2'';''3'';''0'';''8'']); SVL_RunSHM();');

    SVL_AddExperimentAxes('shm_axes');
    SVL_AddResultBox(fig, 'shm_result');
    SVL_AddTheoryButton(fig, 'SVL_TheorySHM();');
    SVL_AddPhysicsBackButton(fig);
    SVL_RunSHM();
endfunction

function SVL_RunSHM()
    A = SVL_ReadNumber('shm_amp', 2);
    omega = SVL_ReadNumber('shm_omega', 3);
    phaseDeg = SVL_ReadNumber('shm_phase', 0);
    totalTime = SVL_ReadNumber('shm_time', 8);

    if omega <= 0 then omega = 3; end
    if totalTime <= 0 then totalTime = 8; end

    phi = phaseDeg * %pi / 180;
    t = linspace(0, totalTime, 400);
    x = A * cos(omega * t + phi);
    v = -A * omega * sin(omega * t + phi);
    a = -A * omega^2 * cos(omega * t + phi);

    SVL_ClearAxes('shm_axes');
    plot(t, x, 'b-', t, v, 'g-', t, a, 'r-');
    xgrid();
    xlabel('Time (s)');
    ylabel('Value');
    xtitle('SHM: displacement, velocity, acceleration');
    legend(['x(t)'; 'v(t)'; 'a(t)']);

    period = 2 * %pi / omega;
    result = msprintf('Formula: x=A cos(omega*t+phi) | T=2*pi/omega: %.2f s | Max speed: %.2f m/s | Max accel: %.2f m/s^2', period, abs(A * omega), abs(A * omega^2));
    SVL_SetResult('shm_result', result);
endfunction

function SVL_TheorySHM()
    lines = ['Simple harmonic motion happens when acceleration is proportional to displacement and points toward equilibrium.'; ...
             'The object repeatedly moves through the same positions with a fixed period.'; ...
             'Formula: x = A cos(omega*t + phi), v = -A omega sin(omega*t + phi), and a = -omega^2 x.'; ...
             'A is amplitude, omega is angular frequency, phi is phase, and time controls how much of the motion is shown.'];
    SVL_ShowTheory('Theory: Simple Harmonic Motion', lines);
endfunction

function CircularMotion()
    C = SVL_Config();
    fig = SVL_NewWindow('Physics Lab - Circular Motion');
    SVL_AddBreadcrumb(fig, 'Physics Lab > Circular Motion');

    SVL_AddTitle(fig, 'CIRCULAR MOTION', 'Plot circular path and current position at time t.');

    SVL_AddInput(fig, 'Radius r (m, 0.5-20)', 'cm_radius', '3', 470);
    SVL_AddInput(fig, 'Speed v (m/s, 0.1-50)', 'cm_speed', '4', 425);
    SVL_AddInput(fig, 'Time t (s, 0-30)', 'cm_time', '2', 380);
    SVL_AddInput(fig, 'Mass m (kg, 0.1-20)', 'cm_mass', '1', 335);

   uicontrol(fig, 'Style', 'pushbutton', 'String', 'Run Circular Motion', ...
        'Position', [80, 270, 200, 44], ...
        'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, 'FontWeight', 'bold', 'FontName', C.FontName, ...
        'FontSize', C.ButtonFontSize, 'Callback', 'SVL_RunCircularMotion();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [300, 270, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''cm_radius'';''cm_speed'';''cm_time'';''cm_mass''], [''3'';''4'';''2'';''1'']); SVL_RunCircularMotion();');

    SVL_AddExperimentAxes('cm_axes');
    SVL_AddResultBox(fig, 'cm_result');
    SVL_AddTheoryButton(fig, 'SVL_TheoryCircularMotion();');
    SVL_AddPhysicsBackButton(fig);
    SVL_RunCircularMotion();
endfunction

function SVL_RunCircularMotion()
    r = SVL_ReadNumber('cm_radius', 3);
    v = SVL_ReadNumber('cm_speed', 4);
    timeValue = SVL_ReadNumber('cm_time', 2);
    m = SVL_ReadNumber('cm_mass', 1);

    if r <= 0 then r = 3; end
    if m <= 0 then m = 1; end

    omega = v / r;
    theta = omega * timeValue;
    aC = v^2 / r;
    forceC = m * aC;

    pathTheta = linspace(0, 2 * %pi, 300);
    x = r * cos(pathTheta);
    y = r * sin(pathTheta);
    px = r * cos(theta);
    py = r * sin(theta);

    SVL_ClearAxes('cm_axes');
    plot(x, y, 'b-', px, py, 'ro');
    gca().isoview = 'on';
    xgrid();
    xlabel('x position (m)');
    ylabel('y position (m)');
    xtitle('Circular path and position');

    result = msprintf('Formula: omega=v/r, a_c=v^2/r, F_c=ma_c | omega: %.2f rad/s | a_c: %.2f m/s^2 | F_c: %.2f N', omega, aC, forceC);
    SVL_SetResult('cm_result', result);
endfunction

function SVL_TheoryCircularMotion()
    lines = ['Circular motion keeps an object moving around a fixed center at radius r.'; ...
             'Even at constant speed, velocity changes direction, so the object has centripetal acceleration.'; ...
             'Formula: omega = v/r, a_c = v^2/r, and F_c = m a_c.'; ...
             'r is path radius, v is tangential speed, t chooses the plotted position, and m affects the required force.'];
    SVL_ShowTheory('Theory: Circular Motion', lines);
endfunction
