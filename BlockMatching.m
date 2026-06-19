% Block Matching for Edge Detection
%

% Parameters
levels = 256;
windowSize = 3;
scaleFactor = 10;
threshold = 15;

% Read input image
inputImg = rgb2gray(imread('input.png'));

% Get image size
[rows,cols] = size(inputImg);

% Convert from uint8 to double
inputImg = double(inputImg);

% Compute initial matching cost
C0 = zeros(rows,cols,levels);
for d = 0:levels-1
	C0(:,:,d+1) = abs(inputImg-d);
end

% Compute aggregated matching cost
C1 = imboxfilt3(C0,[windowSize windowSize 1]);

% Create output images
output = min(C1,[],3);
outputImg1 = uint8(output*scaleFactor);
outputImg2 = uint8((output>threshold)*255);

% Show output images
figure; imshow(outputImg1)
figure; imshow(outputImg2)

% Save output images
imwrite(outputImg1,'output1.png')
imwrite(outputImg2,'output2.png')
