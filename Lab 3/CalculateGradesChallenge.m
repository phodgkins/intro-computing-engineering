% grade totals

hwGrades = [100 85 90 60 100 90 95 87 ];
bookParticip = [91 62 12 100 100 82 93 0 100 95 ];
bookChallenge = [89 72 82 100 95 100 82 93 88];
examGrades = [81  89];
finalProjGrade = 93;
labAvg = 95;  
clickers = [0 100 10 90 100 100 100 80 90];

% remove the lowest three clicker grades

droppedClickers = sort(clickers, 'ascend');
droppedClickers(1:3) = [];

% grade averages

avgHW = mean(hwGrades);
avgBookPart = mean(bookParticip);
avgBookChal = mean(bookChallenge);
avgExams = mean(examGrades);
avgClickers = mean(droppedClickers);

% calculate the total grade

totalGrade = (0.05*avgBookPart) + (0.05*avgBookChal) + ...
             (0.03*avgClickers) + (0.07*labAvg) + (0.35*avgHW) + ...
              (0.35*avgExams) + ...
             (0.1*finalProjGrade);

% print

fprintf('HW average is %0.2f \n', avgHW)
fprintf('zyBook Participation average is %0.2f \n', avgBookPart)
fprintf('zyBook Challenge average is %0.2f \n', avgBookChal)
fprintf('Class average is %0.1f \n', totalGrade)