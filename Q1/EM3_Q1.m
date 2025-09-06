clc
clear
close all
S = 195e6;
Vt = 15000;
Ib = S/(sqrt(3)*Vt);
Vb = Vt/sqrt(3);
Zb = Vb/Ib;
If  = [0 150 300 450 600 750 900 1200];
Vll = [0 3750 7500 11200 13600 15000 15800 16500];
R=0.01;

%Q1-a : 
figure()
plot(If,Vll);
ylabel('\bfVll(KV)');
xlabel('\bfIf(A)');
hold on

% Short circuit line :
Isc = (7000/750)*If;
plot(If,Isc);

% Air gap line :
VAg = ((Vll(1,3)-Vll(1,2))/(If(1,3)-If(1,2)))*If;
plot(If,VAg,'--');

% Modified air gap line :
Vmag = ((Vll(1,6)-Vll(1,1))/(If(1,6)-If(1,1)))*If;
plot(If,Vmag,'--');
hold off


%Q1-b :
Zs_sat = (15000/sqrt(3))/7000;
Xs_sat = sqrt(Zs_sat^2-R^2);
Zs_sat_pu = Zs_sat/Zb;
Xs_sat_pu = Xs_sat/Zb;
Zs_unsat = (18500/sqrt(3))/7000;
Xs_unsat = sqrt(Zs_unsat^2-R^2);
Zs_unsat_pu = Zs_unsat/Zb;
Xs_unsat_pu = Xs_unsat/Zb;
formatspec = ['B :\nZs_sat = %.4f Ohm\t Xs_sat = %.4f Ohm\n' ...
    'Zs_unsat = %.4f Ohm\t Xs_unsat = %.4f Ohm \n'];
fprintf(formatspec,Zs_sat,Xs_sat,Zs_unsat,Xs_unsat);

%Q1-c :
S2=100e6;
pf = 0.8;
phi_rad = acos(pf);
phi_deg = rad2deg(phi_rad);
Vt_pu = 1; 
Ia_pu = S2*exp(1i*phi_rad)/S;
Ef_pu = Vt_pu + Ia_pu*(1i*Zs_sat_pu);
Ef_real = Ef_pu * Vb;
Ef_real_abs = abs(Ef_real);
[delta_Ef_rad,Ef_pu_pol] = cart2pol(real(Ef_pu),imag(Ef_pu));
delta_deg = rad2deg(delta_Ef_rad);
If_real = Ef_pu_pol*If(1,6);
formatspec = 'C :\nIf = %.4f A\t delta = %.4f Degrees\n';
fprintf(formatspec,If_real,delta_deg);


%Q1-d :
Vnl = Vll(1,5);
Vfl = Vll(1,6);
VR = ((Vnl-Vfl)/Vfl)*100;
formatspec = 'D :\nVR = %.4f \n';
fprintf(formatspec,VR);

%Q1_e :
Ef_e = 0;
Vt_pu_e = Ef_e + Ia_pu*(1i*Zs_sat_pu);
[delta_e_rad,Vt_pu_e_pol] = cart2pol(real(Vt_pu_e),imag(Vt_pu_e));
Vt_e= Vt_pu_e_pol * Vb;
formatspec = 'E :\nVt = %.4f V \n';
fprintf(formatspec,Vt_e);

%Q1_f :
%scenario1.Assuming we dont have any local load
Ia_f=0;
Vt_pu_f = Ef_pu + Ia_f*(1i*Zs_sat_pu);
%[delta_f_rad,Vt_pu_f_pol] = cart2pol(real(Vt_pu_f),imag(Vt_pu_f));
Vt_pu_f_pol = abs(Vt_pu_f);
Vt_f= Vt_pu_f_pol * Vb;
formatspec = 'F :\nAssuming we dont have any local load ==> Vt = %.4f V\n';
fprintf(formatspec,Vt_f);
%scenario2.Assuming we have local load
%If=601.2A => Ef=13.6Kv
Ef_f2=13.6e3;
Ia_real = Ia_pu*Ib;
Vt_f2 = Ef_f2 - Ia_real*(1i*Zs_unsat);
[delta_Vt_f2, Vt_f2_pol]=cart2pol(real(Vt_f2),imag(Vt_f2));
formatspec = 'Assuming we have local load ==> Vt = %.4f V\n';
fprintf(formatspec,Vt_f2_pol);

%Q1_g :
Ef_real_new = Ef_real * 1.2;
Ef_new_pu_pol = 1.25*Ef_pu_pol;
delta_new = sin(delta_Ef_rad)/1.2;
delta_new_deg = rad2deg(delta_new);
Ia_real_new = (Ef_real_new - Vb)/(1i*Xs_sat);
Ia_real_new_pol = abs(Ia_real_new);
Phi_Ia_new_deg = atand((imag(Ia_real_new)/real(Ia_real_new)));
pf_new = cosd(-Phi_Ia_new_deg);
Q_new = 3*Vb*Ia_real_new_pol*sind(Phi_Ia_new_deg)*10^-6;
%P_new = 3*Vb*Ia_real_new_pol*cosd(Phi_Ia_new_deg)
formatspec = 'G :\nIa = %.4f A\nPF = %.4f \nQ = %.4f MVAR\n';
fprintf(formatspec,Ia_real_new_pol,pf_new,Q_new);

%Q1_h
Pmax = (3*Ef_real*Vb)/Xs_sat;
Pmax = abs(Pmax)*10^-6;
Ia_h = (Ef_real - Vb)/ (1i*Xs_sat);
Ia_h_pol = abs(Ia_h);
delta_Ia_h_deg = atand((imag(Ia_h)/real(Ia_h)));
pf_h = cosd(delta_Ia_h_deg);
Q_h = 3*Vb*Ia_h_pol*sind(delta_Ia_h_deg)*10^-6;

formatspec = 'H :\nPmax = %.4f MW \nQ = %.4f MVAR  \nIa = %.4f A\nPF = %.4f\n';
fprintf(formatspec,Pmax,Q_h,Ia_h_pol,pf_h);

%Q1_i
%Capability curve
r = 3*((Vb * Ef_real_abs)/Xs_sat)*10^-6;
th = 0:pi/50:1.999*pi;
x=0;
y=0;
xunit = r * cos(th) + x;
yunit = r * sin(th) + y;
pgon=polyshape(xunit,yunit);
figure()
plot(pgon)
ylabel('\bfReactive power (MVAR)');
xlabel('\bfActive power (MW)');
hold on
y=3*(-(Vb)^2/Xs_sat)*10^-6;
x=0;
xunit = r * cos(th) + x;
yunit = r * sin(th) + y;
pgon=polyshape(xunit,yunit);
plot(pgon)
hold on
grid on
yline(3*(-(Vb)^2/Xs_sat)*10^-6)
xline(0)
yline(0)
hold off

%Q1_j

T_st = 0.04;
X_st = 0.1;
T_t = 1.15;
X_t = 0.2;
I_ss = Ef_real_abs / Xs_sat;
I_st = Ef_real_abs / X_st;
I_t  = Ef_real_abs / X_t;
t = 0:0.01:10;
I_sc = (I_st-I_t)*exp(-t/T_st)+(I_t-I_ss)*exp(-t/T_t)+I_ss;
figure()
plot(t,I_sc)
ylabel('\bfIsc (A)');
xlabel('\bft (s)');

%Q_k :
formatspec = 'K :\nI_st = %.4f\n ';
fprintf(formatspec,I_st);