clc
clear all

%% Parameters Definition
wb=163.6788;
ub=wb*2;
sb=2*ub*cos(pi()/6);

up=43.8786;
wp=up/2;
sp=2*up*cos(pi()/6);

B1=[0;-wb;0];
B2=[sqrt(3)/2*wb;wb/2;0];
B3=[-sqrt(3)/2*wb;wb/2;0];

L1=524;
L2=1244;
%% Weights of Arms and lower base 
m_L1=0.2;
m_L2=0.05;
m_b=0.1;
%% PID controller parameters

p=30;
i=1.2;
d=0.17;
n=1000;

ls=4;

%% Dc Motor
wn=500;
Zet=0.9;

s = tf('s');
P_motor = wn^2/(s^2+2*Zet*wn*s+wn^2)*s;

%% Create Spline
fx=1;
fy=1;
fz=3;

t=linspace(1,2.5*pi());
tray_x=500*sin(fx*t);
tray_y=500*sin(fy*t+pi()/2);
tray_z=-1200+300*sin(fz*t);


Tray=[tray_x',tray_y',tray_z'];
%Tray=[out.xtray.data,out.ytray.data,out.ztray.data];
    
%% Angles

[Tit1a,Tit2a,Tit3a]=finverse_K(0,600,-900,wb,up,sp,wp,L1,L2);
[Tit1b,Tit2b,Tit3b]=finverse_K(0,-600,-1200,wb,up,sp,wp,L1,L2);