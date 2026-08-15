// =========================================================
//  main.sce
//  Scilab Virtual Lab (SVL) — Entry Point
//
//  Run this file (or press F5 in SciNotes) to launch the app.
//  It closes any stray graphic windows, loads every page's
//  function definitions into memory, then opens Home().
// =========================================================

clear;
clc;
close(winsid());   // close any leftover figure windows

// Resolve project root so paths work regardless of where
// Scilab's current directory happens to be.
root = get_absolute_file_path('main.sce');

// --- Load shared code -----------------------------------
exec(root + 'config.sci', -1);
exec(root + 'utils.sci', -1);

// --- Load every page's function definitions -------------
exec(root + 'pages/home.sci', -1);
exec(root + 'pages/physics_experiments.sci', -1);
exec(root + 'pages/math_experiments.sci', -1);
exec(root + 'pages/electronics_experiments.sci', -1);
exec(root + 'pages/dsp_experiments.sci', -1);
exec(root + 'pages/utilities_experiments.sci', -1);
exec(root + 'pages/physics_lab.sci', -1);
exec(root + 'pages/math_lab.sci', -1);
exec(root + 'pages/electronics_lab.sci', -1);
exec(root + 'pages/dsp_lab.sci', -1);
exec(root + 'pages/utilities_lab.sci', -1);
exec(root + 'pages/about.sci', -1);

// --- Launch -----------------------------------------------
Home();
