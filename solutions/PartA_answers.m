% Lab 1, Part A: answers to "Your turn".
% Run this file from the folder "matlab".

load clown

%% Task 2
nose = clown(90:157, 20:120);           % your numbers can be a little different
mirror = clown(:, end:-1:1);
small = clown(1:2:end, 1:2:end);
size(small)                             % 100 x 160: half the height and half the width
figure
montage({nose, mirror, small})

%% Task 3
RGB = imread('peppers.png');
figure
imshow(double(RGB))
% Nearly everything is white.  For an image of type double, imshow expects
% values from 0 (black) to 1 (white).  Here the values go up to 255, and
% everything above 1 is shown at full brightness.  Use im2double instead.
%
% The garlic is nearly white, and white light has a lot of red, green and blue.

%% Task 4
squared = clown.^2;
% Darker.  0 stays 0 and 1 stays 1, but 0.5 becomes 0.25.
dark = clown < 0.1;
100 * mean(dark(:))                     % about 44 per cent

%% Task 5: with a loop
% In Spotlight.m, change the "if" to:
%
%         if distance <= Radius
%             Out(r,c) = In(r,c);
%         else
%             Out(r,c) = 0.5 * In(r,c);
%         end

%% Task 5: without a loop
[nRows, nCols] = size(clown);
cp = [round(nRows/2), round(nCols/2)];
[c, r] = meshgrid(1:nCols, 1:nRows);    % the column and the row number of every pixel
inside = sqrt((r - cp(1)).^2 + (c - cp(2)).^2) <= 80;
spot = clown .* inside + 0.5 * clown .* ~inside;
figure
imshow(spot)
% The mask needs fewer lines and is faster.  The loop is easier to read, and
% it is easier when each pixel needs several steps, as in Rotate.
