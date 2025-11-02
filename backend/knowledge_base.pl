% ===============================================================================
% knowledge_base.pl - First Aid Medical Knowledge Base
% ===============================================================================
% Based on American Red Cross Guidelines
% Contains comprehensive first aid information for 25+ medical conditions
% 
% STRUCTURE:
% - Medical conditions with recognition signs and treatment steps
% - Emergency classification system
% - First aid tips organized by category
% - Category mappings for systematic diagnosis
%
% USAGE:
% - Query specific conditions: first_aid(heart_attack, Signs, Steps)
% - Check emergency status: requires_immediate_1990(Condition)
% - Get tips by topic: get_tips(Topic, TipsList)
% - Browse by category: category(Number, Name, ConditionsList)
% ===============================================================================

% ================= MEDICAL CONDITIONS DATABASE =================
% Predicate: first_aid(ConditionName, RecognitionSigns, TreatmentSteps)
% - ConditionName: Atom identifying the medical condition
% - RecognitionSigns: List of observable symptoms and signs
% - TreatmentSteps: Ordered list of first aid actions to take

% --------------- CARDIAC & BREATHING CONDITIONS ---------------
% Critical conditions affecting heart, lungs, and circulation
% Most require immediate emergency services (1990) activation
first_aid(heart_attack, 
    ['Severe chest pain or pressure', 'Pain spreading to arm, jaw, or neck', 'Shortness of breath', 'Sweating', 'Nausea', 'Pale or gray skin'],
    ['Call emergency services (1990) immediately', 'Help casualty rest in half-sitting position supported by pillows', 'Keep them calm and still', 'Give 300mg aspirin to chew if not allergic', 'Monitor breathing continuously', 'Be ready to start CPR if unresponsive']).

first_aid(cardiac_arrest,
    ['Unconscious and unresponsive', 'Not breathing normally', 'No pulse'],
    ['Call 1990 immediately', 'Begin CPR immediately - 30 chest compressions followed by 2 rescue breaths', 'Push hard and fast at least 2 inches deep', 'Allow complete chest recoil between compressions', 'Continue until emergency services arrive', 'Use AED if available']).

first_aid(choking_adult,
    ['Cannot speak, cough, or breathe', 'Clutching throat', 'Face turning blue', 'Panic in eyes'],
    ['Ask if they are choking', 'Give 5 back blows between shoulder blades with heel of hand', 'Give 5 abdominal thrusts (Heimlich maneuver)', 'Alternate back blows and abdominal thrusts', 'Continue until object dislodged or person becomes unconscious', 'Call 1990 if unsuccessful']).

first_aid(asthma_attack,
    ['Wheezing', 'Difficulty breathing', 'Tight chest', 'Coughing', 'Anxiety'],
    ['Help them sit upright and lean slightly forward', 'Help them use their inhaler if available', 'Encourage slow, deep breathing', 'Stay calm and reassure them', 'Call 1990 if breathing does not improve', 'Be prepared to give rescue breathing']).

first_aid(anaphylaxis,
    ['Swelling of face, lips, tongue, or throat', 'Difficulty breathing', 'Rapid pulse', 'Dizziness', 'Widespread rash'],
    ['Call 1990 immediately', 'Help them use epinephrine auto-injector if available', 'Have them lie down with legs elevated', 'Loosen tight clothing', 'Cover with blanket', 'Monitor breathing and be ready for CPR']).

% --------------- NEUROLOGICAL CONDITIONS ---------------
% Conditions affecting brain, nervous system, and consciousness
% Often require immediate medical attention
first_aid(stroke,
    ['Sudden weakness or numbness of face, arm, or leg', 'Sudden confusion or trouble speaking', 'Sudden trouble seeing', 'Sudden severe headache', 'Loss of balance'],
    ['Call 1990 immediately', 'Note time symptoms started', 'Keep them comfortable and calm', 'Do not give food or drink', 'Monitor breathing', 'Be ready to give rescue breathing or CPR']).

first_aid(epileptic_seizure,
    ['Sudden loss of consciousness', 'Rigid body followed by jerking movements', 'Foaming at mouth', 'Loss of bladder control'],
    ['Protect from injury - clear area around them', 'Place something soft under their head', 'Turn them on their side after seizure stops', 'Do not put anything in their mouth', 'Time the seizure', 'Call 1990 if seizure lasts over 5 minutes']).

first_aid(fainting,
    ['Dizziness', 'Nausea', 'Pale skin', 'Sweating', 'Brief loss of consciousness'],
    ['Have them lie down with legs elevated', 'Loosen tight clothing', 'Check for breathing and pulse', 'If conscious, give small sips of water', 'Keep them lying down for several minutes', 'Seek medical attention if they do not recover quickly']).

% --------------- ENVIRONMENTAL EMERGENCIES ---------------
% Conditions caused by extreme temperatures or environmental factors
% Prevention and rapid treatment are key
first_aid(heatstroke,
    ['High body temperature', 'Hot, dry skin or profuse sweating', 'Rapid pulse', 'Confusion', 'Loss of consciousness'],
    ['Call 1990 immediately', 'Move to cool area', 'Remove excess clothing', 'Cool with wet cloths or ice packs on neck, armpits, groin', 'Fan the person', 'Monitor breathing']).

first_aid(heat_exhaustion,
    ['Heavy sweating', 'Weakness', 'Nausea', 'Headache', 'Muscle cramps'],
    ['Move to cool area', 'Remove excess clothing', 'Apply cool, wet cloths', 'Give cool water to drink if conscious', 'Have them rest', 'Call 1990 if condition worsens']).

first_aid(hypothermia,
    ['Shivering', 'Confusion', 'Drowsiness', 'Slurred speech', 'Weak pulse'],
    ['Call 1990', 'Move to warm area', 'Remove wet clothing', 'Wrap in blankets', 'Give warm, non-alcoholic drinks if conscious', 'Handle gently']).

first_aid(frostbite,
    ['Skin appears red, then pale or white', 'Skin feels cold and numb', 'Hard or waxy appearance'],
    ['Get medical attention', 'Move to warm area', 'Immerse in warm (not hot) water', 'Loosely bandage area', 'Give pain medication if needed', 'Do not rub or massage area']).

% --------------- BLEEDING & WOUNDS ---------------
% Traumatic injuries involving bleeding, burns, and fractures
% Focus on bleeding control and preventing shock
first_aid(severe_bleeding,
    ['Blood spurting or flowing freely', 'Blood soaking through bandages', 'Large or deep wound'],
    ['Call 1990 immediately', 'Apply direct pressure with clean cloth', 'Maintain pressure and add more cloths if needed', 'Elevate injured area above heart if possible', 'Apply pressure to pressure point if bleeding continues', 'Treat for shock']).

first_aid(burns_major,
    ['Burns larger than palm of hand', 'Burns on face, hands, feet, genitals', 'Deep burns with white or charred skin'],
    ['Call 1990 immediately', 'Cool burn with cool running water for 10-15 minutes', 'Remove jewelry before swelling', 'Cover with sterile gauze', 'Do not break blisters', 'Treat for shock']).

first_aid(burns_minor,
    ['Burns smaller than palm of hand', 'Red skin', 'Pain', 'Small blisters'],
    ['Cool burn with cool running water for 10-15 minutes', 'Apply aloe vera or burn gel', 'Cover with loose bandage', 'Take pain medication if needed', 'Keep burn clean and dry', 'Seek medical attention if infection develops']).

first_aid(fracture,
    ['Deformity', 'Severe pain', 'Swelling', 'Inability to move', 'Bone protruding through skin'],
    ['Call 1990 for open fractures or suspected spine injury', 'Do not move the injured area', 'Immobilize above and below injury', 'Apply ice wrapped in cloth', 'Check circulation below injury', 'Treat for shock']).

first_aid(sprain,
    ['Pain', 'Swelling', 'Bruising', 'Difficulty moving joint'],
    ['Rest the injured area', 'Apply ice for 15-20 minutes', 'Compress with elastic bandage', 'Elevate above heart level', 'Seek medical attention if severe']).

% --------------- MEDICAL EMERGENCIES ---------------
% Internal medical conditions and poisoning emergencies
% Often require specific antidotes or treatments
first_aid(poisoning,
    ['Nausea and vomiting', 'Abdominal pain', 'Difficulty breathing', 'Changes in consciousness'],
    ['Call Poison Control Center immediately', 'If conscious, give small sips of water', 'Do not induce vomiting unless instructed', 'Save container of poison', 'Monitor breathing', 'Be ready to give CPR']).

first_aid(diabetic_emergency,
    ['Confusion', 'Rapid breathing', 'Fruity breath odor', 'Excessive thirst', 'Frequent urination'],
    ['If conscious and able to swallow, give sugar', 'Call 1990 if unconscious or condition worsens', 'Monitor breathing', 'Keep them comfortable', 'Do not give insulin']).

first_aid(shock,
    ['Rapid, weak pulse', 'Rapid breathing', 'Pale, cool, moist skin', 'Restlessness', 'Thirst'],
    ['Call 1990', 'Have them lie down with legs elevated', 'Maintain normal body temperature', 'Do not give food or drink', 'Reassure and keep calm', 'Monitor breathing']).

% --------------- BITES & STINGS ---------------
% Animal bites and insect stings with potential for infection or allergic reaction
% Watch for signs of envenomation or anaphylaxis
first_aid(snake_bite,
    ['Puncture wounds', 'Pain and swelling', 'Nausea', 'Difficulty breathing', 'Blurred vision'],
    ['Call 1990 immediately', 'Keep person calm and still', 'Remove jewelry before swelling', 'Keep bitten area below heart level', 'Do not cut wound or suck venom', 'Mark swelling progression']).

first_aid(dog_bite,
    ['Puncture wounds or tears', 'Bleeding', 'Pain', 'Possible infection signs'],
    ['Control bleeding with direct pressure', 'Clean wound with soap and water', 'Apply antibiotic ointment', 'Cover with sterile bandage', 'Seek medical attention', 'Report to authorities if required']).

first_aid(insect_sting,
    ['Pain', 'Swelling', 'Redness', 'Possible allergic reaction'],
    ['Remove stinger by scraping with credit card', 'Apply ice to reduce swelling', 'Give antihistamine if available', 'Watch for signs of allergic reaction', 'Seek medical attention if severe reaction']).

% --------------- HEAD & EYE INJURIES ---------------
% Traumatic injuries to head, brain, and eyes
% High risk conditions requiring careful monitoring
first_aid(head_injury,
    ['Loss of consciousness', 'Confusion', 'Severe headache', 'Vomiting', 'Unequal pupils'],
    ['Call 1990 immediately', 'Keep head and neck still', 'Control bleeding with gentle pressure', 'Monitor breathing', 'Do not give food or drink', 'Watch for changes in consciousness']).

first_aid(eye_injury,
    ['Pain in eye', 'Vision problems', 'Object in eye', 'Chemical in eye'],
    ['Do not rub eye', 'Flush with clean water for 15 minutes if chemical', 'Do not remove embedded objects', 'Cover both eyes with gauze', 'Seek immediate medical attention']).

% --------------- ADDITIONAL SEVERE CONDITIONS ---------------
% Complex trauma and life-threatening emergencies
% All require immediate professional medical intervention
first_aid(penetrating_chest_wound,
    ['Object protruding from chest', 'Difficulty breathing', 'Sucking sound from wound'],
    ['Call 1990 immediately', 'Do not remove object', 'Stabilize object with bulky dressings', 'Seal wound on three sides only', 'Monitor breathing', 'Treat for shock']).

first_aid(abdominal_injury,
    ['Severe abdominal pain', 'Rigid abdomen', 'Nausea and vomiting', 'Signs of shock'],
    ['Call 1990', 'Have person lie down with knees bent', 'Do not give food or drink', 'Do not push protruding organs back in', 'Cover organs with moist, sterile dressing', 'Treat for shock']).

first_aid(drowning,
    ['Unconscious', 'Not breathing', 'Blue lips and fingernails', 'Water in lungs'],
    ['Remove from water safely', 'Call 1990 immediately', 'Check for breathing and pulse', 'Begin CPR if needed', 'Be prepared for vomiting', 'Keep warm']).

first_aid(electrocution,
    ['Burns at entry and exit points', 'Unconsciousness', 'Irregular heartbeat', 'Muscle contractions'],
    ['Ensure power source is off', 'Call 1990 immediately', 'Do not touch person if still in contact with electricity', 'Check breathing and pulse', 'Begin CPR if needed', 'Treat burns']).

first_aid(allergic_reaction,
    ['Hives or rash', 'Itching', 'Swelling', 'Difficulty breathing'],
    ['Remove or avoid allergen', 'Give antihistamine if available', 'Apply cool compresses to rash', 'Watch for signs of anaphylaxis', 'Seek medical attention if severe']).

first_aid(nosebleed,
    ['Bleeding from nose', 'Blood in mouth or throat'],
    ['Have person sit and lean forward', 'Pinch soft part of nose for 10 minutes', 'Apply ice to bridge of nose', 'Do not tilt head back', 'Seek medical attention if bleeding continues']).

% ================= EMERGENCY CLASSIFICATION SYSTEM =================
% Predicate: requires_immediate_1990(Condition)
% Identifies conditions that require immediate emergency services activation
% These are life-threatening conditions that need professional intervention
requires_immediate_1990(heart_attack).
requires_immediate_1990(cardiac_arrest).
requires_immediate_1990(stroke).
requires_immediate_1990(severe_bleeding).
requires_immediate_1990(anaphylaxis).
requires_immediate_1990(heatstroke).
requires_immediate_1990(snake_bite).
requires_immediate_1990(head_injury).
requires_immediate_1990(penetrating_chest_wound).
requires_immediate_1990(drowning).
requires_immediate_1990(electrocution).
requires_immediate_1990(burns_major).
requires_immediate_1990(fracture).

% ================= FIRST AID TIPS DATABASE =================
% Predicate: tips(ID, TopicName, TipsList)
% - ID: Unique numeric identifier for the tip category
% - TopicName: Atom describing the tip category
% - TipsList: List of practical first aid tips and guidelines
%
% Categories cover general safety, assessment, and specific treatment techniques
tips(1, general_tips, [
    'Always ensure scene safety before approaching',
    'Call for professional help in serious emergencies',
    'Provide care only within your training level',
    'Remain calm - your calmness helps injured person',
    'Use protective equipment like gloves when available',
    'Document care provided and persons response'
]).

tips(2, assessment_tips, [
    'Check responsiveness by tapping and shouting',
    'Look for medical alert jewelry or cards',
    'Check breathing by looking listening feeling',
    'Identify all injuries - dont focus only on obvious',
    'Monitor vital signs until help arrives',
    'Check for hidden injuries under clothing'
]).

tips(3, bleeding_control_tips, [
    'Use clean cloth or sterile dressing for pressure',
    'Apply firm continuous pressure until bleeding stops',
    'Do not peek to check bleeding frequently',
    'Add more dressings if blood soaks through',
    'Elevate injured area above heart level',
    'Use pressure points only if direct pressure fails'
]).

tips(4, tourniquet_tips, [
    'Use only for life-threatening limb bleeding',
    'Apply 2-3 inches above wound not over joint',
    'Tighten until bleeding stops completely',
    'Write application time on forehead or tourniquet',
    'Do not remove once applied',
    'Commercial tourniquets work better than improvised'
]).

tips(5, wound_care_tips, [
    'Clean wounds with soap and running water',
    'Clean from center outward in circular motion',
    'Remove visible debris with sterilized tweezers',
    'Avoid hydrogen peroxide - can damage tissue',
    'Use non-stick dressings for abrasions',
    'Change dressings daily or when soiled'
]).

tips(6, burn_care_tips, [
    'Cool thermal burns with cool running water',
    'Remove jewelry and tight clothing quickly',
    'Cover with sterile non-stick dressing',
    'Do not break blisters - protect underlying skin',
    'Chemical burns - flush with water 20 minutes',
    'Seek medical help for face hands feet genital burns'
]).

tips(7, fracture_tips, [
    'Support injured area in position found',
    'Use splints only if trained to do so',
    'Check circulation before and after splinting',
    'Use padded splints for comfort',
    'Apply cold pack to reduce swelling',
    'Seek medical attention for proper care'
]).

tips(8, sprain_tips, [
    'Use RICE method: Rest Ice Compression Elevation',
    'Rest - avoid using injured area',
    'Ice - apply for 20 minutes every 2-3 hours',
    'Compression - use elastic bandage snug not tight',
    'Elevation - raise above heart level when resting',
    'Seek help if severe pain or inability to bear weight'
]).

tips(9, heart_attack_tips, [
    'Recognize symptoms: chest pain shortness breath nausea',
    'Call 1990 emergency immediately',
    'Help person into comfortable position usually sitting',
    'Loosen tight clothing around neck and waist',
    'Give aspirin if not allergic and directed',
    'Monitor breathing and consciousness'
]).

tips(10, stroke_tips, [
    'Use FAST: Face drooping Arm weakness Speech difficulty Time',
    'Call 1990 emergency immediately',
    'Note time symptoms started - critical for treatment',
    'Keep person calm and comfortable',
    'Do not give food or drink',
    'Be prepared for vomiting - recovery position'
]).

tips(11, seizure_tips, [
    'Protect head from injury with soft padding',
    'Move furniture and sharp objects away',
    'Time the seizure duration',
    'Do not restrain or put anything in mouth',
    'Place in recovery position after seizure ends',
    'Call 1990 if seizure lasts more than 5 minutes'
]).

tips(12, choking_tips, [
    'Ask "Are you choking?" - if cannot speak intervene',
    'Adult: abdominal thrusts until object expelled',
    'Infant: back blows and chest thrusts',
    'Pregnant: use chest thrusts instead of abdominal',
    'Call 1990 if object not dislodged quickly',
    'Be prepared to perform CPR if person becomes unconscious'
]).

tips(13, cpr_tips, [
    'Compress chest at least 2 inches deep for adults',
    'Rate of 100-120 compressions per minute',
    'Allow complete chest recoil between compressions',
    'Minimize interruptions in chest compressions',
    'Use AED as soon as available',
    'Continue until help arrives or person responds'
]).

tips(14, poisoning_tips, [
    'Call poison control immediately: 1-800-222-1222',
    'Have poison container available when calling',
    'Do not induce vomiting unless directed',
    'Follow professional instructions exactly',
    'Be prepared to describe amount and time of exposure',
    'Seek medical help if directed'
]).

tips(15, allergy_tips, [
    'Use epinephrine auto-injector for severe reactions',
    'Inject into outer thigh through clothing if necessary',
    'Massage injection site for 10 seconds',
    'Second dose may be needed in 5-15 minutes',
    'Call 1990 emergency services immediately',
    'Seek medical care even after epinephrine use'
]).

% ================= TIPS QUERY PREDICATES =================
% Helper predicates for accessing and displaying tips

% Get tips by topic name only
get_tips(Topic, TipsList) :- 
    tips(_, Topic, TipsList).

% Get tips with ID, topic name, and content
get_tips(ID, Topic, TipsList) :- 
    tips(ID, Topic, TipsList).

% List all available tip topics with their IDs
list_all_tips :- 
    forall(tips(ID, Topic, _), 
           (write(ID), write(' - '), writeln(Topic))).

% Display all tips for a specific topic
show_tips(Topic) :- 
    tips(_, Topic, TipsList), 
    forall(member(Tip, TipsList), writeln(Tip)).

% ================= CATEGORY MAPPING SYSTEM =================
% Predicate: category(CategoryID, CategoryName, ConditionsList)
% Organizes medical conditions into logical groups for systematic diagnosis
% - CategoryID: Numeric identifier (1-8)
% - CategoryName: Descriptive name for the category
% - ConditionsList: List of conditions belonging to this category
%
% Used by the diagnostic system to guide users through condition selection
category(1, cardiac, [heart_attack, cardiac_arrest, choking_adult, asthma_attack, anaphylaxis]).
category(2, neurological, [stroke, epileptic_seizure, fainting]).
category(3, environmental, [heat_exhaustion, heatstroke, hypothermia, frostbite]).
category(4, bleeding_wounds, [severe_bleeding, burns_major, burns_minor, fracture, sprain]).
category(5, medical, [poisoning, diabetic_emergency, shock, allergic_reaction]).
category(6, bites_stings, [snake_bite, dog_bite, insect_sting]).
category(7, head_eye, [head_injury, eye_injury]).
category(8, additional, [penetrating_chest_wound, abdominal_injury, drowning, electrocution, nosebleed]).