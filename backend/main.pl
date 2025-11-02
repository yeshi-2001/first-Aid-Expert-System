% ===============================================================================
% main.pl - First Aid Expert System Interactive Interface
% ===============================================================================
% Provides command-line interface for the First Aid Expert System
% Loads medical knowledge base and guides users through diagnosis
%
% FEATURES:
% - Interactive menu system
% - Quick emergency diagnosis for critical situations
% - Category-based condition browsing
% - First aid tips display
% - Step-by-step treatment instructions
%
% USAGE:
% Start the system by calling: start.
% Follow on-screen prompts for navigation
% ===============================================================================

% Load the comprehensive medical knowledge base
:- consult('knowledge_base.pl').

% ================= INPUT HANDLING =================
% Cross-platform character input handling
% Reads single character choice and consumes newline
read_char_choice(Choice) :-
    get_char(Choice),        % Read user's choice character
    get_char(_).             % Consume the newline character

% ================= SYSTEM ENTRY POINT =================
% Main entry point for the First Aid Expert System
% Displays disclaimer and launches main menu
start :-
    write('================================================================'), nl,
    write('                FIRST AID EXPERT SYSTEM                    '), nl,
    write('            Based on American Red Cross Guidelines         '), nl,
    write('================================================================'), nl, nl,
    write('WARNING IMPORTANT DISCLAIMER:'), nl,
    write('   * This system provides general first aid guidance only'), nl,
    write('   * Always call emergency services (1990) for serious injuries'), nl,
    write('   * This does not replace professional medical care'), nl,
    write('   * In life-threatening situations, call 1990 immediately'), nl, nl,
    write('Press Enter to continue...'), get_char(_), nl,
    main_menu.

% ================= MAIN MENU SYSTEM =================
% Primary navigation interface with 5 main options
% Provides access to all system features
main_menu :-
    write('==============================================================='), nl,
    write('MAIN MENU'), nl,
    write('==============================================================='), nl,
    write('1. Quick Emergency (Fast Questions)'), nl,
    write('2. Browse by Category'), nl,
    write('3. First Aid Tips'), nl,
    write('4. How to Use This System'), nl,
    write('5. Exit'), nl, nl,
    write('Enter choice (1-5): '),
    read_char_choice(Choice),
    handle_main_choice(Choice).

% ================= MAIN MENU HANDLERS =================
% Process user selections from the main menu
% Each handler corresponds to a menu option (1-5)
handle_main_choice('1') :-
    quick_emergency.

handle_main_choice('2') :-
    category_menu.

handle_main_choice('3') :-
    tips_menu.

handle_main_choice('4') :-
    show_help.

handle_main_choice('5') :-
    write('Thank you for using the First Aid Expert System.'), nl,
    write('Remember: In real emergencies, always call 1990 first!'), nl.

handle_main_choice(_) :-
    write('Invalid choice. Try again.'), nl,
    main_menu.

% ================= QUICK EMERGENCY DIAGNOSIS =================
% Rapid assessment system for life-threatening emergencies
% Uses yes/no questions to quickly identify critical conditions
% Prioritizes most dangerous conditions first
quick_emergency :-
    write('QUICK EMERGENCY MODE'), nl, nl,
    write('Answer quickly with y/n:'), nl, nl,
    write('Is the person NOT breathing normally? (y/n): '),
    read_char_choice(Answer1),
    ( Answer1 = 'y' ->
        show_treatment(cardiac_arrest)
    ; write('Is there severe bleeding that won\'t stop? (y/n): '),
      read_char_choice(Answer2),
      ( Answer2 = 'y' ->
          show_treatment(severe_bleeding)
      ; write('Are they experiencing severe chest pain? (y/n): '),
        read_char_choice(Answer3),
        ( Answer3 = 'y' ->
            show_treatment(heart_attack)
        ; write('Are they unconscious or unresponsive? (y/n): '),
          read_char_choice(Answer4),
          ( Answer4 = 'y' ->
              show_treatment(head_injury)
          ; write('Proceeding to detailed category selection...'), nl,
            category_menu
          )
        )
      )
    ).

% ================= CATEGORY SELECTION SYSTEM =================
% Organized browsing of medical conditions by category
% Displays 8 major categories with condition examples
category_menu :-
    write('==============================================================='), nl,
    write('SELECT EMERGENCY CATEGORY'), nl,
    write('==============================================================='), nl,
    write('1. Heart & Breathing Problems'), nl,
    write('   (Chest pain, not breathing, choking, heart attack)'), nl, nl,
    write('2. Brain & Nervous System'), nl,
    write('   (Stroke, seizure, unconscious, confusion)'), nl, nl,
    write('3. Environmental Emergencies'), nl,
    write('   (Heat stroke, hypothermia, frostbite)'), nl, nl,
    write('4. Cuts & Burns'), nl,
    write('   (Heavy bleeding, deep cuts, burns, broken bones)'), nl, nl,
    write('5. Medical Emergencies'), nl,
    write('   (Poisoning, diabetes, shock, allergic reactions)'), nl, nl,
    write('6. Animal Bites & Stings'), nl,
    write('   (Snake bite, dog bite, bee sting)'), nl, nl,
    write('7. Head & Eye Injuries'), nl,
    write('   (Head trauma, eye injuries)'), nl, nl,
    write('8. Other Emergencies'), nl,
    write('   (Chest wounds, drowning, electrocution)'), nl, nl,
    write('9. Back to Main Menu'), nl, nl,
    write('Enter choice (1-9): '),
    read_char_choice(Choice),
    handle_category_choice(Choice).

% ================= CATEGORY HANDLERS =================
% Process category selections and route to specific diagnosis functions
% Each handler corresponds to a medical category (1-8)
handle_category_choice('1') :-
    diagnose_cardiac.

handle_category_choice('2') :-
    diagnose_neurological.

handle_category_choice('3') :-
    diagnose_environmental.

handle_category_choice('4') :-
    diagnose_bleeding.

handle_category_choice('5') :-
    diagnose_medical.

handle_category_choice('6') :-
    diagnose_bites.

handle_category_choice('7') :-
    diagnose_head_eye.

handle_category_choice('8') :-
    diagnose_additional.

handle_category_choice('9') :-
    main_menu.

handle_category_choice(_) :-
    write('Invalid choice. Try again.'), nl,
    category_menu.

% ================= CATEGORY-SPECIFIC DIAGNOSIS FUNCTIONS =================
% Detailed diagnosis within each medical category
% Uses targeted questions to identify specific conditions
% Cardiac and breathing emergencies diagnosis
% Assesses consciousness, breathing, and specific symptoms
diagnose_cardiac :-
    write('Is the person conscious and responsive? (y/n): '),
    read_char_choice(Conscious),
    ( Conscious = 'n' ->
        write('Are they breathing normally? (y/n): '),
        read_char_choice(Breathing),
        ( Breathing = 'n' ->
            show_treatment(cardiac_arrest)
        ; show_treatment(fainting)
        )
    ; write('Which symptom best describes the situation?'), nl,
      write('a) Severe chest pain or pressure'), nl,
      write('b) Cannot breathe, speak, or cough'), nl,
      write('c) Wheezing and difficulty breathing'), nl,
      write('d) Swelling of face/throat'), nl,
      write('Enter letter (a-d): '),
      read_char_choice(Choice),
      ( Choice = 'a' -> show_treatment(heart_attack)
      ; Choice = 'b' -> show_treatment(choking_adult)
      ; Choice = 'c' -> show_treatment(asthma_attack)
      ; Choice = 'd' -> show_treatment(anaphylaxis)
      ; show_treatment(heart_attack) % default
      )
    ).

% Neurological conditions diagnosis
% Focuses on consciousness level and neurological symptoms
diagnose_neurological :-
    write('Is the person conscious? (y/n): '),
    read_char_choice(Conscious),
    ( Conscious = 'n' ->
        write('Are they having jerking movements? (y/n): '),
        read_char_choice(Jerking),
        ( Jerking = 'y' ->
            show_treatment(epileptic_seizure)
        ; show_treatment(fainting)
        )
    ; write('What symptoms are present?'), nl,
      write('a) Sudden weakness of face/arm/leg'), nl,
      write('b) Confusion and trouble speaking'), nl,
      write('c) Dizziness and feeling faint'), nl,
      write('Enter letter (a-c): '),
      read_char_choice(Choice),
      ( Choice = 'a' -> show_treatment(stroke)
      ; Choice = 'b' -> show_treatment(stroke)
      ; Choice = 'c' -> show_treatment(fainting)
      ; show_treatment(stroke) % default
      )
    ).

% Environmental emergency diagnosis
% Considers environmental conditions and temperature-related symptoms
diagnose_environmental :-
    write('What is the environmental condition?'), nl,
    write('a) Very hot weather - person feels hot and confused'), nl,
    write('b) Hot weather - heavy sweating and weakness'), nl,
    write('c) Very cold weather - person is shivering'), nl,
    write('d) Freezing conditions - skin looks white/waxy'), nl,
    write('Enter letter (a-d): '),
    read_char_choice(Choice),
    ( Choice = 'a' -> show_treatment(heatstroke)
    ; Choice = 'b' -> show_treatment(heat_exhaustion)
    ; Choice = 'c' -> show_treatment(hypothermia)
    ; Choice = 'd' -> show_treatment(frostbite)
    ; show_treatment(heat_exhaustion) % default
    ).

% Bleeding and wound diagnosis
% Categorizes injuries by type and severity
diagnose_bleeding :-
    write('What type of injury?'), nl,
    write('a) Heavy bleeding that won\'t stop'), nl,
    write('b) Large burn or burn on face/hands/feet'), nl,
    write('c) Small burn (smaller than palm)'), nl,
    write('d) Broken bone or fracture'), nl,
    write('e) Sprained joint'), nl,
    write('Enter letter (a-e): '),
    read_char_choice(Choice),
    ( Choice = 'a' -> show_treatment(severe_bleeding)
    ; Choice = 'b' -> show_treatment(burns_major)
    ; Choice = 'c' -> show_treatment(burns_minor)
    ; Choice = 'd' -> show_treatment(fracture)
    ; Choice = 'e' -> show_treatment(sprain)
    ; show_treatment(severe_bleeding) % default
    ).

% Medical emergency diagnosis
% Identifies internal medical conditions and poisoning
diagnose_medical :-
    write('What are the main symptoms?'), nl,
    write('a) Nausea, vomiting after ingesting something'), nl,
    write('b) Confusion, fruity breath, excessive thirst'), nl,
    write('c) Rapid pulse, pale skin, weakness'), nl,
    write('d) Rash, itching, swelling'), nl,
    write('Enter letter (a-d): '),
    read_char_choice(Choice),
    ( Choice = 'a' -> show_treatment(poisoning)
    ; Choice = 'b' -> show_treatment(diabetic_emergency)
    ; Choice = 'c' -> show_treatment(shock)
    ; Choice = 'd' -> show_treatment(allergic_reaction)
    ; show_treatment(poisoning) % default
    ).

% Bite and sting diagnosis
% Differentiates between animal bites and insect stings
diagnose_bites :-
    write('What type of bite or sting?'), nl,
    write('a) Snake bite'), nl,
    write('b) Dog or animal bite'), nl,
    write('c) Insect sting (bee, wasp, etc.)'), nl,
    write('Enter letter (a-c): '),
    read_char_choice(Choice),
    ( Choice = 'a' -> show_treatment(snake_bite)
    ; Choice = 'b' -> show_treatment(dog_bite)
    ; Choice = 'c' -> show_treatment(insect_sting)
    ; show_treatment(snake_bite) % default
    ).

diagnose_head_eye :-
    write('What type of injury?'), nl,
    write('a) Head injury with confusion/unconsciousness'), nl,
    write('b) Eye injury or chemical in eye'), nl,
    write('Enter letter (a-b): '),
    read_char_choice(Choice),
    ( Choice = 'a' -> show_treatment(head_injury)
    ; Choice = 'b' -> show_treatment(eye_injury)
    ; show_treatment(head_injury) % default
    ).

diagnose_additional :-
    write('What type of emergency?'), nl,
    write('a) Object stuck in chest'), nl,
    write('b) Severe stomach injury'), nl,
    write('c) Drowning incident'), nl,
    write('d) Electric shock'), nl,
    write('e) Nosebleed'), nl,
    write('Enter letter (a-e): '),
    read_char_choice(Choice),
    ( Choice = 'a' -> show_treatment(penetrating_chest_wound)
    ; Choice = 'b' -> show_treatment(abdominal_injury)
    ; Choice = 'c' -> show_treatment(drowning)
    ; Choice = 'd' -> show_treatment(electrocution)
    ; Choice = 'e' -> show_treatment(nosebleed)
    ; show_treatment(penetrating_chest_wound) % default
    ).

% Treatment display function
show_treatment(InjuryName) :-
    first_aid(InjuryName, Signs, Steps),
    nl,
    write('================================================================'), nl,
    write('FIRST AID FOR: '), write(InjuryName), nl,
    write('================================================================'), nl, nl,
    
    % Show emergency warning if critical
    ( requires_immediate_1990(InjuryName) ->
        write('CRITICAL: Call emergency services (1990) immediately!'), nl, nl
    ; true ),
    
    write('Recognition Signs:'), nl,
    show_signs(Signs),
    nl,
    write('Treatment Steps:'), nl,
    show_steps(Steps, 1),
    nl,
    write('Press Enter to continue...'), get_char(_),
    main_menu.

% Display helper functions
show_signs([]).
show_signs([Sign|Rest]) :-
    write('  * '), write(Sign), nl,
    show_signs(Rest).

show_steps([], _).
show_steps([Step|Rest], N) :-
    write('STEP '), write(N), write(': '), write(Step), nl,
    N1 is N + 1,
    show_steps(Rest, N1).

% First Aid Tips - All Essential Tips in One Place
tips_menu :-
    write('==============================================================='), nl,
    write('ESSENTIAL FIRST AID TIPS'), nl,
    write('==============================================================='), nl,
    write('SCENE SAFETY:'), nl,
    write('* Always check scene safety before approaching'), nl,
    write('* Call 1990 for serious emergencies immediately'), nl,
    write('* Stay calm - your calmness helps the injured person'), nl,
    write('* Use protective gloves when available'), nl, nl,
    write('CHECKING THE PERSON:'), nl,
    write('* Tap shoulders and shout "Are you okay?"'), nl,
    write('* Look for medical alert jewelry'), nl,
    write('* Check breathing by looking, listening, feeling'), nl,
    write('* Look for all injuries, not just obvious ones'), nl, nl,
    write('BLEEDING CONTROL:'), nl,
    write('* Apply firm pressure with clean cloth'), nl,
    write('* Do not peek - keep pressure until bleeding stops'), nl,
    write('* Add more dressings if blood soaks through'), nl,
    write('* Elevate injured area above heart level'), nl, nl,
    write('BURNS:'), nl,
    write('* Cool with running water for 10-20 minutes'), nl,
    write('* Remove jewelry quickly before swelling'), nl,
    write('* Cover with clean, dry cloth'), nl,
    write('* Do not break blisters'), nl, nl,
    write('BROKEN BONES:'), nl,
    write('* Support the injured area as found'), nl,
    write('* Apply ice pack to reduce swelling'), nl,
    write('* Do not try to straighten or move'), nl,
    write('* Get medical help immediately'), nl, nl,
    write('HEART ATTACK:'), nl,
    write('* Call 1990 immediately'), nl,
    write('* Help person sit comfortably'), nl,
    write('* Loosen tight clothing'), nl,
    write('* Give aspirin if not allergic'), nl, nl,
    write('CHOKING:'), nl,
    write('* Ask "Are you choking?" - if cannot speak, help'), nl,
    write('* Give abdominal thrusts until object comes out'), nl,
    write('* Call 1990 if object not removed quickly'), nl, nl,
    write('CPR BASICS:'), nl,
    write('* Push hard and fast on center of chest'), nl,
    write('* At least 2 inches deep, 100-120 per minute'), nl,
    write('* Let chest come back up completely'), nl,
    write('* Continue until help arrives'), nl, nl,
    write('Press Enter to return to main menu...'), get_char(_),
    main_menu.

% Help system
show_help :-
    nl, nl, nl, nl, nl, nl, nl, nl, nl, nl, nl, nl, nl, nl, nl, nl, nl, nl, nl, nl,
    write('================================================================'), nl,
    write('                   HOW TO USE THIS SYSTEM                   '), nl,
    write('================================================================'), nl, nl,
    write('FOR IMMEDIATE EMERGENCIES:'), nl,
    write('   * Choose "Quick Emergency" for fastest diagnosis'), nl,
    write('   * Answer y/n questions quickly'), nl,
    write('   * Follow instructions immediately'), nl, nl,
    write('FOR DETAILED DIAGNOSIS:'), nl,
    write('   * Choose "Browse by Category"'), nl,
    write('   * Select the category that best fits'), nl,
    write('   * Answer questions about symptoms'), nl, nl,
    write('FOR FIRST AID TIPS:'), nl,
    write('   * Choose "First Aid Tips"'), nl,
    write('   * Browse 15 categories of tips'), nl,
    write('   * Learn proper techniques'), nl, nl,
    write('INPUT INSTRUCTIONS:'), nl,
    write('   * Use single characters: 1, 2, 3, 4 for menu choices'), nl,
    write('   * Use y for yes, n for no'), nl,
    write('   * Use letters a, b, c, d for multiple choice'), nl, nl,
    write('REMEMBER:'), nl,
    write('   * Always call 1990 for serious emergencies'), nl,
    write('   * This system guides first aid, not medical diagnosis'), nl,
    write('   * Stay calm and follow instructions step by step'), nl, nl,
    write('Press Enter to continue...'), get_char(_),
    main_menu.

% System check function
system_check :-
    write('Checking system components...'), nl,
    findall(Injury, first_aid(Injury, _, _), Injuries),
    length(Injuries, Count),
    write('Knowledge base: '), write(Count), write(' conditions loaded'), nl,
    findall(Cat, category(_, Cat, _), Categories),
    length(Categories, CatCount),
    write('Categories: '), write(CatCount), write(' categories defined'), nl,
    write('System check complete.'), nl.