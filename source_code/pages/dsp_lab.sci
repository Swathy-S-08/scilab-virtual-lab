// =========================================================
//  dsp_lab.sci
//  Signal Processing Lab — opens interactive signal simulations.
// =========================================================

function DSPLab()
    C = SVL_Config();
    fig = SVL_NewWindow('Signal Processing Lab');
    SVL_AddBreadcrumb(fig, 'Home > Signal Processing Lab');

    SVL_AddTitle(fig, 'SIGNAL PROCESSING LAB', 'Generate, transform & clean signals');

    experiments = [ 'Signal Generator'; ...
                     'FFT'; ...
                     'Noise Removal' ];

    callbacks = [ 'close(gcf()); SignalGenerator();'; ...
                  'close(gcf()); FFTExperiment();'; ...
                  'close(gcf()); NoiseRemoval();' ];

    SVL_AddButtonStack(fig, experiments, callbacks, C.WinHeight-150,C.DSPColor);

    SVL_AddBackButton(fig);
endfunction
