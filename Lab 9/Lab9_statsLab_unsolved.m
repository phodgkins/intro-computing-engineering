%% Introduction:  
% The Center for Disease Control (CDC) conducts an annual
% survey of health-related information for individuals in the U.S.  The
% data can be found at https://www.cdc.gov/brfss/annual_data. In this lab
% we'll look at a subset of the data for one year, for 20000 people but
% for only 9 variables.  Some of these variables are numerical (age, 
% height, weight, desired weight) while others are categorical (smoking
% status, enrolled in health plan, (binary) gender, etc.)

%% Step 1: data read-in
% take a look at the files provided: cdc.csv and cscNumeric.csv.  The
% 'csvread' command in Matlab works with numerical variables, so 
% you will likely want to use 'cdcNumeric.csv'.  For an extra challege,
% probably after lab, you could think about how to read in 'cdc.csv'.
% The first line in the file is column names, so won't be read in nicely by
% 'csvread'. However, you can read the help on 'csvread'
% and figure out how to read in the file starting at the 2nd line.
% Weirdly for Matlab, this command uses zeros-based counting, so the first
% line in the file is 'line 0'.

% use the csvread command to read in data stored in file , starting from row 2

 data = csvread('cdcNumeric.csv', 1);
 

%% Step 2
% pull out the variables for general health, exercise, healthplan enrollment,
% smoking, height, weight, desired weight, and gender. Each of these is one
% column in the matrix you just read in.  Pull each column out into an 
% appropriately named variable.

 generalHealth = data(:, 2);
 exercise = data(:, 3);
 healthplan = data(:, 4);
 smoking = data(:, 5);
 height = data(:, 6);
 weight = data(:, 7);
 desiredWeight = data(:, 8);
 age = data(:, 9);
 gender = data(:, 10);

%% Step 3: Histograms
% Make a histogram of all ages in the study.  What is the average age?  
% Are the ages distributed according to a Gaussian (normal) distribution?  
% Use qqplot to check this.  Find the minimum and maximum ages in the
% study.

 figure(1)
 histogram(age)
 xlabel("Age")
 ylabel("Frequency")
 title("Age Histogram")
 
 figure(2)
 qqplot(age);
 title("QQPlot Age")
 
 averageAge = mean(age);
 maxAge = max(age);
 minAge = min(age);


%% Step 4: Boxplots of height
%  Do a boxplot of height as a function of gender.  What are the median,
% 25th, and 75th percentiles for female height, in inches?  check the 
% values using the 'quantile' command (hint: logical indexing or 'find' 
% will make this much easier)

 females = gender(gender > 0);
 males = gender (gender < 1);
 heightMale = height(gender < 1);
 heightFemale = height(gender > 0);
 
 figure(3)
 boxplot(height, gender, 'Labels', {'Males', 'Females'});
 ylabel("Height (in)");
 title("Height as a function of Gender")

 medianHeightF = quantile(heightFemale, 0.5);
 percentile25 = quantile(heightFemale, 0.25);
 percentile75 = quantile(heightFemale, 0.75);

%% Step 5: General health vs. exercise
% Does exercise improve general health? Make a boxplot of general health 
% as a function of whether or not the subjects do any exercise. A warning:
% boxplots of categorical variables can be a bit boring.

 figure(4)
 boxplot(generalHealth, exercise, 'Labels', {'Does not exercise', 'Does exercise'})
 title("General Health as a function of exercise")
 ylabel("General Health Index")
 
%% Step 6: Age vs. smoking.  
% Use boxplots to see if the age of the subject relates to smoking status? 
% Do smokers have a different average age than non-smokers?  You should 
% see that smokers are on average slightly older than non-smokers.  

 figure(5)
 boxplot(age, smoking, 'Labels', {'Does not smoke', 'Does smoke'});
 title("Age as a function of smoking");
 ylabel("Age")

% One interpretation of the result above is that smoking helps you live 
% longer. Another is that younger people are less likely to smoke.  
% In any case, what fraction of people in each of these groups are 
% smokers? (the 'find' command may be helpful)
%  female, age 18-28, inclusive
%  male, age 18-28 
%  female, age 68-78
%  male, age 68-88 

 femalesAge = age(gender > 0);
 females18to28 = smoking(femalesAge <= 28);
 females68to78 = smoking(femalesAge >= 68 & femalesAge <= 78);
 
 malesAge = age(gender < 1);
 males18to28 = smoking(malesAge <= 28);
 males68to78 = smoking(malesAge >= 68 & malesAge <= 78);

 % Smokers 
 femaleSmoke18to28 = females18to28(females18to28 == 1);
 femaleSmoke68to78 = females68to78(females68to78 == 1);
 maleSmoke18to28 = males18to28(males18to28 == 1);
 maleSmoke68to78 = males68to78(males68to78 == 1);
 
 % Fractions
  femaleFraction18to28 = length(femaleSmoke18to28) / length(females18to28);
  femaleFraction68to78 = length(femaleSmoke68to78) / length(females68to78);
  maleFraction18to28 = length(maleSmoke18to28) / length(males18to28);
  maleFraction68to78 = length(maleSmoke68to78) / length(males68to78);

%% Step 7:  Statistical significance
% Unfortunately, we don't really have time in ES-2 to talk
% about what it means for something to be 'statistically significant'.
% My hope is that you take a class at some point that will answer
% that question... however, we can cheat a little and use Matlab plotting.
% If you use turn on 'notches' for the boxplot command, you will see
% notches showing the confidence bounds for the median value.  If notches
% for different groups don't overlap, you can have 95% confidence that the
% medians are different, i.e. the the medians differ in a statistically
% significant way.
%
% The more measurements we have, the more confident we can be about the
% median value (or anything else we compute from data). To see how that
% works, first make a boxplot showing age by smoking status.  Your boxplot
% command should look like:
%  boxplot( (your age variable), (your smoking variable), 'notch,'on');
% Hopefully, you should see that there is a statistically significant
% difference between the groups.

 figure(6)
 boxplot(age, smoking, 'notch', 'on', 'Labels', {'Does not smoke', 'Does smoke'});
 title("Age as a function of smoking (notches on)")
 ylabel("Age")

% now, what if we just had the first 200 subjects - can we still say there
% is a significant difference? Make a boxplot to check.

 figure(7)
 boxplot(age(1:200), smoking(1:200), 'notch', 'on', 'Labels', {'Does not smoke', 'Does smoke'});
 title("Age as a function of smoking (notches on) (first 200 subjects)")
 ylabel("Age")


%% Step 8: Composite metrics
% We have several variables that *should* correlate with good health - 
% having health insurance, not smoking, and exercising.
% We would like to create a new variable that will increase with healthier
% options, and has a unique mapping. Call this new vector 'healthyChoices'.

  healthyChoices = healthplan + (exercise*0.5) - (smoking*0.1);

% A suggestion: add 'health plan' and 'exercise' variables, but with some
% scaling on one of them (if you just add them, you won't be able to tell 
% whether '1' means they had a health plan or exercised); then,subtract 
% off a scaled version of 'smoker'

% now make a boxplot of general health as a function of 'healthyChoices'
% Does it make sense?  

 figure(8)
 boxplot(generalHealth, healthyChoices)
 title("General Health as a function of Healthy Choices");
 ylabel("General Health Index");

% You may find that it's not so interesting to 
% look at a boxplot of a categorical variable like 'general health', as 
% they can just take on a few values. To get around that, we'll do the
% following:

%% Step 9: Body mass index (BMI) vs. heath-related behaviors 
% Compute BMI:  BMI is a person's mass in kilograms (kg) divided by 
% his or her height in meters squared.
% 1 lb = 0.4535 kg; 1 foot  = 12 inches = 0.3048 meters
% CDCs guidelines recommend the range 18.5 < BMI <  25 

 weightKG = weight*0.4535;
 heightM = (height / 12) * 0.3048;

 BMI = weightKG ./ (heightM.^2);

%% now, make a boxplot of BMI as a function of 'healthyChoices' group

 figure(9)
 boxplot(BMI, healthyChoices)
 title("BMI as a function of Healthy Choices");
 ylabel("BMI")
 
% you should see that the group closest to CDC guidelines does exercise,
% but has no health insurance and smokes (???!!!)

% A possible explanation: young people are more likely to have BMI in the
% the CDC range, but are also less likely to have health insurance 
% (although getting more young adults insured was a goal of Obamacare).  
% Use the histogram2 command to look at healthyChoices as a
% function of age. Can you see evidence that younger people are 
% less likely to be insured? 



%% Your own question(s)
% Come up with at least one other question you can ask using this data,
% and work to answer it using the tools above



