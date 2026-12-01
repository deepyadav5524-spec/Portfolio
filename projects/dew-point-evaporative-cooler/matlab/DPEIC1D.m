function result = DPEIC1D()

cfg.N       = 80;
cfg.L       = 0.80;
cfg.H       = 0.004;
cfg.W       = 0.20;
cfg.Dh      = 2*cfg.H*cfg.W/(cfg.H+cfg.W);
cfg.P_atm   = 101325;
cfg.Ta_in   = 38.0;
cfg.RH_in   = 0.20;
cfg.h_factor = 3.2;
cfg.m_dot_p = 0.117;
cfg.approach = 0.15;

Nx = cfg.N;  dx  = cfg.L/(Nx-1);

A_flow = cfg.H * cfg.W;
P_wet  = 2*(cfg.H + cfg.W);
A_s    = P_wet * dx;

cp    = 1006;
k_air = 0.026;
mu    = 1.85e-5;
Pr    = cp*mu/k_air;
rho   = 1.2;

U    = cfg.m_dot_p/(rho*A_flow);
Re   = rho*U*cfg.Dh/mu;
Nu   = 0.023*Re^(0.8)*Pr^(1/3);
h0   = Nu * k_air / cfg.Dh;
h    = cfg.h_factor * h0;

[Twb_in, w_in] = wbw(cfg.Ta_in, cfg.RH_in, cfg.P_atm);

Ta = zeros(Nx,1);  Ta(1) = cfg.Ta_in;

for i = 2:Nx
    Tw = (1 - cfg.approach)*Twb_in + cfg.approach*Ta(i-1);
    dT = (h*A_s*(Tw - Ta(i-1))) / (cfg.m_dot_p*cp);
    Ta(i) = Ta(i-1) + dT;
end

Ta_out = Ta(end);
dT    = cfg.Ta_in - Ta_out;
eps   = (cfg.Ta_in - Ta_out) / max(1e-9, (cfg.Ta_in - Twb_in));
result.cfg    = cfg;
result.h_Wm2K = h;
result.Re     = Re;
result.Ta     = Ta;
result.Ta_out = Ta_out;
result.w_out  = w_in;
result.Twb_in = Twb_in;
result.delta_T = dT;
result.epsilon = eps;

fprintf('--- IEC Steady-State ---\n');
fprintf('Re = %.0f, h = %.1f W/m^2-K\n', Re, h);
fprintf('Outlet T = %.2f degC | dT = %.2f degC | eps = %.3f (vs Twb_in = %.2f degC)\n', ...
    Ta_out, dT, eps, Twb_in);

x = linspace(0, cfg.L, Nx);
figure; plot(x, Ta, 'LineWidth', 2); grid on
xlabel('x [m]'); ylabel('Primary air T [degC]');
title('IEC Steady-State: Primary-Air Temperature Profile');
end

function [Twb, w] = wbw(Tdb, RH, P)
Ps = 610.94 * exp((17.625*Tdb)/(Tdb+243.04));
Pv = RH * Ps;
w  = 0.621945 * Pv / max(1e-6, (P - Pv));
Twb = fzero(@(Tw) wb_residual(Tw, Tdb, RH, P), Tdb-10); % start guess
end

function R = wb_residual(Tw, Tdb, RH, P)
cp_a = 1007;
cp_v = 1860;
Lv0  = 2.501e6;

Ps_in = 610.94 * exp((17.625*Tdb)/(Tdb+243.04));
Pv_in = RH * Ps_in;
w_in  = 0.621945 * Pv_in / max(1e-6, (P - Pv_in));

Ps_tw = 610.94 * exp((17.625*Tw)/(Tw+243.04));
w_tw  = 0.621945 * Ps_tw / max(1e-6, (P - Ps_tw));

h_in = cp_a*Tdb + w_in*(Lv0 + cp_v*Tdb);
h_tw = cp_a*Tw  + w_tw*(Lv0 + cp_v*Tw);

R = h_in - h_tw;
end
