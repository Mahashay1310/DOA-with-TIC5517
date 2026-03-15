close all;
clear all;
clc;

Fs = 1000;              % Sampling frequency in Hz
T = 1;                  % Duration in seconds
R = 2;                  % Factor 
Ts = 1/Fs;
t = 0:1/Fs:T-1/Fs;      % Time vector

% Frequency modulation parameters
fc = 100;               % Carrier frequency in Hz
fdev = 50;              % Frequency deviation in Hz

% Generate wideband signal
message_signal = cos(2*pi*10*t);  % Example: a low-frequency message signal
wideband_signal = cos(2*pi*fc*t + 2*pi*fdev*cumsum(message_signal)/Fs);

% Plot signals
figure;
subplot(3,1,1);
plot(t, message_signal);
title('Message Signal');
xlabel('Time (s)');
ylabel('Amplitude');
figure(10);
n5= 0:Fs/length(message_signal):Fs/2;
out = abs(fft(message_signal));
plot(n5(1,1:end-1),out(1,1:(end/2)));


subplot(3,1,2);
plot(t, wideband_signal);
title('Wideband Signal');
xlabel('Time (s)');
ylabel('Amplitude');
subplot(3,1,3);
%plot in Frequency domain
n1= 0:Fs/length(wideband_signal):Fs/2;     % Frequency scale
op = abs(fft(wideband_signal));
plot(n1(1,1:end-1),op(1,1:(end/2)));

%low pass fiter -IIR_Butterworth-10(fc = 90)
Length = length(wideband_signal);
Y = zeros(1,Length);%array declaration
OUTPUT = [];
Y1 = zeros(1,Length);
Y2 = zeros(1,Length);
Y3 = zeros(1,Length);
Y4 = zeros(1,Length);
Y5 = zeros(1,Length);
%coefficient
a1 = -1.558056762873365697075200841936748474836 ;
a2 =   0.84532184215864480947288939205463975668  ;
b0 = 1 ;
b1 = 2;
b2 = 1 ;
a3 = -1.35824805613063070985901958920294418931 ;
a4 =  0.608673614961926290334304212592542171478  ;
b3 = 1;
b4 = 2 ;
b5 = 1;
a5 = -1.2246515810130951251721853623166680336  ;
a6 =  0.450445430056040818644902401501894928515;
b6 = 1;
b7 = 2;
b8 = 1 ;
a7 = -1.142972168817016909159178794652689248323;
a8 =  0.353706462021181999855201638638391159475;
b9 =  1;
b10 = 2 ;
b11 = 1 ;
a9 = -1.104252457606626158792550995713099837303;
a10 =  0.307847844722258401350956091846455819905;
b12 = 1;
b13 = 2 ;
b14 = 1 ;
x = wideband_signal;
for n = 3:Length
    Y1(n) = -a1*Y1(n-1)-a2*Y1(n-2)+b0*x(n)+b1*x(n-1)+b2*x(n-2);
    Y2(n) = -a3*Y2(n-1)-a4*Y2(n-2)+b3*Y1(n)+b4*Y1(n-1)+b5*Y1(n-2);
    Y3(n) = -a5*Y3(n-1)-a6*Y3(n-2)+b6*Y2(n)+b7*Y2(n-1)+b8*Y2(n-2);
    Y4(n) = -a7*Y4(n-1)-a8*Y4(n-2)+b9*Y3(n)+b10*Y3(n-1)+b11*Y3(n-2);
    Y5(n) = -a9*Y5(n-1)-a10*Y5(n-2)+b12*Y4(n)+b13*Y4(n-1)+b14*Y4(n-2);
end
OUTPUT = Y5;

% Plot signals
figure(2);
subplot(2,1,1); 
plot(t,OUTPUT);
subplot(2,1,2); 
op1 = abs(fft(OUTPUT));
plot(n1(1,1:end-1),op1(1,1:(end/2)));


%High pass fiter -IIR_Butterworth-10(fc = 90)
% Length = length(wideband_signal);
OUTPUT1 = [];
Y6 = zeros(1,Length);
Y7 = zeros(1,Length);
Y8 = zeros(1,Length);
Y9 = zeros(1,Length);
Y10 = zeros(1,Length);
%coefficient
a11 = -1.558056762873365697075200841936748474836 ;
a12 =   0.84532184215864480947288939205463975668  ;
b15 = 1 ;
b16 = -2 ;
b17 = 1 ;
a13 = -1.358248056130630487814414664171636104584 ;
a14 =   0.608673614961926179312001750076888129115  ;
b18 = 1;
b19 = -2 ;
b20 = 1;
a15 = -1.2246515810130951251721853623166680336  ;
a16 =  0.450445430056040818644902401501894928515;
b21 = 1;
b22 = -2;
b23 = 1 ;
a17 = -1.142972168817016909159178794652689248323;
a18 =  0.353706462021181944344050407380564138293;
b24 =  1;
b25 = -2 ;
b26 = 1 ;
a19 = -1.10425245760662571470334114565048366785 ;
a20 = 0.307847844722258290328653629330801777542;
b27 = 1;
b28 = -2 ;
b29 = 1 ;
x = wideband_signal;
for n = 3:Length
    Y6(n) = -a11*Y6(n-1)-a12*Y6(n-2)+b15*x(n)+b16*x(n-1)+b17*x(n-2);
    Y7(n) = -a13*Y7(n-1)-a14*Y7(n-2)+b18*Y6(n)+b19*Y6(n-1)+b20*Y6(n-2);
    Y8(n) = -a15*Y8(n-1)-a16*Y8(n-2)+b21*Y7(n)+b22*Y7(n-1)+b23*Y7(n-2);
    Y9(n) = -a17*Y9(n-1)-a18*Y9(n-2)+b24*Y8(n)+b25*Y8(n-1)+b26*Y8(n-2);
    Y10(n)= -a19*Y10(n-1)-a20*Y10(n-2)+b27*Y9(n)+b28*Y9(n-1)+b29*Y9(n-2);
end
OUTPUT1 = Y10;

% Plot signals
figure(3);
subplot(2,1,1); 
plot(t,OUTPUT1);
subplot(2,1,2); 
op2 = abs(fft(OUTPUT1));
plot(n1(1,1:end-1),op2(1,1:(end/2)));

%decimation of OUTPUT
t1= 0:R*Ts:1000*Ts;
% decimation of input 
op3 = OUTPUT(1:R:length(OUTPUT));
op4 = abs(fft(OUTPUT));
op5 = OUTPUT1(1:R:length(OUTPUT1));
op6 = abs(fft(OUTPUT1));


%plot of TD
figure(4);
subplot(2,1,1);
plot(t1(1,1:end-1),op3);
subplot(2,1,2);
plot(t1(1,1:end-1),op5);

%plot of FD
figure(5);
subplot(2,1,1);
plot(n1(1,1:end-1),op4(1,1:end/2));
subplot(2,1,2);
plot(n1(1,1:end-1),op6(1,1:end/2));

%plotting of signal 
figure(6);
subplot(5,1,1);
plot(t, wideband_signal);
title('Wideband Signal');
subplot(5,1,2);
plot(t,OUTPUT);
title('Signal after LPF');
subplot(5,1,3);
plot(t,OUTPUT1);
title('Signal after HPF');
subplot(5,1,4);
plot(t1(1,1:end-1),op3);
title('Signal after LPF+Decimated');
subplot(5,1,5);
plot(t1(1,1:end-1),op5);
title('Signal after HPF+Decimated');


%plotting of signal 
figure(7);
subplot(5,1,1);
plot(n1(1,1:end-1),op(1,1:end/2));
title('Wideband Signal');
subplot(5,1,2);
plot(n1(1,1:end-1),op1(1,1:end/2));
title('Signal after LPF');
subplot(5,1,3);
plot(n1(1,1:end-1),op6(1,1:end/2));
title('Signal after HPF');
subplot(5,1,4);
plot(n1(1,1:end-1),op4(1,1:end/2));
title('Signal after LPF+Decimated');
subplot(5,1,5);
plot(n1(1,1:end-1),op6(1,1:end/2));
title('Signal after HPF+Decimated');