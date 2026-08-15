// =========================================================
//  electronics_experiments.sci
//  Electronics Lab simulations for Scilab Virtual Lab (SVL).
// =========================================================

function RCCircuit()
    C = SVL_Config();
    fig = SVL_NewWindow('Electronics Lab - RC Circuit');
    SVL_AddBreadcrumb(fig, 'Electronics Lab > RC Circuit');
    SVL_AddTitle(fig, 'RC CIRCUIT', 'Observe capacitor charging in a resistor-capacitor circuit.');

    SVL_AddInput(fig, 'Supply voltage Vs (V, 1-24)', 'rc_vs', '5', 470);
    SVL_AddInput(fig, 'Resistance R (ohm, 100-10000)', 'rc_r', '1000', 425);
    SVL_AddInput(fig, 'Capacitance C (uF, 1-1000)', 'rc_c', '100', 380);
    SVL_AddInput(fig, 'Duration (s, 0.1-10)', 'rc_time', '2', 335);

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Run RC Circuit', ...
        'Position', [80, 270, 200, 44], 'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, ...
        'FontName', C.FontName, 'FontWeight', 'bold', 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_RunRCCircuit();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [300, 270, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''rc_vs'';''rc_r'';''rc_c'';''rc_time''], [''5'';''1000'';''100'';''2'']); SVL_RunRCCircuit();');

    SVL_AddExperimentAxes('rc_axes');
    SVL_AddResultBox(fig, 'rc_result');
    SVL_AddTheoryButton(fig, 'SVL_TheoryRCCircuit();');
    SVL_AddLabBackButton(fig, '<< Back to Electronics', 'close(gcf()); ElectronicsLab();');
    SVL_RunRCCircuit();
endfunction

function SVL_RunRCCircuit()
    Vs = SVL_ReadNumber('rc_vs', 5);
    R = SVL_ReadNumber('rc_r', 1000);
    Cuf = SVL_ReadNumber('rc_c', 100);
    totalTime = SVL_ReadNumber('rc_time', 2);
    if R <= 0 then R = 1000; end
    if Cuf <= 0 then Cuf = 100; end
    if totalTime <= 0 then totalTime = 2; end

    Cfarad = Cuf * 1e-6;
    tau = R * Cfarad;
    t = linspace(0, totalTime, 400);
    vc = Vs * (1 - exp(-t / tau));
    i = (Vs / R) * exp(-t / tau);

    SVL_ClearAxes('rc_axes');
    plot(t, vc, 'b-', t, i*1000, 'r-');
    xgrid();
    xlabel('Time (s)');
    ylabel('Voltage (V) / Current (mA)');
    xtitle('RC charging response');
    legend(['Vc(t)'; 'i(t) in mA']);

    result = msprintf('Formula: Vc=Vs(1-exp(-t/RC)) | tau=RC: %.4f s | Final Vc approx: %.2f V', tau, vc($));
    SVL_SetResult('rc_result', result);
endfunction

function SVL_TheoryRCCircuit()
    lines = ['An RC circuit stores energy in the capacitor while current flows through the resistor.'; ...
             'During charging, capacitor voltage rises quickly at first and then approaches the supply voltage.'; ...
             'Formula: Vc(t) = Vs(1 - exp(-t/RC)), and tau = RC is the time constant.'; ...
             'Vs is supply voltage, R limits current, C controls stored charge, and duration controls the plotted time.'];
    SVL_ShowTheory('Theory: RC Circuit', lines);
endfunction

function RLCCircuit()
    C = SVL_Config();
    fig = SVL_NewWindow('Electronics Lab - RLC Circuit');
    SVL_AddBreadcrumb(fig, 'Electronics Lab > RLC Circuit');
    SVL_AddTitle(fig, 'RLC CIRCUIT', 'Explore damped oscillation in a series RLC circuit.');

    SVL_AddInput(fig, 'Supply voltage Vs (V, 1-24)', 'rlc_vs', '5', 470);
    SVL_AddInput(fig, 'Resistance R (ohm, 1-500)', 'rlc_r', '20', 425);
    SVL_AddInput(fig, 'Inductance L (mH, 1-500)', 'rlc_l', '100', 380);
    SVL_AddInput(fig, 'Capacitance C (uF, 1-1000)', 'rlc_c', '100', 335);

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Run RLC Circuit', ...
        'Position', [80, 270, 200, 44], 'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, ...
        'FontWeight', 'bold', 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_RunRLCCircuit();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [300, 270, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''rlc_vs'';''rlc_r'';''rlc_l'';''rlc_c''], [''5'';''20'';''100'';''100'']); SVL_RunRLCCircuit();');

    SVL_AddExperimentAxes('rlc_axes');
    SVL_AddResultBox(fig, 'rlc_result');
    SVL_AddTheoryButton(fig, 'SVL_TheoryRLCCircuit();');
    SVL_AddLabBackButton(fig, '<< Back to Electronics', 'close(gcf()); ElectronicsLab();');
    SVL_RunRLCCircuit();
endfunction

function SVL_RunRLCCircuit()
    Vs = SVL_ReadNumber('rlc_vs', 5);
    R = SVL_ReadNumber('rlc_r', 20);
    Lmh = SVL_ReadNumber('rlc_l', 100);
    Cuf = SVL_ReadNumber('rlc_c', 100);
    if R <= 0 then R = 20; end
    if Lmh <= 0 then Lmh = 100; end
    if Cuf <= 0 then Cuf = 100; end

    L = Lmh * 1e-3;
    Cfarad = Cuf * 1e-6;
    alpha = R / (2*L);
    w0 = 1 / sqrt(L*Cfarad);
    wd2 = w0^2 - alpha^2;
    if wd2 <= 0 then wd2 = 0.0001; end
    wd = sqrt(wd2);
    t = linspace(0, 0.25, 600);
    i = (Vs/(L*wd)) * exp(-alpha*t) .* sin(wd*t);

    SVL_ClearAxes('rlc_axes');
    plot(t, i, 'b-');
    xgrid();
    xlabel('Time (s)');
    ylabel('Current (A)');
    xtitle('Series RLC damped response');

    result = msprintf('Formula: w0=1/sqrt(LC), alpha=R/(2L) | w0: %.2f rad/s | alpha: %.2f | wd: %.2f rad/s', w0, alpha, wd);
    SVL_SetResult('rlc_result', result);
endfunction

function SVL_TheoryRLCCircuit()
    lines = ['An RLC circuit combines resistance, inductance, and capacitance, so it can oscillate and decay.'; ...
             'The inductor and capacitor exchange energy while the resistor removes energy as heat.'; ...
             'Formula: w0 = 1/sqrt(LC), alpha = R/(2L), and wd = sqrt(w0^2 - alpha^2).'; ...
             'R controls damping, L stores magnetic energy, C stores electric energy, and Vs sets input strength.'];
    SVL_ShowTheory('Theory: RLC Circuit', lines);
endfunction

function FilterResponse()
    C = SVL_Config();
    fig = SVL_NewWindow('Electronics Lab - Filter Response');
    SVL_AddBreadcrumb(fig, 'Electronics Lab > Filter Response');
    SVL_AddTitle(fig, 'FILTER RESPONSE', 'Compare RC low-pass and high-pass frequency response.');

    SVL_AddInput(fig, 'Resistance R (ohm, 100-10000)', 'fr_r', '1000', 470);
    SVL_AddInput(fig, 'Capacitance C (uF, 0.01-100)', 'fr_c', '0.1', 425);
    SVL_AddDropdown(fig, 'Filter type', 'fr_type', 'Low-pass|High-pass', 1, 380);

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Run Filter Response', ...
        'Position', [80, 300, 200, 44], 'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, ...
        'FontWeight', 'bold', 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_RunFilterResponse();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [300, 300, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''fr_r'';''fr_c''], [''1000'';''0.1'']); hft = findobj(''Tag'',''fr_type''); hft(1).value = 1; SVL_RunFilterResponse();');

    SVL_AddExperimentAxes('fr_axes');
    SVL_AddResultBox(fig, 'fr_result');
    SVL_AddTheoryButton(fig, 'SVL_TheoryFilterResponse();');
    SVL_AddLabBackButton(fig, '<< Back to Electronics', 'close(gcf()); ElectronicsLab();');
    SVL_RunFilterResponse();
endfunction

function SVL_RunFilterResponse()
    R = SVL_ReadNumber('fr_r', 1000);
    Cuf = SVL_ReadNumber('fr_c', 0.1);
    filterType = SVL_ReadDropdown('fr_type', 1);
    if R <= 0 then R = 1000; end
    if Cuf <= 0 then Cuf = 0.1; end
    Cfarad = Cuf * 1e-6;
    fc = 1 / (2*%pi*R*Cfarad);

    f = linspace(1, 10000, 600);
    ratio = f / fc;
    if filterType == 2 then
        mag = ratio ./ sqrt(1 + ratio.^2);
        label = 'High-pass';
        formula = '|H|=(f/fc)/sqrt(1+(f/fc)^2)';
    else
        mag = 1 ./ sqrt(1 + ratio.^2);
        label = 'Low-pass';
        formula = '|H|=1/sqrt(1+(f/fc)^2)';
    end

    SVL_ClearAxes('fr_axes');
    plot(f, mag, 'b-');
    xgrid();
    xlabel('Frequency (Hz)');
    ylabel('Magnitude');
    xtitle(label + ' RC filter response');

    result = msprintf('Formula: fc=1/(2*pi*RC), %s | Cutoff frequency: %.2f Hz | Type: %s', formula, fc, label);
    SVL_SetResult('fr_result', result);
endfunction

function SVL_TheoryFilterResponse()
    lines = ['A filter changes signal amplitude depending on frequency.'; ...
             'A low-pass filter keeps low frequencies and reduces high frequencies; a high-pass filter does the opposite.'; ...
             'Formula: fc = 1/(2*pi*RC), with response based on the ratio f/fc.'; ...
             'R and C set the cutoff frequency, while filter type chooses low-pass or high-pass behavior.'];
    SVL_ShowTheory('Theory: Filter Response', lines);
endfunction
