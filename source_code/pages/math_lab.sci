// =========================================================
//  math_lab.sci
//  Mathematics Lab — opens interactive math simulations.
// =========================================================

function MathLab()
    C = SVL_Config();
    fig = SVL_NewWindow('Mathematics Lab');
    SVL_AddBreadcrumb(fig, 'Home > Mathematics Lab');

    SVL_AddTitle(fig, 'MATHEMATICS LAB', 'Series, transforms & numerical methods');

    experiments = [ 'Fourier Series'; ...
                     'Matrix Transformations'; ...
                     'Numerical Methods'; ...
                     'Function Explorer' ];

    callbacks = [ 'close(gcf()); FourierSeries();'; ...
                  'close(gcf()); MatrixTransformations();'; ...
                  'close(gcf()); NumericalMethods();'; ...
                  'close(gcf()); FunctionExplorer();' ];

    SVL_AddButtonStack(fig, experiments, callbacks, C.WinHeight-150,C.MathColor);

    SVL_AddBackButton(fig);
endfunction
