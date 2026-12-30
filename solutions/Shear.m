function [Out] = Shear(In, Xshear, Yshear)
% Out = Shear(In, Xshear, Yshear)
%
% Shears a grey scale image about its centre.

% Work out the size of the source image
nRows = size(In,1);                 % number of rows    = height
nCols = size(In,2);                 % number of columns = width

% Work out the centre point of the image, since we want to shear about this point.
cp = [round(nRows/2), round(nCols/2)];

% The forward transformation matrix for a point [row; column].
% (For [x; y] Xshear and Yshear change places, as in Equation 3 of the lab sheet.)
tm = [ 1,      Yshear ;
       Xshear, 1      ];

% Calculate the reverse mapping by matrix inversion.
% Note: there is no inverse if Xshear*Yshear = 1.
rtm = inv(tm);

Out = zeros(nRows, nCols);          % start with a black image of the same size
for c = 1:nCols
    for r = 1:nRows
        p = [r, c];                 % point on the destination image
        sp = round(rtm*(p-cp)' + cp');   % nearest corresponding point on the source image
        % If the source pixel is inside the image, copy it. Otherwise leave it black.
        if sp(1) >= 1 && sp(2) >= 1 && sp(1) <= nRows && sp(2) <= nCols
            Out(r,c) = In(sp(1), sp(2));
        end
    end
end
end
