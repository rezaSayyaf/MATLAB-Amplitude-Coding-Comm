function decoded_message = decoding_amp(message, bit_rate)

fs = 100;
t = 0:1/fs:(1-1/fs);

ref = 2*sin(2*pi*t);

samples_per_symbol = fs;
num_symbols = length(message) / samples_per_symbol;

decoded_bits = '';

for i = 1:num_symbols
    
    start_index = (i-1)*samples_per_symbol + 1;
    end_index = i*samples_per_symbol;
    
    segment = message(start_index:end_index);
    
    corr_value = sum(segment .* ref) / fs;
    
    max_level = 2^bit_rate - 1;
    level = round(corr_value * max_level);

    if level < 0
        level = 0;
    end
    
    if level > max_level
        level = max_level;
    end
    
    bits = dec2bin(level, bit_rate);
    
    decoded_bits = [decoded_bits bits];
    
end


characters = ['a':'z',' ','.',',','!','?',';'];

Mapset = cell(2,32);

for i = 1:32
    Mapset{1,i} = characters(i);
    Mapset{2,i} = dec2bin(i-1,5);
end


decoded_message = '';

for i = 1:5:length(decoded_bits)
    
    bit_group = decoded_bits(i:i+4);
    
    for j = 1:32
        
        if strcmp(bit_group , Mapset{2,j})
            
            decoded_message = [decoded_message Mapset{1,j}];
            break
            
        end
        
    end
    
end

end
