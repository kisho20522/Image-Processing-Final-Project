I = imread('totoro.jpg');
I = imrotate(I, 270);

Blur = imgaussfilt(I, 64);

%CROP
    x = [2775, 1691, 1520, 2071, 5020, 5552, 4953];
    y = [2963, 5131, 6805, 7614, 7614, 5407, 3343];

    %Close the points
    x = [x, x(1)];
    y = [y, y(1)];

    mask = poly2mask(x, y, rows, cols);

%Threshold Original
    G = rgb2gray(I);
    BW = (G > 153) & (G < 250);

%Combine
    BW_masked = BW & ~(mask);

%Cleanup
    BW_clean = bwareaopen(BW_masked, 200);   % remove small specks
    BW_clean = imclose(BW_clean, strel('disk', 5)); % connect broken parts
    BW_clean = imfill(BW_clean, 'holes');    % fill inside regions

%Combine
    mask3 = repmat(~BW_clean, [1 1 3]);   % make mask 3-channel
    
    Final = Blur;        % Blurred Image
    Final(mask3) = I(mask3);   % Replace masked region with the original image

figure('Name', 'TOTORO');
subplot(2,3,1)
imshow(I)
title('Normal')

subplot(2,3,2)
imshow(Blur)
title('Blurred')

subplot(2,3,3)
imshow(mask)
title('Mask')

subplot(2,3,4)
imshow(BW_clean)
title('Cleaned Binary')

subplot(2,3,5)
imshow(Final)
title('Original on Blurred')
