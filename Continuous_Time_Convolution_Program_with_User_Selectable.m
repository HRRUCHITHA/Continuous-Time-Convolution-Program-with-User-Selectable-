function main()
    disp('Select first signal:');
    disp('1: Sine wave');
    disp('2: Unit step');
    disp('3: Exponential decay');
    disp('4: Draw your own signal');
    choice1 = input('Enter choice (1-4): ');

    if choice1 == 4
        [t1, signal1] = draw_signal();
    else
        [t1, signal1] = standard_signals(choice1);
    end

    disp('Select second signal:');
    choice2 = input('Enter choice (1-4): ');

    if choice2 == 4
        [t2, signal2] = draw_signal();
    else
        [t2, signal2] = standard_signals(choice2);
    end

    t_conv = linspace(0, t1(end) + t2(end), length(signal1) + length(signal2) - 1);
    conv_result = conv(signal1, signal2, 'full');

    figure;
    subplot(3, 1, 1);
    plot(t1, signal1);
    title('First Signal');

    subplot(3, 1, 2);
    plot(t2, signal2);
    title('Second Signal');

    subplot(3, 1, 3);
    plot(t_conv, conv_result);
    title('Convolution Result');

    tight_layout();
end

function [t, signal] = draw_signal()
    title('Draw your signal');
    xlim([0, 10]);
    ylim([-1, 1]);
    grid on;
    axis equal;
    points = ginput; 
    close;

    t = points(:, 1);
    signal = points(:, 2);
end

function [t, signal] = standard_signals(choice)
    t = linspace(0, 10, 1000);
    switch choice
        case 1
            signal = sin(t);
        case 2
            signal = heaviside(t);
        case 3
            signal = exp(-t) .* heaviside(t);
        otherwise
            error('Invalid choice');
    end
end

