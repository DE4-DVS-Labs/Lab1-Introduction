# Lab 1 - Introduction to Matlab

***Peter Cheung, V2.0, 12 January 2027***

In this lab you will learn the MATLAB that you need for all the other labs.  In Part A you practise the basics on two images.  In Part B you use them to rotate an image.

| Part | Tasks | Time | For whom |
|---|---|---|---|
| **A: The basics** | 1 to 5 | 60 minutes | everybody |
| **B: Rotate an image** | 6 | 45 minutes | everybody |
| **Extension** | 7 to 9 | if you have time, or at home | anybody who wants more |

Work in pairs, but type on **both** laptops.  You learn MATLAB with your fingers, not with your eyes.

>**Already good at MATLAB?**  Do only the "Your turn" questions in Part A.  Then go to Part B, and write _Rotate_ from an empty file (Task 9).

---
## Before the lab
---

1. **Install MATLAB** by following the instructions on this webpage: https://www.mathworks.com/login/verification/tah/new

   Include these four toolboxes: _Image Processing_, _Computer Vision_, _Deep Learning_, _Statistics and Machine Learning_.
2. **New to MATLAB?**  Do the free course [MATLAB Onramp](https://matlabacademy.mathworks.com/details/matlab-onramp/gettingstarted).  It runs in your web browser and takes about two hours, or a little more if you have never programmed.
3. **Clone or download this repo** to your laptop.

If you could not finish these steps, tell us at the start of the lab.

---
# Part A: The basics
---

## Task 1 - Your first script (10 minutes)

Start MATLAB.  Use the "Current Folder" bar at the top of the window to go to the folder _matlab_ of this lab.

You can type commands in the **Command Window**, but they are lost when you close MATLAB.  It is better to keep them in a **script**, which is a file with commands.  Click _New Script_, and save it in the folder _matlab_ with the name _lab1.m_.  Put this in it, and click _Run_:

```matlab
%% Task 1
clear all           % remove all variables
close all           % close all figure windows
load clown          % read the image from the file clown.mat
imshow(clown)       % display it
```

<p align="center"> <img src="images/clown.jpg" /> </p>

Everything after **%** is a comment.  Two **%%** start a new section.  Start a new section for each task, and use _Run Section_ to run only that part.

>**No variable called _clown_?**  MATLAB has its own file with the same name.  If you are in another folder, `load clown` loads that file, and you see the variables _X_, _map_ and _caption_.  Go to the folder _matlab_ and try again.

Now try three things in the Command Window.

**1. The semicolon.**  Type these two lines.  What does the semicolon do?

```matlab
a = 3 + 4
b = 3 + 4;
```

An image has thousands of numbers, so do not forget the semicolon.  If numbers fill your screen, press Ctrl-C.

**2. Help.**  This opens the help page of a function.  Read the first lines, and then look at the examples:

```matlab
doc imshow
```

**3. An error.**  Type this, with a capital C:

```matlab
imshow(Clown)
```

MATLAB says that it does not recognise the name _Clown_.  Capital and small letters are different.  You will see many error messages in this module.  Always read the **first line**: it usually tells you what is wrong.

---
## Task 2 - An image is a table of numbers (10 minutes)

Look at the _Workspace_ window.  _clown_ is a 200 x 320 matrix: 200 rows and 320 columns.  Each number is the brightness of one pixel, from 0 (black) to 1 (white).

```matlab
%% Task 2
size(clown)
clown(20,319)       % the pixel in row 20, column 319
```

**The row always comes first**, counted from the top.  Then comes the column, counted from the left.

With a colon you can take many pixels at once.  This is called _slicing_:

```matlab
eye = clown(55:110, 145:225);           % rows 55 to 110, columns 145 to 225
upside_down = clown(end:-1:1, :);       % all rows, from the last to the first
small = clown(1:2:end, 1:2:end);        % every second row and every second column
figure
montage({clown, eye, upside_down, small}, 'BorderSize', 5, 'BackgroundColor', 'white')
```

_montage_ puts several images in one window.  Be careful: it **enlarges the small ones**, so you cannot see the real size here.

A colon alone means "all of them".  _end_ is the last row or column.

>**Your turn**
>1. Cut out the clown's **nose**.
>2. Make a mirror image, with left and right exchanged.
>3. What is the size of _small_?  Guess first, then use _size_.

---
## Task 3 - Colour, and two kinds of number (15 minutes)

Most images come from a file such as PNG or JPEG.  You read them with _imread_:

```matlab
%% Task 3
RGB = imread('peppers.png');
figure
imshow(RGB)
size(RGB)
class(RGB)
```

There are **three** numbers for each pixel: red, green and blue.  So a colour image is three tables on top of each other.  This displays them side by side:

```matlab
R = RGB(:,:,1);
G = RGB(:,:,2);
B = RGB(:,:,3);
figure
montage({R, G, B}, 'Size', [1 3])
```

The class is also different.  The clown is of type _double_, with values from 0 to 1.  The peppers are of type _uint8_: **whole numbers from 0 to 255, and nothing else**.  Guess the three answers before you run this:

```matlab
x = uint8(200);
x + 100
x - 250
x / 3
```

A _uint8_ cannot go above 255 or below 0, and it has no decimals.  MATLAB gives **no warning** when this happens.

```matlab
too_bright = RGB + 100;
figure
montage({RGB, too_bright})
```

The bright parts have lost their detail, because many different values have become 255.

So it is safer to change an image to _double_ before you calculate.  Use _im2double_, which also divides by 255.  Then all values are from 0 to 1, as in the clown.

```matlab
D = im2double(RGB);
class(D)
max(D(:))           % D(:) puts all the numbers in one long column
```

>**Your turn**
>1. The function _double_ changes the type but does **not** divide by 255.  Try `imshow(double(RGB))`.  What do you see, and why?
>2. Look at the garlic in the R, G and B images.  Why is it bright in all three?

**Remember this one.**  If an image is suddenly all white or all black in a later lab, first check its class and its largest value.

---
## Task 4 - Calculate with a whole image (10 minutes)

MATLAB can calculate with all the pixels in one line:

```matlab
%% Task 4
negative = 1 - clown;
darker = 0.5 * clown;
figure
montage({clown, negative, darker}, 'Size', [1 3])
```

Now multiply the image by itself:

```matlab
clown * clown
```

This is an error, because `*` means _matrix_ multiplication.  Read the message to the end: it even tells you what to do.  To multiply **pixel by pixel**, put a dot in front: `.*`  The same is true for `./` and `.^`

```matlab
squared = clown .* clown;       % the same as clown.^2
```

You can also ask a question about every pixel.  The answer is a _mask_: an image with only 1 (true) and 0 (false).

```matlab
mask = clown > 0.5;             % which pixels are brighter than 0.5?
class(mask)
sum(mask(:))                    % how many are there?
100 * mean(mask(:))             % and in per cent?
only_bright = clown .* mask;    % keep these pixels, and make the others black
figure
montage({clown, mask, only_bright}, 'Size', [1 3])
```

>**Your turn**
>1. Is _squared_ brighter or darker than _clown_?  Explain it with the numbers 0, 0.5 and 1.
>2. What percentage of the pixels is darker than 0.1?

---
## Task 5 - Write your own function (15 minutes)

A loop repeats something.  Try this one:

```matlab
%% Task 5
for k = 1:5
    disp(k^2)
end
```

A **function** is a small program with inputs and outputs.  You will now make one that shows only a round part of the picture, like a spotlight.

Click _New_ and then _Function_.  Delete what is there, put in the lines below, and save the file as _Spotlight.m_ in the folder _matlab_.  **The file must have the same name as the function.**

```matlab
function [Out] = Spotlight(In, Radius)
% Keeps the pixels near the centre, and makes the others black.

nRows = size(In,1);                             % height
nCols = size(In,2);                             % width
cp = [round(nRows/2), round(nCols/2)];          % the centre point [row, column]

Out = zeros(nRows, nCols);                      % start with a black image
for r = 1:nRows                                 % go through all the rows ...
    for c = 1:nCols                             % ... and all the columns
        distance = norm([r, c] - cp);           % how far is this pixel from the centre?
        if distance <= Radius
            Out(r,c) = In(r,c);                 % near the centre: copy the pixel
        end
    end
end
end
```

Now use it.  Put this in your script _lab1.m_:

```matlab
spot = Spotlight(clown, 80);
figure
imshow(spot)
```

Read the function line by line with your partner.  Explain to each other what each line does.  You will need the same structure in Part B.

>**Your turn**
>1. Change the function, so that the pixels outside the circle are **half as bright** and not black.  (Hint: _else_.)
>2. You can do the same without a loop, using a mask as in Task 4.  When is a loop easier to understand, and when is a mask?

---
### Checkpoint

Before Part B, make sure that you can do these things.  If one of them is not clear, ask us now.

- [ ] run a script, and get help on a function
- [ ] cut out a part of an image
- [ ] explain the difference between _uint8_ and _double_
- [ ] explain the difference between `*` and `.*`
- [ ] make a mask
- [ ] say what each line of _Spotlight_ does

---
# Part B: Rotate an image
---

## Task 6 - Image rotation (45 minutes)

You will complete a function that rotates a grey scale image about its centre by _Theta_ **radians**.  (To change degrees to radians, multiply by pi/180.  For example, 30 degrees is pi/6.)

<p align="center"> <img src="images/rotated.jpg" /> </p>

The rules:
* The result has the same size as the original, so some parts are cut off.
* If a pixel comes from outside the original image, it is black.
* Use the nearest pixel: if you need the pixel at (34.43, 46.667), take the one at (34, 47).

### Step 1: The idea

We could take each pixel of the original and calculate where it goes.  This is called _forward mapping_, and it does not work well.  Because of rounding, some pixels of the result are never painted, and the result has **holes**:

<p align="center"> <img src="images/forward_mapping.jpg" /> </p>

So we do it the other way round.  For each pixel of the **result**, we calculate where it **came from**.  This is called _reverse mapping_.  Now every pixel of the result gets a value:

<p align="center"> <img src="images/reverse_mapping.jpg" /> </p>

```text
For each pixel in the result
	Work out where it came from in the original
	If that place is inside the original
		Copy the pixel
```

Compare this with _Spotlight_.  Only the question inside the loop is different.

### Step 2: The mathematics

We measure all positions from the centre.  When the image is turned by _Theta_, a pixel moves like this:

```math
\begin{pmatrix} row_{new} \\ col_{new} \end{pmatrix} = \begin{pmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{pmatrix} \begin{pmatrix} row_{old} \\ col_{old} \end{pmatrix}
```

A positive _Theta_ turns the image **anticlockwise** on the screen.  The example picture above was made with a negative _Theta_.

>**This looks different in my maths book!**  Books use (x, y) with y pointing up.  MATLAB uses (row, column), and the row number increases as you go **down**.  So the two sine terms change places.

You do not have to understand every detail of the matrix today.  We come back to it in Lecture 10.  But check that it does the right thing.  Take a point 10 pixels to the **right** of the centre, and turn it by 90 degrees anticlockwise.  Where should it be?

```matlab
%% Task 6
Theta = pi/2;
tm = [cos(Theta), -sin(Theta); sin(Theta), cos(Theta)];
tm * [0; 10]        % the point: 0 rows down, 10 columns to the right
```

The answer is -10 and 0: 10 rows **up**.  (MATLAB shows -10.0000 and 0.0000.  The extra zeros mean that there is a very small rounding error.)

To go back from the new position to the old one, we need the **inverse** of the matrix.  MATLAB calculates it with _inv_.

### Step 3: Complete the function

Open the file _Rotate.m_ in the folder _matlab_.  The loops are there already.  You have to change **four lines**, marked TODO 1 to TODO 4.  The function also runs before you change anything, but then it only copies the image.

Change **one line at a time**, and test after each change.  If MATLAB gives an error, you know which line caused it:

```matlab
turned = Rotate(clown, pi/6);
figure
imshow(turned)
```

1. **TODO 1:** put in the matrix from Step 2.
2. **TODO 2:** calculate the inverse of _tm_.  The picture is still not turned, because the loop does not use the matrix yet.  (The editor may underline the inverse in orange later.  This is advice and not an error.)
3. **TODO 3:** calculate where the pixel came from.  Subtract the centre, multiply by _rtm_, add the centre again, and round.
4. After TODO 3 you will get an **error**.  Read its first line.  Which row and column does the function ask for?  Then do **TODO 4** to repair it.

>**A row or a column?**  _p_ and _cp_ are rows of two numbers, but the matrix needs a column.  The sign **'** turns a row into a column: if `v = [1, 2]`, then `v'` is a column.

### Step 4: Test it

A program that gives a picture is not always right.  Test it with angles for which you know the answer:

```matlab
isequal(Rotate(clown, 0), clown)        % 1 means that the two images are the same
figure
montage({Rotate(clown, pi/2), Rotate(clown, pi), Rotate(clown, -pi/6)}, 'Size', [1 3])
```

>**Your turn**
>1. Is each of the three pictures what you expect?
>2. Rotate the image by 30 degrees, and then rotate the **result** by -30 degrees.  Is it the same as the original?  What is lost, and why?

If you are stuck for more than ten minutes, ask us.  There is also a solution in the folder _solutions_.  If you use it, close it again, and then write the four lines yourself.

---
# Extension
---

## Task 7 - Compare with MATLAB's own function

MATLAB can rotate images with one line.  _imrotate_ uses **degrees**:

```matlab
%% Task 7
A = Rotate(clown, pi/6);
B = imrotate(clown, 30, 'crop');
C = imrotate(clown, 30, 'bilinear', 'crop');
figure
imshowpair(A, B)        % grey: the same.  Green or magenta: different
figure
montage({A, B, C}, 'Size', [1 3])
```

1. _A_ and _B_ are not exactly the same.  **Zoom in** on the eye in the first figure to see the coloured pixels.  Why are there differences?  Look at how _Rotate_ calculates the centre.  Where is the real centre of an image with 200 rows: at row 100, or between rows 100 and 101?
2. Cut the same small part out of _B_ and _C_, and look at the edges.  Which one is smoother?  (Lecture 11 explains why.)

>In later labs you will nearly always use the built-in functions.  You have now written one yourself, so you know what is inside.

## Task 8 - Image shearing

Write a function that shears an image in the x and y directions, as shown below (with Xshear = 0.1 and Yshear = 0.5).

<p align="center"> <img src="images/sheared.jpg" /> </p>

```text
function [Out] = Shear(In, Xshear, Yshear)
```

* The rules are the same as for _Rotate_: same size, nearest pixel, black outside.
* The centre pixel does not move.
* Each pixel moves sideways by Xshear × (its vertical distance from the centre), and vertically by Yshear × (its horizontal distance from the centre).

<p align="center"> <img src="images/shear_plot.jpg" /> </p>

Start with a copy of your _Rotate.m_.  Which lines do you have to change?  Remember that MATLAB uses (row, column).

## Task 9 - Rotate from an empty file

Close all files, and write _Rotate_ again without help.  Then try to make it work for colour images too.

---
# For your logbook

Answer these questions in your own words:

1. Which error message did you see most often today?  What did it mean?
2. Why do we use reverse mapping and not forward mapping?
3. Give one example where a calculation with _uint8_ gives a wrong result, and say how you avoid it.
