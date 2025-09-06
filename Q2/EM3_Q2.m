clear
S = 50e3;
f = 60;
Sl = 120e3;
V_lv = 230;
V_hv = 2300;
pf=0.85;
Zt = 0.012 + 1i*0.016;

%Q2_a :
a = 2300/230;
Is = Sl/(sqrt(3)*V_lv);
I2 = Is/sqrt(3);
I1 = I2/a;
formatspec = 'A :\nIs = %.4f A\nI2 = %.4f A\nI2 = %.4f A\n';
fprintf(formatspec,Is,I2,I1);

%Q2_b : 
Zeq1 = Zt*(a^2);
phi = acos(pf);
V1 = V_hv + I1*exp(1i*-phi)*Zeq1;
V1_abs = abs(V1);
V1_ll = V1_abs * sqrt(3);
formatspec = 'B :\nV1 = %.4f V \nV1_LL = %.4f V\n';
fprintf(formatspec,V1_abs,V1_ll);

%Q2_c : 
VR = ((V1_abs-V_hv)/V_hv)*100;
formatspec = 'C :\nVR = %.4f \n';
fprintf(formatspec,VR);

%Q2_d :
%Sc test
Vsc = 2300;
Isc = 3.857;
Psc = 4435;
Req = Psc/Isc^2;
Zeq = Vsc/Isc;
Xeq = sqrt(Zeq^2 - Req^2);


%OC test
Voc = 230;
Ioc = 0.6079;
Poc = 69.91;
Rc = Voc^2/Poc;
Ic = Voc/Rc;
Im = sqrt(Ioc^2 - Ic^2);
Xm = Voc/Im;

formatspec = ['D :\nPsc = %.4f\tVsc = %.4f\tIsc= %.4f \n' ...
              'Req = %.4f \tZeq = %.4f \tXeq = %.4f\nPoc = %.4f \t' ...
              'Voc = %.4f \tIoc = %.4f \nRc = %.4f \tIc = %.4f \t' ...
              '\nIm = %.4f \tXm = %.4f \n'];
fprintf(formatspec,Psc,Vsc,Isc,Req,Zeq,Xeq,Poc,Voc,Ioc,Rc,Ic,Im,Xm);

%Q2_e : 
Pmax = sqrt(3)*V_lv*I2;
Q_A = V_lv*I2*sind(150-120);
Q_C = V_lv*I2*sind(30-60);
Q = Q_A + Q_C;
S_Lmax = sqrt(Pmax^2 + Q^2);
P_A = (sqrt(3)/2)*V_lv*I2;
S_LA = sqrt(P_A^2 + Q_A^2);
I_L = (S_Lmax/S)*100;
formatspec = ['E :\nPmax = %.4f \nV = %.4f \nI_L = %.4f \n' ...
              'S_Lmax = %.4f \nS_LA = %.4f \nQ_A = %.4f \n' ...
              'Q_C = %.4f\nQ = %.4f\nP_A = %.4f\n'];
fprintf(formatspec,Pmax,V_lv,I_L,S_Lmax,S_LA,Q_A,Q_C,Q,P_A);
