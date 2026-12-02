%%%%%%for Convective Heat%%%%

% Battery dimensions (converted from cm to m for SI units)
battery_length = 0.21;      % [m] 
battery_width = 0.42;       % [m] 
battery_height = 0.21;       % [m] 

%% 
vel_air_nom = 5;               % Nominal air velocity [m/s] 

%%Fan properties%%
%Fan: PFR0912XHE-SP00 Spec
Fan_dia_mm=92;
Fan_reduis_m=(Fan_dia_mm/1000)/2; % in m 
Fan_air = pi*((Fan_reduis_m)^2) ; % one Fan area Air flow area [m²]

no_of_fan_in_row = 3;    % 2 fans/segment
no_of_rows = 2;            % Fixed

% Inputs891
fan_cfm=185.55;
CFM_per_segment = fan_cfm * no_of_fan_in_row;  
CFM_total = CFM_per_segment * no_of_rows;  
Q_m3s = (CFM_total * 0.0283168) / 60;


% Total flow area should be pack cross-section
pack_flow_area = battery_width * battery_height;
air_speed_mps = Q_m3s / pack_flow_area; 

no_of_Fans=no_of_rows*no_of_fan_in_row;


area_air=Fan_air*no_of_Fans;
%%
% Air properties
rho_air = 1.225;  % Air Denisty [kg/m³] 
HC_nom = 25 * sqrt(air_speed_mps);   % Nominal heat Transfer Coff W/(K*m^2)%from convection haert tarnsfer block
HC_min =5; %Coff is also bounded by min value (HCmin) 
% to prevent it from give unrealistic values at low velocities
cp_air = 1005;                 % Air specific heat [J/(kg·K)]





