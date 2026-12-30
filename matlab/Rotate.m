function [Out] = Rotate(In, Theta)
% Out = Rotate(In, Theta)
%
% Rotates a grey scale image by Theta RADIANS about its centre.
% Positive Theta turns the image anticlockwise on the screen.
%
% Change the four lines marked TODO.  Test after each change.

nRows = size(In,1);                             % height
nCols = size(In,2);                             % width
cp = [round(nRows/2), round(nCols/2)];          % the centre point [row, column]

tm = [1, 0; 0, 1];      % TODO 1: the rotation matrix (Step 2 of the lab sheet)
rtm = tm;               % TODO 2: the inverse of tm

Out = zeros(nRows, nCols);                      % start with a black image
for r = 1:nRows
    for c = 1:nCols
        p = [r, c];     % this pixel of the result
        sp = p';        % TODO 3: where did it come from in the original image?
        if true         % TODO 4: is sp inside the original image?
            Out(r,c) = In(sp(1), sp(2));
        end
    end
end
end
