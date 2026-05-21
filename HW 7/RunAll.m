clear
close all
%% ---------------- STUDENT SECTION -------------------
% Edit these two variables, then simply run this script. The PDF will be
% located in the 'html' folder in this directory

name = 'Pippa Hodgkins'; 
assignment = 'ES2 HW7';

outputformat = 'pdf'; 
% no need to change outputformat, but if you want prettier output, you can
% a) set outputformat to 'html'
% b) run the script
% c) look in the html directory, and open the html page in your browser
% d) print that to a PDF file


%% -------------- INSTRUCTOR SECTION -------------------
% If no "name" field is used, defaults to "Problem #"
% If "name" field is 'file', then the section header is the first filename
% for the problem

problems{1}.files = {'EquationPair1.m'};
problems{1}.name = 'Problem 1';

problems{2}.files = {'EquationPair2.m'};
problems{2}.name = 'Problem 2';

problems{3}.files = {'ThreeByFour.m'};
problems{3}.name = 'Problem 3';

problems{4}.files = {'NutritionProblem.m'};
problems{4}.name = 'Problem 4';

problems{5}.files = {'ComponentsProduced.m','ComponentExamples.m'};
problems{5}.name = 'Problem 5';

problems{6}.files = {'PolygonWarper.m','WarpingScript.m'};
problems{6}.name = 'Problem 6';

outfile= 'HW7_published.m'

%% -------------------- DO NOT EDIT ----------------------- 
%outfile = 'CustomRunAll.m';
fid = fopen(outfile,'w');

fprintf(fid, '%% %s\n', name); % print the student name
fprintf(fid, '%% %s\n', assignment); % print the assignment
fprintf(fid, '%% %s\n\n\n', date); % print the data

for p = 1:length(problems)
    if isfield(problems{p},'name')
        sec_name = problems{p}.name;
        if strcmpi(sec_name,'file')
            sec_name = problems{p}.name;
        end
    else
        sec_name = sprintf('Problem %.0f',p);
    end
    fprintf(fid,'%%%% %s\n', sec_name); % create a section
    files = problems{p}.files;
    for i = 1:length(files)
        fn = files{i};
        fprintf(fid,'type("%s")\n', fn); % type the file
        try
            maxInputs = nargin(fn); % check if file is a function
            if maxInputs == 0
               fprintf(fid,'%s\n',fn(1:end-2)); % execute script
            end
        catch exception
            fprintf(fid,'%s\n',fn(1:end-2)); % execute script
        end
    end 
end
fclose(fid); % close the file
fclose('all'); % just to make sure
publish(outfile,outputformat); % publish to specified format


delete(outfile) % delete the file
clear % clear all variables
close all % exit all graphs