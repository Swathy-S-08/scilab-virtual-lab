// =========================================================
//  config.sci
//  Scilab Virtual Lab (SVL)
//  Global theme and layout constants used by every page.
//  Edit this file to re-skin the whole app from one place.
// =========================================================

function C = SVL_Config()
    C = struct();

    // Window geometry
    C.WinX      = 180;
    C.WinY      = 70;
    C.WinWidth  = 1000;
    C.WinHeight = 700;

    // Palette
    C.BgColor      = [0.96 0.96 0.98];   // window background
    C.HeaderColor  = [0.10 0.20 0.45];   // title text
    C.ButtonColor  = [0.85 0.89 0.97];   // normal nav button
    C.BackBtnColor = [0.93 0.78 0.78];   // "back" button
    C.ExitBtnColor = [0.80 0.80 0.80];   // "exit" button
    // Per-lab accent colors
    C.PhysicsColor     = [0.72 0.83 0.98];   // soft blue
    C.MathColor        = [0.85 0.78 0.96];   // soft purple
    C.ElectronicsColor = [0.99 0.85 0.60];   // soft amber
    C.DSPColor         = [0.70 0.90 0.85];   // soft teal
    C.UtilitiesColor   = [0.88 0.88 0.88];   // neutral gray

    // Fonts
    C.FontName       = 'Verdana';
    C.TitleFontSize  = 20;
    C.SubFontSize    = 12;
    C.ButtonFontSize = 13;
    C.LabelFontSize  = 11;
    C.InputFontSize  = 11;
    C.ResultFontSize = 11;

    // Home page button descriptions
    C.BtnDescHeight   = 18;
    C.BtnDescGap      = 4;
    C.BtnDescColor    = [0.35 0.35 0.35];
    C.BtnDescFontSize = 9;

    // Run button (distinct call-to-action color, used on every experiment page)
    C.RunColor     = [0.16 0.55 0.36];   // solid green
    C.RunTextColor = [1 1 1];            // white text for contrast
    // Layout
    C.BtnWidth  = 420;
    C.BtnHeight = 48;
    C.BtnGap    = 62;   // vertical spacing between stacked buttons
endfunction
