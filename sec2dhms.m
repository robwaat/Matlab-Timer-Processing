function [D, H, M, S] = sec2dhms(S)
%SEC2HMS Convert a number of seconds to days, hours, minutes and seconds.
arguments (Input)
    S {mustBeNumeric} % Number of seconds
end
arguments (Output)
    D {mustBeNumeric} % Integer number of complete days 
    H {mustBeNumeric} % Integer number of complete hours 
    M {mustBeNumeric} % Integer number of complete minutes 
    S {mustBeNumeric} % Fractional number of seconds 
end

% Convert to duration object
dur = seconds(S);

% Extract components
D = floor(days(dur));
dur = dur - days(D);
H = floor(hours(dur));
dur = dur - hours(H);
M = floor(minutes(dur));
dur = dur - minutes(M);
S = seconds(dur);
end