// =========================================================
//  math_experiments.sci
//  Mathematics Lab simulations for Scilab Virtual Lab (SVL).
// =========================================================

function FourierSeries()
    C = SVL_Config();
    fig = SVL_NewWindow('Mathematics Lab - Fourier Series');
    SVL_AddBreadcrumb(fig, 'Mathematics Lab > Fourier Series');
    SVL_AddTitle(fig, 'FOURIER SERIES', 'Approximate a square wave using sine harmonics.');

    SVL_AddInput(fig, 'Odd harmonics N (count, 1-25)', 'fs_terms', '7', 470);
    SVL_AddInput(fig, 'Amplitude A (unit, 0.1-10)', 'fs_amp', '1', 425);
    SVL_AddInput(fig, 'Cycles shown (count, 1-5)', 'fs_cycles', '2', 380);

   uicontrol(fig, 'Style', 'pushbutton', 'String', 'Run Fourier Series', ...
        'Position', [80, 300, 200, 44], 'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, 'FontWeight', 'bold', ...
        'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_RunFourierSeries();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [300, 300, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''fs_terms'';''fs_amp'';''fs_cycles''], [''7'';''1'';''2'']); SVL_RunFourierSeries();');

    SVL_AddExperimentAxes('fs_axes');
    SVL_AddResultBox(fig, 'fs_result');
    SVL_AddTheoryButton(fig, 'SVL_TheoryFourierSeries();');
    SVL_AddLabBackButton(fig, '<< Back to Math Lab', 'close(gcf()); MathLab();');
    SVL_RunFourierSeries();
endfunction

function SVL_RunFourierSeries()
    N = round(SVL_ReadNumber('fs_terms', 7));
    A = SVL_ReadNumber('fs_amp', 1);
    cycles = round(SVL_ReadNumber('fs_cycles', 2));
    if N < 1 then N = 1; end
    if N > 25 then N = 25; end
    if cycles < 1 then cycles = 1; end
    if cycles > 5 then cycles = 5; end

    t = linspace(-%pi * cycles, %pi * cycles, 800);
    y = zeros(t);
    for n = 1:N
        k = 2*n - 1;
        y = y + (4*A/%pi) * sin(k*t) / k;
    end

    SVL_ClearAxes('fs_axes');
    plot(t, y, 'b-');
    xgrid();
    xlabel('Angle t (rad)');
    ylabel('Approximation');
    xtitle('Square wave Fourier approximation');

    result = msprintf('Formula: f(t)=(4A/pi)*sum sin((2n-1)t)/(2n-1) | Odd harmonics: %d | A: %.2f', N, A);
    SVL_SetResult('fs_result', result);
endfunction

function SVL_TheoryFourierSeries()
    lines = ['A Fourier series represents a repeating signal as a sum of sine and cosine waves.'; ...
             'Adding more harmonics usually makes the approximation closer to the target waveform.'; ...
             'Formula for a square wave: f(t) = (4A/pi) * sum sin((2n-1)t)/(2n-1).'; ...
             'N controls how many odd harmonics are used, A controls amplitude, and cycles controls the displayed interval.'];
    SVL_ShowTheory('Theory: Fourier Series', lines);
endfunction

function MatrixTransformations()
    C = SVL_Config();
    fig = SVL_NewWindow('Mathematics Lab - Matrix Transformations');
    SVL_AddBreadcrumb(fig, 'Mathematics Lab > Matrix Transformations');
    SVL_AddTitle(fig, 'MATRIX TRANSFORMATIONS', 'Apply rotation and scaling to a square.');

    SVL_AddInput(fig, 'Rotation angle (deg, -180-180)', 'mt_angle', '35', 470);
    SVL_AddInput(fig, 'Scale factor s (0.2-4)', 'mt_scale', '1.4', 425);
    SVL_AddInput(fig, 'Shear factor k (-2-2)', 'mt_shear', '0.3', 380);

   uicontrol(fig, 'Style', 'pushbutton', 'String', 'Run Transformation', ...
        'Position', [80, 300, 200, 44], 'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, 'FontWeight', 'bold', ...
        'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_RunMatrixTransformations();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [300, 300, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''mt_angle'';''mt_scale'';''mt_shear''], [''35'';''1.4'';''0.3'']); SVL_RunMatrixTransformations();');

    SVL_AddExperimentAxes('mt_axes');
    SVL_AddResultBox(fig, 'mt_result');
    SVL_AddTheoryButton(fig, 'SVL_TheoryMatrixTransformations();');
    SVL_AddLabBackButton(fig, '<< Back to Math Lab', 'close(gcf()); MathLab();');
    SVL_RunMatrixTransformations();
endfunction

function SVL_RunMatrixTransformations()
    angleDeg = SVL_ReadNumber('mt_angle', 35);
    s = SVL_ReadNumber('mt_scale', 1.4);
    k = SVL_ReadNumber('mt_shear', 0.3);
    theta = angleDeg * %pi / 180;

    x = [0 1 1 0 0];
    y = [0 0 1 1 0];
    pts = [x; y];
    M = [s*cos(theta), -sin(theta)+k; sin(theta), s*cos(theta)];
    out = M * pts;

    SVL_ClearAxes('mt_axes');
    plot(x, y, 'b-', out(1, :), out(2, :), 'r-');
    gca().isoview = 'on';
    xgrid();
    xlabel('x');
    ylabel('y');
    xtitle('Original and transformed shape');
    legend(['Original'; 'Transformed']);

    detM = det(M);
    result = msprintf('Formula: [x2;y2]=M[x;y] | M=[%.2f %.2f; %.2f %.2f] | det(M)=%.2f', M(1,1), M(1,2), M(2,1), M(2,2), detM);
    SVL_SetResult('mt_result', result);
endfunction

function SVL_TheoryMatrixTransformations()
    lines = ['Matrix transformations move, rotate, scale, shear, or reflect points in the plane.'; ...
             'Each point is treated as a vector and multiplied by a transformation matrix.'; ...
             'Formula: [x2; y2] = M [x; y]. The determinant shows area scaling and orientation.'; ...
             'Angle controls rotation, scale controls size, and shear slants the shape sideways.'];
    SVL_ShowTheory('Theory: Matrix Transformations', lines);
endfunction

function NumericalMethods()
    C = SVL_Config();
    fig = SVL_NewWindow('Mathematics Lab - Numerical Methods');
    SVL_AddBreadcrumb(fig, 'Mathematics Lab > Numerical Methods');
    SVL_AddTitle(fig, 'NUMERICAL METHODS', 'Use Newton method to solve x^3 - x - 2 = 0.');

    SVL_AddInput(fig, 'Initial guess x0 (-5-5)', 'nm_guess', '1.5', 470);
    SVL_AddInput(fig, 'Iterations (count, 1-20)', 'nm_iter', '6', 425);

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Run Newton Method', ...
        'Position', [80, 345, 200, 44], 'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, 'FontWeight', 'bold', ...
        'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_RunNumericalMethods();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [300, 345, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''nm_guess'';''nm_iter''], [''1.5'';''6'']); SVL_RunNumericalMethods();');

    SVL_AddExperimentAxes('nm_axes');
    SVL_AddResultBox(fig, 'nm_result');
    SVL_AddTheoryButton(fig, 'SVL_TheoryNumericalMethods();');
    SVL_AddLabBackButton(fig, '<< Back to Math Lab', 'close(gcf()); MathLab();');
    SVL_RunNumericalMethods();
endfunction

function SVL_RunNumericalMethods()
    x0 = SVL_ReadNumber('nm_guess', 1.5);
    maxIter = round(SVL_ReadNumber('nm_iter', 6));
    if maxIter < 1 then maxIter = 1; end
    if maxIter > 20 then maxIter = 20; end

    x = x0;
    for i = 1:maxIter
        f = x^3 - x - 2;
        df = 3*x^2 - 1;
        if abs(df) < 0.0001 then
            df = 0.0001;
        end
        x = x - f/df;
    end

    xr = linspace(-3, 3, 400);
    yr = xr.^3 - xr - 2;
    SVL_ClearAxes('nm_axes');
    plot(xr, yr, 'b-', x, 0, 'ro');
    xgrid();
    xlabel('x');
    ylabel('f(x)');
    xtitle('Root of f(x)=x^3-x-2');

    result = msprintf('Formula: x_next=x-f(x)/f''(x) | f(x)=x^3-x-2 | Root approx: %.5f | Iterations: %d', x, maxIter);
    SVL_SetResult('nm_result', result);
endfunction

function SVL_TheoryNumericalMethods()
    lines = ['Numerical methods find approximate answers when exact algebra is difficult or inconvenient.'; ...
             'Newton method starts with a guess and repeatedly uses the tangent line to improve it.'; ...
             'Formula: x_next = x - f(x)/f''(x). Here f(x) = x^3 - x - 2.'; ...
             'The initial guess affects convergence, and iterations control how many refinements are made.'];
    SVL_ShowTheory('Theory: Numerical Methods', lines);
endfunction

function FunctionExplorer()
    C = SVL_Config();
    fig = SVL_NewWindow('Mathematics Lab - Function Explorer');
    SVL_AddBreadcrumb(fig, 'Mathematics Lab > Function Explorer');
    SVL_AddTitle(fig, 'FUNCTION EXPLORER', 'Plot and inspect a quadratic function.');

    SVL_AddInput(fig, 'a in ax^2+bx+c (-5-5)', 'fe_a', '1', 470);
    SVL_AddInput(fig, 'b in ax^2+bx+c (-10-10)', 'fe_b', '-2', 425);
    SVL_AddInput(fig, 'c in ax^2+bx+c (-20-20)', 'fe_c', '-3', 380);

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Run Function Explorer', ...
        'Position', [80, 300, 200, 44], 'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, 'FontWeight', 'bold', ...
        'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_RunFunctionExplorer();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [300, 300, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''fe_a'';''fe_b'';''fe_c''], [''1'';''-2'';''-3'']); SVL_RunFunctionExplorer();');

    SVL_AddExperimentAxes('fe_axes');
    SVL_AddResultBox(fig, 'fe_result');
    SVL_AddTheoryButton(fig, 'SVL_TheoryFunctionExplorer();');
    SVL_AddLabBackButton(fig, '<< Back to Math Lab', 'close(gcf()); MathLab();');
    SVL_RunFunctionExplorer();
endfunction

function SVL_RunFunctionExplorer()
    a = SVL_ReadNumber('fe_a', 1);
    b = SVL_ReadNumber('fe_b', -2);
    c = SVL_ReadNumber('fe_c', -3);
    if abs(a) < 0.0001 then a = 0.0001; end

    x = linspace(-10, 10, 500);
    y = a*x.^2 + b*x + c;
    xv = -b/(2*a);
    yv = a*xv^2 + b*xv + c;
    D = b^2 - 4*a*c;

    SVL_ClearAxes('fe_axes');
    plot(x, y, 'b-', xv, yv, 'ro');
    xgrid();
    xlabel('x');
    ylabel('f(x)');
    xtitle('Quadratic function and vertex');

    result = msprintf('Formula: f(x)=ax^2+bx+c | Vertex=(%.2f, %.2f) | Discriminant b^2-4ac=%.2f', xv, yv, D);
    SVL_SetResult('fe_result', result);
endfunction

function SVL_TheoryFunctionExplorer()
    lines = ['A quadratic function forms a parabola whose shape is controlled by coefficients a, b, and c.'; ...
             'The sign of a decides whether the parabola opens upward or downward.'; ...
             'Formula: f(x) = ax^2 + bx + c, vertex x = -b/(2a), discriminant D = b^2 - 4ac.'; ...
             'a controls curvature, b shifts the axis of symmetry, and c is the y-intercept.'];
    SVL_ShowTheory('Theory: Function Explorer', lines);
endfunction
