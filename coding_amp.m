function encoded_signal = coding_amp(message, bit_rate)
    characters = ['a':'z', ' ', '.', ',', '!', '?', ';']; 
    Mapset = cell(2, 32);
    for i = 1:32
        Mapset{1, i} = characters(i);
        Mapset{2, i} = dec2bin(i-1, 5);
    end
    binary_str = '';
    for k = 1:length(message)
        char = message(k);
        for j = 1:32
            if Mapset{1, j} == char
                binary_str = [binary_str, Mapset{2, j}];
                break;
            end
        end
    end
    fs = 100;
    t = 0 : 1/fs : (1 - 1/fs);
    
    encoded_signal = [];
    
    for i = 1:bit_rate:length(binary_str)
        current_bits = binary_str(i : i+bit_rate-1);
        amplitude = bin2dec(current_bits) / (2^bit_rate - 1);
        signal_part = amplitude * sin(2*pi*t);
        encoded_signal = [encoded_signal, signal_part];
    end
end
