// =========================================================
//  utils.sci
//  Reusable GUI helper functions shared by every lab page.
//  Keeps page files short and consistent.
// =========================================================

// Creates a blank, styled lab window and returns its handle.
function fig = SVL_NewWindow(winTitle)
    C = SVL_Config();
    fig = figure('BackgroundColor', C.BgColor, ...
                  'Position', [C.WinX, C.WinY, C.WinWidth, C.WinHeight], ...
                  'Resize', 'off', ...
                  'Menubar', 'none', ...
                  'Toolbar', 'none', ...
                  'InfoBar_Visible', 'off', ...
                  'Visible', 'off');
    fig.figure_name = winTitle;
    fig.visible = 'on';
endfunction

// Adds the big page title text near the top of a window.
function SVL_AddTitle(fig, titleText, subText)
    C = SVL_Config();
    uicontrol(fig, 'Style', 'text', 'String', titleText, ...
        'Position', [30, C.WinHeight-80, C.WinWidth-60, 40], ...
        'BackgroundColor', C.BgColor, 'ForegroundColor', C.HeaderColor, ...
        'FontName', C.FontName, 'FontSize', C.TitleFontSize, ...
        'FontWeight', 'bold', 'HorizontalAlignment', 'center');

    if argn(2) == 3 then
        uicontrol(fig, 'Style', 'text', 'String', subText, ...
            'Position', [30, C.WinHeight-105, C.WinWidth-60, 20], ...
            'BackgroundColor', C.BgColor, 'FontName', C.FontName, ...
            'FontSize', C.SubFontSize, 'HorizontalAlignment', 'center');
    end
endfunction

// Adds a vertical stack of nav/experiment buttons, all in one color.
// btnColor is optional; defaults to C.ButtonColor if omitted.
function SVL_AddButtonStack(fig, labels, callbacks, startY, btnColor)
    C = SVL_Config();
    if argn(2) < 5 then
        btnColor = C.ButtonColor;
    end
    x = (C.WinWidth - C.BtnWidth) / 2;
    y = startY;
    for i = 1:size(labels, 1)
        uicontrol(fig, 'Style', 'pushbutton', 'String', labels(i), ...
            'Position', [x, y, C.BtnWidth, C.BtnHeight], ...
            'BackgroundColor', btnColor, 'FontName', C.FontName, ...
            'FontSize', C.ButtonFontSize, 'Callback', callbacks(i));
        y = y - C.BtnGap;
    end
endfunction

// Resets a set of input boxes (by tag) back to given default values.
// tags and defaults must be same-length column vectors of strings.
function SVL_ResetInputs(tags, defaults)
    for i = 1:size(tags, 1)
        h = findobj('Tag', tags(i));
        if size(h, '*') > 0 then
            h(1).string = defaults(i);
            h(1).BackgroundColor = [1 1 1];
        end
    end
endfunction

// Adds a vertical stack of buttons, each with its own color (Home page only).
// colors is an n-by-3 matrix; row i is the RGB color for labels(i).
function SVL_AddButtonStackMulti(fig, labels, callbacks, colors, startY)
    C = SVL_Config();
    x = (C.WinWidth - C.BtnWidth) / 2;
    y = startY;
    for i = 1:size(labels, 1)
        uicontrol(fig, 'Style', 'pushbutton', 'String', labels(i), ...
            'Position', [x, y, C.BtnWidth, C.BtnHeight], ...
            'BackgroundColor', colors(i,:), 'FontName', C.FontName, ...
            'FontSize', C.ButtonFontSize, 'Callback', callbacks(i));
        y = y - C.BtnGap;
    end
endfunction

// Adds a vertical stack of colored lab buttons, each with a one-line
// description underneath. Used on the Home page.
function SVL_AddButtonStackMultiDesc(fig, labels, descriptions, callbacks, colors, startY)
    C = SVL_Config();
    x = (C.WinWidth - C.BtnWidth) / 2;
    itemHeight = C.BtnHeight + C.BtnDescGap + C.BtnDescHeight + 16;
    y = startY;
    for i = 1:size(labels, 1)
        uicontrol(fig, 'Style', 'pushbutton', 'String', labels(i), ...
            'Position', [x, y, C.BtnWidth, C.BtnHeight], ...
            'BackgroundColor', colors(i,:), 'FontName', C.FontName, ...
            'FontSize', C.ButtonFontSize, 'Callback', callbacks(i));

        descY = y - C.BtnDescGap - C.BtnDescHeight;
        uicontrol(fig, 'Style', 'text', 'String', descriptions(i), ...
            'Position', [x, descY, C.BtnWidth, C.BtnDescHeight], ...
            'BackgroundColor', C.BgColor, 'ForegroundColor', C.BtnDescColor, ...
            'FontName', C.FontName, 'FontSize', C.BtnDescFontSize, ...
            'HorizontalAlignment', 'center');

        y = y - itemHeight;
    end
endfunction

// Adds the standard "<< Back to Home" button at the bottom of a page.
function SVL_AddBackButton(fig)
    C = SVL_Config();
    x = (C.WinWidth - C.BtnWidth) / 2;
    uicontrol(fig, 'Style', 'pushbutton', 'String', '<< Back to Home', ...
        'Position', [x, 25, C.BtnWidth, C.BtnHeight], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, ...
        'FontSize', C.ButtonFontSize, ...
        'Callback', 'close(gcf()); Home();');
endfunction

// Adds a standard navigation button back to a lab page.
function SVL_AddLabBackButton(fig, labelText, callbackText)
    C = SVL_Config();
    uicontrol(fig, 'Style', 'pushbutton', 'String', labelText, ...
        'Position', [40, 25, 260, 42], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, ...
        'FontSize', C.ButtonFontSize, ...
        'Callback', callbackText);
endfunction

// Draws a block of left-aligned text as one control per line, stacked
// vertically. More reliable than embedding newlines in a single string,
// which Scilab's basic 'text' style does not consistently support.
function SVL_AddTextBlock(fig, lines, x, yTop, width, lineHeight)
    C = SVL_Config();
    y = yTop;
    for i = 1:size(lines, 1)
        uicontrol(fig, 'Style', 'text', 'String', lines(i), ...
            'Position', [x, y, width, lineHeight], ...
            'BackgroundColor', C.BgColor, 'FontName', C.FontName, ...
            'FontSize', C.SubFontSize, 'HorizontalAlignment', 'left');
        y = y - lineHeight;
    end
endfunction
// Adds a standard navigation button back to the Physics Lab page.
function SVL_AddPhysicsBackButton(fig)
    SVL_AddLabBackButton(fig, '<< Back to Physics Lab', 'close(gcf()); PhysicsLab();');
endfunction

// Adds a label and editable text box pair used by experiment pages.
function SVL_AddInput(fig, labelText, tagName, defaultText, y)
    C = SVL_Config();
    uicontrol(fig, 'Style', 'text', 'String', labelText, ...
        'Position', [45, y, 255, 30], ...
        'BackgroundColor', C.BgColor, 'FontName', C.FontName, ...
        'FontSize', C.LabelFontSize, 'HorizontalAlignment', 'left');

    uicontrol(fig, 'Style', 'edit', 'String', defaultText, 'Tag', tagName, ...
        'Position', [305, y, 90, 30], ...
        'BackgroundColor', [1 1 1], 'FontName', C.FontName, ...
        'FontSize', C.InputFontSize);
endfunction

// Adds a label and dropdown (popupmenu) pair used by experiment pages.
// optionsString: pipe-separated choices, e.g. 'Sine|Square|Triangle'
// defaultIndex : which option is selected first (1 = first item)
function SVL_AddDropdown(fig, labelText, tagName, optionsString, defaultIndex, y)
    C = SVL_Config();
    uicontrol(fig, 'Style', 'text', 'String', labelText, ...
        'Position', [45, y, 255, 30], ...
        'BackgroundColor', C.BgColor, 'FontName', C.FontName, ...
        'FontSize', C.LabelFontSize, 'HorizontalAlignment', 'left');

    uicontrol(fig, 'Style', 'popupmenu', 'String', optionsString, ...
        'Value', defaultIndex, 'Tag', tagName, ...
        'Position', [305, y, 140, 30], ...
        'BackgroundColor', [1 1 1], 'FontName', C.FontName, ...
        'FontSize', C.InputFontSize);
endfunction
// Reads a numeric value from an input box by tag. If the text isn't a
// valid number, resets to defaultValue AND flags the box pink so the
// student can see something was wrong, instead of failing silently.
function value = SVL_ReadNumber(tagName, defaultValue)
    value = defaultValue;
    h = findobj('Tag', tagName);
    if size(h, '*') == 0 then
        return
    end

    raw = h(1).string;
    isValid = %t;
    try
        value = evstr(raw);
        if type(value) <> 1 | isnan(value) then
            isValid = %f;
        end
    catch
        isValid = %f;
    end

    if isValid then
        h(1).BackgroundColor = [1 1 1];          // valid -> normal white
    else
        value = defaultValue;
        h(1).BackgroundColor = [1 0.85 0.85];    // invalid -> light pink flag
    end
endfunction

// Reads the selected index (1-based) from a dropdown control.
function value = SVL_ReadDropdown(tagName, defaultValue)
    value = defaultValue;
    h = findobj('Tag', tagName);
    if size(h, '*') > 0 then
        value = h(1).value;
    end
endfunction

// Creates a reusable result label.
function SVL_AddResultBox(fig, tagName)
    C = SVL_Config();
    uicontrol(fig, 'Style', 'text', 'String', 'Click Run to calculate and plot the result.', ...
        'Tag', tagName, 'Position', [410, 68, 450, 95], ...
        'BackgroundColor', C.BgColor, 'ForegroundColor', [0.10 0.10 0.10], ...
        'FontName', C.FontName, 'FontSize', C.ResultFontSize, ...
        'HorizontalAlignment', 'left');
endfunction

// Updates a result label if it exists.
function SVL_SetResult(tagName, resultText)
    h = findobj('Tag', tagName);
    if size(h, '*') > 0 then
        h(1).string = resultText;
    end
endfunction

// Safely checks whether a string can be read as a number.
// Returns %t/%f — never errors, unlike calling evstr() directly.
function result = SVL_IsNumeric(strVal)
    result = %t;
    try
        v = evstr(strVal);
        if type(v) <> 1 then
            result = %f;
        end
    catch
        result = %f;
    end
endfunction

// Adds a small theory/help button to experiment pages.
function SVL_AddTheoryButton(fig, callbackText)
    C = SVL_Config();
    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Theory ?', ...
        'Position', [735, C.WinHeight-142, 110, 34], ...
        'BackgroundColor', [0.82 0.90 0.86], 'FontName', C.FontName, ...
        'FontSize', C.LabelFontSize, 'Callback', callbackText);
endfunction

// Opens a compact theory popup. Pass a column vector of short strings.
function SVL_ShowTheory(titleText, theoryLines)
    messagebox(theoryLines, titleText, 'info');
endfunction

// Adds the standard experiment plot area.
function ax = SVL_AddExperimentAxes(tagName)
    ax = newaxes();
    ax.axes_bounds = [0.46, 0.24, 0.48, 0.58];
    ax.tag = tagName;
endfunction

// Small gray trail text at the top-left, e.g. "Physics Lab > Pendulum"
function SVL_AddBreadcrumb(fig, trailText)
    C = SVL_Config();
    uicontrol(fig, 'Style', 'text', 'String', trailText, ...
        'Position', [20, C.WinHeight-30, C.WinWidth-40, 20], ...
        'BackgroundColor', C.BgColor, 'ForegroundColor', [0.55 0.55 0.55], ...
        'FontName', C.FontName, 'FontSize', C.BtnDescFontSize, ...
        'HorizontalAlignment', 'left');
endfunction

// Clears an experiment plot area before drawing fresh output.
function SVL_ClearAxes(tagName)
    ax = findobj('Tag', tagName);
    if size(ax, '*') > 0 then
        sca(ax(1));
        delete(gca().children);
    end
endfunction

// Standard callback for experiments that aren't built yet.
function SVL_ComingSoon(expName)
    messagebox(expName + ' is not implemented yet. Coming soon!', ...
        'Under Construction', 'info');
endfunction
