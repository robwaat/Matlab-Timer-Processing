function str = sec2strdhms(S)
%SEC2STRDHMS Convert a number of seconds to a string.
%   String will have format:
%   D days, H hrs, M mins, S.SSSS sec
arguments (Input)
    S {mustBeNumeric} % Total number of seconds
end

arguments (Output)
    str {mustBeText} % Formatted duration string
end

% Convert to components
[D,H,M,S] = sec2dhms(S);

% Format as string
str = compose("%d days, %d hrs, %d mins, %.4f sec", D, H, M, S);
end