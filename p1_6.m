message = 'signal';

signal1 = coding_amp(message,1);
signal2 = coding_amp(message,2);
signal3 = coding_amp(message,3);

variance = 0.001;
sigma = sqrt(variance);

noise_1 = sigma * randn(1, length(signal1));
noise_2 = sigma * randn(1, length(signal2));
noise_3 = sigma * randn(1, length(signal3));


signal1 = signal1 + noise_1 ;
signal2 = signal2 + noise_2 ;
signal3 = signal3 + noise_3 ;

decoded1 = decoding_amp(signal1,1);
decoded2 = decoding_amp(signal2,2);
decoded3 = decoding_amp(signal3,3);

disp('Decoded message for bit rate = 1:')
disp(decoded1)

disp('Decoded message for bit rate = 2:')
disp(decoded2)

disp('Decoded message for bit rate = 3:')
disp(decoded3)
