// =========================================================
//  utilities_lab.sci
//  Utilities — placeholder shell for general-purpose tools
//  (unit converters, quick calculators, etc.)
// =========================================================

function UtilitiesLab()
    C = SVL_Config();
    fig = SVL_NewWindow('Utilities');
    SVL_AddBreadcrumb(fig, 'Home > Utilities');

    SVL_AddTitle(fig, 'UTILITIES', 'Handy tools & calculators');

    experiments = [ 'Unit Converter'; ...
                     'Scientific Calculator'; ...
                     'Data Import (CSV) Viewer' ];

    callbacks = [ 'close(gcf()); UnitConverter();'; ...
                    'close(gcf()); Calculator();'; ...
                  'close(gcf()); CSVViewer();'];

    SVL_AddButtonStack(fig, experiments, callbacks, C.WinHeight-150,C.UtilitiesColor);

    SVL_AddBackButton(fig);
endfunction
