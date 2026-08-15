// =========================================================
//  physics_lab.sci
//  Physics Lab — opens the first set of real simulations.
// =========================================================

function PhysicsLab()
    C = SVL_Config();
    fig = SVL_NewWindow('Physics Lab');
    SVL_AddBreadcrumb(fig, 'Home > Physics Lab');

    SVL_AddTitle(fig, 'PHYSICS LAB', 'Motion, forces & oscillations');

    experiments = [ 'Projectile Motion'; ...
                     'Pendulum'; ...
                     'Simple Harmonic Motion'; ...
                     'Circular Motion' ];

    callbacks = [ 'close(gcf()); ProjectileMotion();'; ...
                  'close(gcf()); Pendulum();'; ...
                  'close(gcf()); SHM();'; ...
                  'close(gcf()); CircularMotion();' ];

    SVL_AddButtonStack(fig, experiments, callbacks, C.WinHeight-150,C.PhysicsColor);

    SVL_AddBackButton(fig);
endfunction
