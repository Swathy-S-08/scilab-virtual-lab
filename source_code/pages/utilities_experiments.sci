// =========================================================
//  utilities_experiments.sci
//  Utilities Lab — CSV Viewer experiment.
// =========================================================

function CSVViewer()
    C = SVL_Config();
    fig = SVL_NewWindow('CSV Viewer - Scilab Virtual Lab');

    SVL_AddBreadcrumb(fig, 'Home > Utilities > CSV Viewer');
    SVL_AddTitle(fig, 'CSV VIEWER', 'Load a data file to preview it and see quick statistics');

    // --- Load button + filename readout ---------------------
    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Load CSV File...', ...
        'Position', [45, 480, 340, 44], ...
        'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, ...
        'FontWeight', 'bold', 'FontName', C.FontName, ...
        'FontSize', C.ButtonFontSize, 'Callback', 'SVL_LoadCSV();');

    uicontrol(fig, 'Style', 'text', 'String', 'No file loaded.', 'Tag', 'csv_filename', ...
        'Position', [45, 450, 340, 20], ...
        'BackgroundColor', C.BgColor, 'FontName', C.FontName, ...
        'FontSize', C.LabelFontSize, 'HorizontalAlignment', 'left');

    // --- Data preview list (scrollable) ----------------------
    uicontrol(fig, 'Style', 'text', 'String', 'Data preview (first 15 rows):', ...
        'Position', [45, 420, 340, 20], ...
        'BackgroundColor', C.BgColor, 'FontName', C.FontName, ...
        'FontSize', C.LabelFontSize, 'HorizontalAlignment', 'left');

    uicontrol(fig, 'Style', 'listbox', 'String', 'Load a file to see rows here.', ...
        'Tag', 'csv_preview', 'Position', [45, 245, 340, 170], ...
        'BackgroundColor', [1 1 1], 'FontName', C.FontName, ...
        'FontSize', C.InputFontSize);

    // --- Plot + stats (reuses the same layout every experiment uses) ---
    SVL_AddExperimentAxes('csv_axes');
    SVL_AddResultBox(fig, 'csv_stats');

    SVL_AddLabBackButton(fig, '<< Back to Utilities', 'close(gcf()); UtilitiesLab();');
endfunction

// Opens a file picker, reads the chosen CSV, and updates the preview,
// plot, and statistics. Handles files with or without a header row.
function SVL_LoadCSV()
    fullpath = uigetfile(['*.csv'], pwd(), 'Select a CSV file');
    if fullpath == '' then
        return   // user cancelled the dialog
    end

    raw = csvRead(fullpath, ',', '.', 'string');
    if size(raw, 1) < 2 then
        messagebox('That file needs at least a header row and one data row.', 'CSV Viewer', 'error');
        return
    end

    // Detect whether row 1 is a text header or already numeric data
    firstRowIsHeader = %f;
    for j = 1:size(raw, 2)
        if ~SVL_IsNumeric(raw(1,j)) then
            firstRowIsHeader = %t;
        end
    end

    if firstRowIsHeader then
        headers = raw(1, :);
        dataStr = raw(2:$, :);
    else
        dataStr = raw;
        headers = [];
        for j = 1:size(raw, 2)
            headers(j) = 'Col' + string(j);
        end
    end

    try
        data = evstr(dataStr);
    catch
        messagebox('Could not read that file as numeric data. Make sure it''s a comma-separated file with numbers only below the header row.', 'CSV Viewer - Error', 'error');
        return
    end

    if or(isnan(data)) then
        messagebox('Some cells in that file aren''t valid numbers. Please check the file and try again.', 'CSV Viewer - Warning', 'warning');
    end
    nRows = size(data, 1);
    nCols = size(data, 2);

    // --- Update filename label -------------------------------
    SVL_SetResult('csv_filename', fullpath);

    // --- Update preview list (first 15 rows, comma-joined) ---
    maxPreview = min(15, nRows);
    previewLines = [];
    previewLines(1) = strcat(headers, ', ');
    for i = 1:maxPreview
        previewLines(i+1) = strcat(string(data(i, :)), ', ');
    end
    h = findobj('Tag', 'csv_preview');
    if size(h, '*') > 0 then
        h(1).string = previewLines;
    end

    // --- Plot: column 1 vs column 2, or column 1 vs row index ---
    SVL_ClearAxes('csv_axes');
    ax = findobj('Tag', 'csv_axes');
    if size(ax, '*') > 0 then
        sca(ax(1));
        if nCols >= 2 then
            plot(data(:,1), data(:,2), 'b.-');
            xlabel(headers(1)); ylabel(headers(2));
        else
            plot(1:nRows, data(:,1), 'b.-');
            xlabel('Row'); ylabel(headers(1));
        end
    end

    // --- Stats for up to the first 4 numeric columns ---------
    statsLines = [];
    statsLines(1) = 'Rows: ' + string(nRows) + '   Columns: ' + string(nCols);
    for j = 1:min(nCols, 4)
        col = data(:, j);
        statsLines(j+1) = headers(j) + ':  mean=' + string(mean(col)) + ...
            '  std=' + string(stdev(col)) + ...
            '  min=' + string(min(col)) + '  max=' + string(max(col));
    end
    SVL_SetResult('csv_stats', strcat(statsLines, ascii(10)));
endfunction

// =========================================================
//  Unit Converter
// =========================================================

function UnitConverter()
    C = SVL_Config();
    fig = SVL_NewWindow('Unit Converter');

    SVL_AddBreadcrumb(fig, 'Utilities > Unit Converter');
    SVL_AddTitle(fig, 'UNIT CONVERTER', 'Convert between common units');

    SVL_AddDropdown(fig, 'Category', 'uc_category', 'Length|Mass|Temperature', 1, 480);
    SVL_AddInput(fig, 'Value', 'uc_value', '1', 430);
    SVL_AddDropdown(fig, 'From unit', 'uc_from', 'm|km|cm|mm|mile|ft|in', 1, 380);
    SVL_AddDropdown(fig, 'To unit', 'uc_to', 'm|km|cm|mm|mile|ft|in', 1, 330);

    // Category dropdown needs a callback added manually (SVL_AddDropdown
    // doesn't take one) so From/To options update when category changes.
    hCat = findobj('Tag', 'uc_category');
    hCat(1).Callback = 'SVL_UpdateUnitOptions();';

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Convert', ...
        'Position', [80, 250, 200, 44], ...
        'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, ...
        'FontWeight', 'bold', 'FontName', C.FontName, ...
        'FontSize', C.ButtonFontSize, 'Callback', 'SVL_RunUnitConverter();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [300, 250, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''uc_value''], [''1'']); hcat = findobj(''Tag'',''uc_category''); hcat(1).value = 1; SVL_UpdateUnitOptions(); SVL_RunUnitConverter();');

    SVL_AddResultBox(fig, 'uc_result');
    SVL_AddTheoryButton(fig, 'SVL_TheoryUnitConverter();');
    SVL_AddLabBackButton(fig, '<< Back to Utilities', 'close(gcf()); UtilitiesLab();');
endfunction

// Updates the From/To dropdown options when Category changes.
function SVL_UpdateUnitOptions()
    category = SVL_ReadDropdown('uc_category', 1);
    hFrom = findobj('Tag', 'uc_from');
    hTo   = findobj('Tag', 'uc_to');

    select category
    case 1 then
        opts = 'm|km|cm|mm|mile|ft|in';
    case 2 then
        opts = 'kg|g|mg|lb|oz';
    case 3 then
        opts = 'C|F|K';
    end

    if size(hFrom, '*') > 0 then
        hFrom(1).string = opts;
        hFrom(1).value = 1;
    end
    if size(hTo, '*') > 0 then
        hTo(1).string = opts;
        hTo(1).value = 1;
    end
endfunction

function SVL_RunUnitConverter()
    category = SVL_ReadDropdown('uc_category', 1);
    value    = SVL_ReadNumber('uc_value', 1);
    fromIdx  = SVL_ReadDropdown('uc_from', 1);
    toIdx    = SVL_ReadDropdown('uc_to', 1);

    select category
    case 1 then // Length -> meters
        factors = [1, 1000, 0.01, 0.001, 1609.34, 0.3048, 0.0254];
        units = ['m'; 'km'; 'cm'; 'mm'; 'mile'; 'ft'; 'in'];
        result = value * factors(fromIdx) / factors(toIdx);
    case 2 then // Mass -> kilograms
        factors = [1, 0.001, 0.000001, 0.453592, 0.0283495];
        units = ['kg'; 'g'; 'mg'; 'lb'; 'oz'];
        result = value * factors(fromIdx) / factors(toIdx);
    case 3 then // Temperature -> via Celsius
        units = ['C'; 'F'; 'K'];
        select fromIdx
        case 1 then celsius = value;
        case 2 then celsius = (value - 32) * 5 / 9;
        case 3 then celsius = value - 273.15;
        end
        select toIdx
        case 1 then result = celsius;
        case 2 then result = celsius * 9 / 5 + 32;
        case 3 then result = celsius + 273.15;
        end
    end

    resultText = msprintf('%.4f %s  =  %.4f %s', value, units(fromIdx), result, units(toIdx));
    SVL_SetResult('uc_result', resultText);
endfunction

function SVL_TheoryUnitConverter()
    lines = [ 'Unit conversion multiplies a value by a fixed ratio between'; ...
              'two units of the same quantity (e.g. 1 km = 1000 m).'; ...
              ''; ...
              'Temperature is different: it needs an offset, not just a'; ...
              'ratio, since 0 degrees does not mean ""no temperature"" the'; ...
              'way 0 meters means ""no length"". Conversions go through'; ...
              'Celsius as a common reference point.' ];
    SVL_ShowTheory('Theory - Unit Converter', lines);
endfunction

// =========================================================
//  Scientific Calculator
// =========================================================

function Calculator()
    C = SVL_Config();
    fig = SVL_NewWindow('Scientific Calculator');

    SVL_AddBreadcrumb(fig, 'Utilities > Scientific Calculator');
    SVL_AddTitle(fig, 'SCIENTIFIC CALCULATOR', 'Evaluate a math expression');

    uicontrol(fig, 'Style', 'text', 'String', 'Expression (e.g. 3.5*2 + sqrt(16))', ...
        'Position', [45, 480, 500, 30], ...
        'BackgroundColor', C.BgColor, 'FontName', C.FontName, ...
        'FontSize', C.LabelFontSize, 'HorizontalAlignment', 'left');

    uicontrol(fig, 'Style', 'edit', 'String', '2 + 2', 'Tag', 'calc_expr', ...
        'Position', [45, 440, 500, 34], ...
        'BackgroundColor', [1 1 1], 'FontName', C.FontName, ...
        'FontSize', C.InputFontSize);

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Calculate', ...
        'Position', [45, 380, 200, 44], ...
        'BackgroundColor', C.RunColor, 'ForegroundColor', C.RunTextColor, ...
        'FontWeight', 'bold', 'FontName', C.FontName, ...
        'FontSize', C.ButtonFontSize, 'Callback', 'SVL_RunCalculator();');

    uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset', ...
        'Position', [255, 380, 100, 44], ...
        'BackgroundColor', C.BackBtnColor, 'FontName', C.FontName, 'FontSize', C.ButtonFontSize, ...
        'Callback', 'SVL_ResetInputs([''calc_expr''], [''2 + 2'']); SVL_RunCalculator();');

    SVL_AddResultBox(fig, 'calc_result');
    SVL_AddTheoryButton(fig, 'SVL_TheoryCalculator();');
    SVL_AddLabBackButton(fig, '<< Back to Utilities', 'close(gcf()); UtilitiesLab();');
endfunction

function SVL_RunCalculator()
    h = findobj('Tag', 'calc_expr');
    if size(h, '*') == 0 then
        return
    end

    exprStr = h(1).string;
    try
        result = evstr(exprStr);
        if type(result) <> 1 | isnan(result) then
            error('invalid');
        end
        h(1).BackgroundColor = [1 1 1];
        resultText = msprintf('%s  =  %.6g', exprStr, result);
        SVL_SetResult('calc_result', resultText);
    catch
        h(1).BackgroundColor = [1 0.85 0.85];
        SVL_SetResult('calc_result', 'Invalid expression. Check your syntax and try again.');
    end
endfunction

function SVL_TheoryCalculator()
    lines = [ 'This evaluates any valid Scilab expression: +, -, *, /, ^,'; ...
              'and functions like sqrt(), sin(), cos(), log(), abs().'; ...
              ''; ...
              'Example: sqrt(16) + 3^2 evaluates to 4 + 9 = 13.' ];
    SVL_ShowTheory('Theory - Calculator', lines);
endfunction
