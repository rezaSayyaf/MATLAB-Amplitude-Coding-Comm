message = 'signal';

for b = 1:3
    sig = coding_amp(message, b);
    variance = 0;
    
    while true
        variance = variance + 0.0001;
        sigma = sqrt(variance);
        
        noise = sigma * randn(1, length(sig));
        received = sig + noise;
        
        decoded = decoding_amp(received, b);
        
        if ~strcmp(decoded,message )
            fprintf("Bit rate = %d  -->  variance = %.6f\n", b, variance);
            break;
        end
    end
end
