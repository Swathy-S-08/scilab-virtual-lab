// =========================================================
//  dsp_experiments.sci
//  Signal Processing Lab simulations for Scilab Virtual Lab (SVL).
// =========================================================

function SignalGenerator()
    C = SVL_Config();
    fig = SVL_NewWindow('Signal Processing Lab - Signal Generator');
    SVL_AddBreadcrumb(fig, 'Signal Processing Lab > Signal Generator');
    SVL_AddTitle(fig, 'SIGNAL GENERATOR', 'Create sine, square, or triangle signals.');

    SVL_AddInput(fig, 'Amplitude A (unit, 0.1-10)', 'sg_amp', '1', 470);
    SVL_AddInput(fig, 'Frequency f (Hz, 1-100)', 'sg_freq', '5', 425);
    SVL_AddInput(fig, 'Duration (s, 0.1-5)', 'sg_time', '1', 380);
    SVL_AddDropdown(fig, 'Wave type', 'sg_type', 'Sine|Square|Triangle', 1, 335);

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Run Signal Generator', ...
        'Position', [80, 270, 200, 44], 'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, ...
        'FontWeight', 'bold', 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_RunSignalGenerator();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [300, 270, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''sg_amp'';''sg_freq'';''sg_time''], [''1'';''5'';''1'']); hst = findobj(''Tag'',''sg_type''); hst(1).value = 1; SVL_RunSignalGenerator();');
        
    SVL_AddExperimentAxes('sg_axes');
    SVL_AddResultBox(fig, 'sg_result');
    SVL_AddTheoryButton(fig, 'SVL_TheorySignalGenerator();');
    SVL_AddLabBackButton(fig, '<< Back to DSP Lab', 'close(gcf()); DSPLab();');
    SVL_RunSignalGenerator();
endfunction

function SVL_RunSignalGenerator()
    A = SVL_ReadNumber('sg_amp', 1);
    f = SVL_ReadNumber('sg_freq', 5);
    totalTime = SVL_ReadNumber('sg_time', 1);
    waveType = SVL_ReadDropdown('sg_type', 1);
    if f <= 0 then f = 5; end
    if totalTime <= 0 then totalTime = 1; end

    Fs = 1000;
    t = linspace(0, totalTime, Fs*totalTime);
    if waveType == 2 then
        y = A * sign(sin(2*%pi*f*t));
        label = 'Square';
        formula = 'x=A sign(sin(2*pi*f*t))';
    elseif waveType == 3 then
        y = A * (2/%pi) * asin(sin(2*%pi*f*t));
        label = 'Triangle';
        formula = 'x=A*(2/pi)*asin(sin(2*pi*f*t))';
    else
        y = A * sin(2*%pi*f*t);
        label = 'Sine';
        formula = 'x=A sin(2*pi*f*t)';
    end

    SVL_ClearAxes('sg_axes');
    plot(t, y, 'b-');
    xgrid();
    xlabel('Time (s)');
    ylabel('Amplitude');
    xtitle(label + ' signal');

    result = msprintf('Formula: %s | Amplitude: %.2f | Frequency: %.2f Hz | Samples/s: %d', formula, A, f, Fs);
    SVL_SetResult('sg_result', result);
endfunction

function SVL_TheorySignalGenerator()
    lines = ['A signal generator creates standard waveforms used to test systems and understand time-domain behavior.'; ...
             'Sine waves are smooth single-frequency signals, while square and triangle waves contain extra harmonics.'; ...
             'Formula example: x(t) = A sin(2*pi*f*t).'; ...
             'A controls signal height, f controls cycles per second, duration controls the time window, and type chooses waveform shape.'];
    SVL_ShowTheory('Theory: Signal Generator', lines);
endfunction

function FFTExperiment()
    C = SVL_Config();
    fig = SVL_NewWindow('Signal Processing Lab - FFT');
    SVL_AddBreadcrumb(fig, 'Signal Processing Lab > FFT');
    SVL_AddTitle(fig, 'FAST FOURIER TRANSFORM', 'Convert a time signal into its frequency spectrum.');

    SVL_AddInput(fig, 'Signal frequency f (Hz, 1-200)', 'fft_freq', '40', 470);
    SVL_AddInput(fig, 'Sample rate Fs (Hz, 200-2000)', 'fft_fs', '1000', 425);
    SVL_AddInput(fig, 'Samples N (count, 128-2048)', 'fft_n', '512', 380);

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Run FFT', ...
        'Position', [80, 300, 200, 44], 'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, ...
        'FontWeight', 'bold', 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_RunFFTExperiment();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [300, 300, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''fft_freq'';''fft_fs'';''fft_n''], [''40'';''1000'';''512'']); SVL_RunFFTExperiment();');

    SVL_AddExperimentAxes('fft_axes');
    SVL_AddResultBox(fig, 'fft_result');
    SVL_AddTheoryButton(fig, 'SVL_TheoryFFTExperiment();');
    SVL_AddLabBackButton(fig, '<< Back to DSP Lab', 'close(gcf()); DSPLab();');
    SVL_RunFFTExperiment();
endfunction

function SVL_RunFFTExperiment()
    f = SVL_ReadNumber('fft_freq', 40);
    Fs = SVL_ReadNumber('fft_fs', 1000);
    N = round(SVL_ReadNumber('fft_n', 512));
    if Fs <= 0 then Fs = 1000; end
    if N < 128 then N = 128; end
    if N > 2048 then N = 2048; end

    n = 0:N-1;
    t = n / Fs;
    y = sin(2*%pi*f*t) + 0.5*sin(2*%pi*2*f*t);
    Y = abs(fft(y)) / N;
    freqAxis = n * Fs / N;
    halfN = floor(N/2);

    SVL_ClearAxes('fft_axes');
    plot(freqAxis(1:halfN), Y(1:halfN), 'b-');
    xgrid();
    xlabel('Frequency (Hz)');
    ylabel('Magnitude');
    xtitle('FFT magnitude spectrum');

    result = msprintf('Formula: X[k]=sum x[n] exp(-j2*pi*kn/N) | Main tone: %.2f Hz | Resolution Fs/N: %.2f Hz', f, Fs/N);
    SVL_SetResult('fft_result', result);
endfunction

function SVL_TheoryFFTExperiment()
    lines = ['The FFT reveals what frequencies are present inside a sampled signal.'; ...
             'It changes a signal from the time domain into the frequency domain.'; ...
             'Formula: X[k] = sum x[n] exp(-j2*pi*k*n/N).'; ...
             'f is the signal frequency, Fs is samples per second, and N controls frequency resolution.'];
    SVL_ShowTheory('Theory: FFT', lines);
endfunction

function NoiseRemoval()
    C = SVL_Config();
    fig = SVL_NewWindow('Signal Processing Lab - Noise Removal');
    SVL_AddBreadcrumb(fig, 'Signal Processing Lab > Noise Removal');
    SVL_AddTitle(fig, 'NOISE REMOVAL', 'Smooth a noisy signal using a moving average.');

    SVL_AddInput(fig, 'Signal frequency f (Hz, 1-50)', 'nr_freq', '5', 470);
    SVL_AddInput(fig, 'Noise level (0-2)', 'nr_noise', '0.8', 425);
    SVL_AddInput(fig, 'Window size (samples, 3-51)', 'nr_window', '15', 380);

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Run Noise Removal', ...
        'Position', [80, 300, 200, 44], 'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, ...
        'FontWeight', 'bold', 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_RunNoiseRemoval();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [300, 300, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''nr_freq'';''nr_noise'';''nr_window''], [''5'';''0.8'';''15'']); SVL_RunNoiseRemoval();');

    SVL_AddExperimentAxes('nr_axes');
    SVL_AddResultBox(fig, 'nr_result');
    SVL_AddTheoryButton(fig, 'SVL_TheoryNoiseRemoval();');
    SVL_AddLabBackButton(fig, '<< Back to DSP Lab', 'close(gcf()); DSPLab();');
    SVL_RunNoiseRemoval();
endfunction

function SVL_RunNoiseRemoval()
    f = SVL_ReadNumber('nr_freq', 5);
    noiseLevel = SVL_ReadNumber('nr_noise', 0.8);
    win = round(SVL_ReadNumber('nr_window', 15));
    if win < 3 then win = 3; end
    if win > 51 then win = 51; end
    if modulo(win, 2) == 0 then win = win + 1; end

    Fs = 500;
    N = 500;
    n = 0:N-1;
    t = n / Fs;
    clean = sin(2*%pi*f*t);
    noisy = clean + noiseLevel * (rand(1, N) - 0.5);
    smooth = zeros(noisy);
    halfWin = floor(win/2);
    for i = 1:N
        a = max(1, i-halfWin);
        b = min(N, i+halfWin);
        smooth(i) = mean(noisy(a:b));
    end

    SVL_ClearAxes('nr_axes');
    plot(t, noisy, 'r-', t, smooth, 'b-');
    xgrid();
    xlabel('Time (s)');
    ylabel('Amplitude');
    xtitle('Noisy signal and smoothed output');
    legend(['Noisy'; 'Smoothed']);

    result = msprintf('Formula: y[n]=(1/M)*sum x[n-k] | Window M: %d samples | Noise level: %.2f', win, noiseLevel);
    SVL_SetResult('nr_result', result);
endfunction

function SVL_TheoryNoiseRemoval()
    lines = ['Noise removal tries to recover the useful signal while reducing random disturbance.'; ...
             'A moving average replaces each sample by the average of nearby samples.'; ...
             'Formula: y[n] = (1/M) * sum x[n-k], where M is the averaging window.'; ...
             'Signal frequency sets the clean wave, noise level controls disturbance size, and window size controls smoothing strength.'];
    SVL_ShowTheory('Theory: Noise Removal', lines);
endfunction
