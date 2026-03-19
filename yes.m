clc;
clear;
em = imread('totoro.jpg', AutoOrient=true); % so the pic outputs in portrait
im_g = rgb2gray(em);


% Add this before edge detection
im_g_smooth = imgaussfilt(im_g, 1.5); % Adjust 1.5 to be higher if the background is very busy

edges = edge(im_g_smooth, 'log');
se = strel('disk', 2);
dilated_edges = imdilate(edges, se);
mask = imfill(dilated_edges, 'holes');
mask = imgaussfilt(double(mask), 2);

f1 = fspecial("average", 25);
blurred_img = imfilter(double(em), f1, 'replicate');


foreground = bsxfun(@times, double(em), (mask));
background = bsxfun(@times, double(blurred_img), (1 - mask));

final_result = uint8(foreground + background);

figure('Name','DEBUG','NumberTitle','off');
subplot(1,3,1);
imshow(em);
title('Orig');

subplot(1,3,2);
imshow(dilated_edges);
title('Dilated Edge');

subplot(1,3,3);
imshow(mask);
title('Filled Mask');

figure('Name','FINAL','NumberTitle','off');
subplot(1,2,1);
imshow(em);
title('Orig');

subplot(1,2,2);
imshow(final_result);
title('Final');