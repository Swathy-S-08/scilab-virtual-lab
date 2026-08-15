// =========================================================
//  electronics_lab.sci
//  Electronics Lab — opens interactive circuit simulations.
// =========================================================

function ElectronicsLab()
    C = SVL_Config();
    fig = SVL_NewWindow('Electronics Lab');
    SVL_AddBreadcrumb(fig, 'Home > Electronics Lab');

    SVL_AddTitle(fig, 'ELECTRONICS LAB', 'Circuits & frequency response');

    experiments = [ 'RC Circuit'; ...
                     'RLC Circuit'; ...
                     'Filter Response' ];

    callbacks = [ 'close(gcf()); RCCircuit();'; ...
                  'close(gcf()); RLCCircuit();'; ...
                  'close(gcf()); FilterResponse();' ];

    SVL_AddButtonStack(fig, experiments, callbacks, C.WinHeight-150,C.ElectronicsColor);

    SVL_AddBackButton(fig);
endfunction
