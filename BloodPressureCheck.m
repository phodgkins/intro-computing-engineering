initials = input('Enter your intials: ', 's');

sysBP = input('\n Enter your systolic blood pressure: ');

diaBP = input('\n Enter your diastolic blood pressure: ');

fprintf ('\n Patient %s : blood pressure %d / %d \n \n', initials, sysBP, diaBP)

if (sysBP < 0) 
    disp('Try again: data entry error ')

elseif (diaBP < 0)
    disp('Try again: data entry error ')

elseif (sysBP < 120) && (diaBP < 80)
    disp('Approved for participation in study')
    
else 
    disp('Not approved for participation in study')
    
end

    