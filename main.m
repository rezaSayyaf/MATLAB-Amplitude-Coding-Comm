message = 'signal';

signal1 = coding_amp(message,1);
signal2 = coding_amp(message,2);
signal3 = coding_amp(message,3);

fs = 100;

t1 = (0:length(signal1)-1)/fs;
t2 = (0:length(signal2)-1)/fs;
t3 = (0:length(signal3)-1)/fs;

figure

plot(t1, signal1)
title('bit rate = 1 bit/sec')
xlabel('Time (s)')
ylabel('Amplitude')

figure

plot(t2, signal2)
title('bit rate = 2 bit/sec')
xlabel('Time (s)')
ylabel('Amplitude')

figure

plot(t3, signal3)
title('bit rate = 3 bit/sec')
xlabel('Time (s)')
ylabel('Amplitude')


decoded1 = decoding_amp(signal1,1);
decoded2 = decoding_amp(signal2,2);
decoded3 = decoding_amp(signal3,3);

disp('Decoded message for bit rate = 1:')
disp(decoded1)

disp('Decoded message for bit rate = 2:')
disp(decoded2)

disp('Decoded message for bit rate = 3:')
disp(decoded3)
