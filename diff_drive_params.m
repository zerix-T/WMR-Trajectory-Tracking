clc;clear;close all;

% differential drive params
r = 0.05; % wheel radius (m)
l = 0.3;  % wheel sep (m)
m = 1;    % mass of wmr (kg)

I = 0.0038;


% Trajectory Tacking Params
R = 0.7;
omega_d = 0.15;
k1 = 2;
k2 = 3;
k3 = 1;
ka = 0.001; %20;
kb = 0.001; %20;  % 0.2;

T = 0.001;
