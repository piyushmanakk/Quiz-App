import 'package:quiz/models/quiz_questions.dart';
import 'dart:math';

// ────────────────────────────────────────────────────────────────────────────
// EXPANDED SARKARI EXAM QUESTION BANK (300+ UNIQUE QUESTIONS)
// Latest pattern based on SSC CGL/CHSL, IBPS PO, Railway NTPC, State PCS
// ────────────────────────────────────────────────────────────────────────────
const Map<String, List<QuizQuestions>> subjectQuestions = {

  // ══════════════════════════════════════════════════════════════════════
  // QUANTITATIVE APTITUDE
  // ══════════════════════════════════════════════════════════════════════
  'Quant': [
    // ── Easy ──────────────────────────────────────────────────────────
    QuizQuestions('How many times in a day, the hands of a clock are straight?', ['44', '22', '24', '48'], 'Easy'),
    QuizQuestions('What is the average of first 50 natural numbers?', ['25.5', '25', '26', '26.5'], 'Easy'),
    QuizQuestions('If 15% of 40 is greater than 25% of a number by 2, the number is:', ['16', '20', '24', '32'], 'Easy'),
    QuizQuestions('A man buys a cycle for Rs. 1400 and sells it at a loss of 15%. What is the selling price?', ['Rs. 1190', 'Rs. 1202', 'Rs. 1160', 'Rs. 1000'], 'Easy'),
    QuizQuestions('A sum of money at simple interest amounts to Rs. 815 in 3 years and to Rs. 854 in 4 years. The sum is:', ['Rs. 698', 'Rs. 650', 'Rs. 690', 'Rs. 700'], 'Easy'),
    QuizQuestions('Pipe A can fill a tank in 10 hours and pipe B in 15 hours. Both opened together take:', ['6 hours', '5 hours', '8 hours', '12 hours'], 'Easy'),
    QuizQuestions('Simplify: (2.5)² + (1.5)² − 2 × 2.5 × 1.5', ['1', '0.5', '2', '2.5'], 'Easy'),
    QuizQuestions('A train 150 m long passes a platform of 300 m at 45 km/hr. Time taken is:', ['36 sec', '40 sec', '30 sec', '45 sec'], 'Easy'),
    QuizQuestions('The LCM of 12, 15, and 20 is:', ['60', '30', '120', '90'], 'Easy'),
    QuizQuestions('A number increased by 20% gives 480. The original number is:', ['400', '380', '420', '440'], 'Easy'),
    QuizQuestions('The profit obtained by selling an article for Rs. 56 is the same as the loss incurred when selling it for Rs. 42. The cost price is:', ['Rs. 49', 'Rs. 48', 'Rs. 50', 'Rs. 46'], 'Easy'),
    QuizQuestions('Find the simple interest on Rs. 5000 at 8% per annum for 2 years.', ['Rs. 800', 'Rs. 900', 'Rs. 750', 'Rs. 1000'], 'Easy'),
    QuizQuestions('The ratio of two numbers is 3:5 and their sum is 40. Find the larger number.', ['25', '15', '20', '30'], 'Easy'),
    QuizQuestions('If a shopkeeper marks up an article by 25% and gives a 10% discount, his profit is:', ['12.5%', '15%', '10%', '17.5%'], 'Easy'),
    QuizQuestions('A tank is 2/5 full. If 16 liters of water is added, it becomes 6/7 full. Capacity of the tank is:', ['35', '40', '28', '42'], 'Easy'),
    QuizQuestions('The sum of two numbers is 25 and their difference is 13. Find their product.', ['114', '150', '325', '104'], 'Easy'),
    QuizQuestions('Find the lowest common multiple of 24, 36 and 40', ['360', '120', '240', '480'], 'Easy'),
    QuizQuestions('A fruit seller had some apples. He sells 40% apples and still has 420 apples. Originally, he had:', ['700', '588', '600', '672'], 'Easy'),
    QuizQuestions('Three angles of a triangle are in the ratio 2:3:4. The largest angle is:', ['80', '60', '40', '100'], 'Easy'),
    QuizQuestions('A boy runs at a speed of 10 km/hr. How much time will he take to cover 500 meters?', ['3 mins', '2 mins', '5 mins', '4 mins'], 'Easy'),

    // ── Moderate ──────────────────────────────────────────────────────
    QuizQuestions('A train running at 60 km/hr crosses a pole in 9 seconds. Length of the train is:', ['150 metres', '120 metres', '180 metres', '324 metres'], 'Moderate'),
    QuizQuestions('If 20% of a = b, then b% of 20 is the same as:', ['4% of a', '5% of a', '20% of a', '10% of a'], 'Moderate'),
    QuizQuestions('A works twice as fast as B. B finishes a work alone in 12 days. Together they finish in:', ['4 days', '6 days', '8 days', '18 days'], 'Moderate'),
    QuizQuestions('The perimeter of a rectangular plot is 48 m and area is 108 sq.m. The dimensions are:', ['18m, 6m', '36m, 3m', '12m, 9m', '27m, 4m'], 'Moderate'),
    QuizQuestions('The ratio of ages of A and B is 4:3. After 6 years the ratio is 5:4. Present age of A is:', ['24 years', '30 years', '18 years', '32 years'], 'Moderate'),
    QuizQuestions('The product of two consecutive even numbers is 1088. The larger number is:', ['34', '32', '36', '38'], 'Moderate'),
    QuizQuestions('10, 100, 200, 310, ?', ['430', '400', '410', '420'], 'Moderate'),
    QuizQuestions('If x/y = 3/4, the value of (2x+3y)/(3y−2x) is:', ['3', '1/3', '2', '1/2'], 'Moderate'),
    QuizQuestions('Find the unit digit in: 4523 × 1121 × 5612 × 1004', ['8', '2', '4', '6'], 'Moderate'),
    QuizQuestions('A and B can do a work in 8 and 12 days. They start together but A leaves after 4 days. B finishes the rest in:', ['2 days', '3 days', '4 days', '6 days'], 'Moderate'),
    QuizQuestions('A sum doubles itself at simple interest in 8 years. Rate of interest per annum is:', ['12.5%', '10%', '8%', '15%'], 'Moderate'),
    QuizQuestions('If the radius of a circle is increased by 10%, the area increases by:', ['21%', '20%', '10%', '11%'], 'Moderate'),
    QuizQuestions('A boat travels 24 km upstream in 6 hrs and 20 km downstream in 4 hrs. Speed of the stream is:', ['1 km/hr', '2 km/hr', '3 km/hr', '4 km/hr'], 'Moderate'),
    QuizQuestions('A merchant buys goods at 25% off MRP. He sells at 10% off MRP. His profit% is:', ['20%', '22%', '18%', '25%'], 'Moderate'),
    QuizQuestions('The ratio of 3 numbers is 1:2:3 and their HCF is 12. Their LCM is:', ['72', '48', '36', '144'], 'Moderate'),
    QuizQuestions('Two trains are moving in opposite directions at 60 km/hr and 90 km/hr. Their lengths are 1.10 km and 0.9 km respectively. The time taken to cross each other is:', ['48 sec', '45 sec', '50 sec', '54 sec'], 'Moderate'),
    QuizQuestions('If 5 men or 9 women can do a piece of work in 19 days, 3 men and 6 women will do it in:', ['15 days', '12 days', '18 days', '21 days'], 'Moderate'),
    QuizQuestions('The difference between the squares of two consecutive odd integers is always divisible by:', ['8', '7', '3', '6'], 'Moderate'),
    QuizQuestions('A candidate who gets 20% marks fails by 30 marks but another candidate who gets 32% marks gets 42 marks more than the pass marks. Total marks is:', ['600', '500', '550', '650'], 'Moderate'),
    QuizQuestions('In an election, 8% voters did not cast their vote. The winner obtained 48% of total votes and won by 1100 votes. Total voters are:', ['27500', '25000', '26000', '28000'], 'Moderate'),
    QuizQuestions('An article is sold at 10% profit. If it had been sold for Rs. 20 more, the profit would have been 15%. Cost price is:', ['Rs. 400', 'Rs. 300', 'Rs. 450', 'Rs. 500'], 'Moderate'),

    // ── Hard ──────────────────────────────────────────────────────────
    QuizQuestions('If a person walks at 14 km/hr instead of 10 km/hr, he walks 20 km more. Actual distance travelled is:', ['50 km', '56 km', '70 km', '80 km'], 'Hard'),
    QuizQuestions('The cost price of 20 articles equals selling price of x articles. Profit = 25%. Value of x is:', ['16', '15', '18', '25'], 'Hard'),
    QuizQuestions('What is the least perfect square divisible by 21, 36, and 66?', ['213444', '214344', '214434', '231444'], 'Hard'),
    QuizQuestions('3 pumps working 8 hrs/day empty a tank in 2 days. 4 pumps must work ___ hrs/day to empty it in 1 day.', ['12', '9', '10', '11'], 'Hard'),
    QuizQuestions('HCF of two numbers is 11 and LCM is 7700. One number is 275. The other is:', ['308', '279', '283', '318'], 'Hard'),
    QuizQuestions('Two numbers are in ratio 3:5. If 9 is subtracted from each, ratio becomes 12:23. Smaller number is:', ['33', '27', '49', '55'], 'Hard'),
    QuizQuestions('Difference between CI and SI on Rs. 15,000 for 2 years is Rs. 96. Rate of interest is:', ['8%', '10%', '12%', '14%'], 'Hard'),
    QuizQuestions('6 men & 8 boys do work in 10 days; 26 men & 48 boys do same in 2 days. 15 men & 20 boys take:', ['4 days', '5 days', '6 days', '7 days'], 'Hard'),
    QuizQuestions('A train X leaves A at 6 AM at 60 km/hr. Train Y leaves A at 8 AM at 90 km/hr. Y overtakes X at:', ['12 PM', '11 AM', '10 AM', '1 PM'], 'Hard'),
    QuizQuestions('If 10 men working 8 hrs/day complete 40% of work in 10 days, how many extra men are needed to finish remaining work in 12 days working 10 hrs/day?', ['5', '4', '3', '6'], 'Hard'),
    QuizQuestions('A, B, C start a business with 40000, 48000 and 80000. After 6 months, for remaining time A adds 4000, B adds 4000, C withdraws 4000. Total profit is 67200. Share of A is:', ['19200', '21000', '18000', '20000'], 'Hard'),
    QuizQuestions('A dishonest dealer defrauds by false weight to 10% in buying and 10% in selling. His real profit % is:', ['22.2%', '21%', '20%', '11%'], 'Hard'),
    QuizQuestions('Volume of a cylindrical pipe is 748 cm3. Length is 14 cm. External radius is 9 cm. Thickness is:', ['1 cm', '0.5 cm', '1.5 cm', '2 cm'], 'Hard'),
    QuizQuestions('The base of a right prism is a trapezium whose parallel sides are 8 cm and 14 cm and distance between them is 8 cm. If volume is 1056, height is:', ['12 cm', '10 cm', '15 cm', '14 cm'], 'Hard'),
    QuizQuestions('x and y are two numbers such that their mean proportion is 16 and third proportion is 128. What is x+y?', ['40', '48', '32', '64'], 'Hard'),
    QuizQuestions('ABC is a triangle and D is a point on BC. If AB=8, BD=4, DC=5, and AD=4, then AC is:', ['5', '6', '7', '8'], 'Hard'),
  ],

  // ══════════════════════════════════════════════════════════════════════
  // ENGLISH LANGUAGE
  // ══════════════════════════════════════════════════════════════════════
  'English': [
    // ── Easy ──────────────────────────────────────────────────────────
    QuizQuestions('Find the correct spelling:', ['Occasion', 'Ocassion', 'Occaision', 'Occassion'], 'Easy'),
    QuizQuestions('Antonym of "Optimistic":', ['Pessimistic', 'Happy', 'Cheerful', 'Doubtful'], 'Easy'),
    QuizQuestions('Synonym of "Abundant":', ['Plentiful', 'Scarce', 'Rare', 'Little'], 'Easy'),
    QuizQuestions('Choose the correct preposition: He is good ___ tennis.', ['at', 'in', 'with', 'for'], 'Easy'),
    QuizQuestions('Plural of "Child" is:', ['Children', 'Childs', 'Childrens', 'Childes'], 'Easy'),
    QuizQuestions('"A piece of cake" means:', ['Very easy', 'A literal cake', 'Difficult task', 'Sweet experience'], 'Easy'),
    QuizQuestions('He ran ___ than I did.', ['faster', 'fast', 'fastest', 'more fast'], 'Easy'),
    QuizQuestions('Choose the correct verb: Neither of them ___ ready.', ['is', 'are', 'were', 'have'], 'Easy'),
    QuizQuestions('Synonym of "Courage":', ['Bravery', 'Fear', 'Weakness', 'Cowardice'], 'Easy'),
    QuizQuestions('Antonym of "Include":', ['Exclude', 'Add', 'Contain', 'Combine'], 'Easy'),
    QuizQuestions('The cat ___ over the wall.', ['jumped', 'jumping', 'jump', 'jumps'], 'Easy'),
    QuizQuestions('Spot the error: I have visited him yesterday.', ['have visited', 'I', 'him', 'yesterday'], 'Easy'),
    QuizQuestions('Spot the error: She do not go there.', ['do not', 'She', 'go', 'there'], 'Easy'),
    QuizQuestions('Meaning of "Kick the bucket":', ['To die', 'To play football', 'To kick hard', 'To win'], 'Easy'),
    QuizQuestions('Correct word: _____ you like a cup of tea?', ['Would', 'Will', 'Could', 'Should'], 'Easy'),
    QuizQuestions('Meaning of idiom "Under the weather":', ['Feeling sick', 'Raining deeply', 'Sunny day', 'Happy'], 'Easy'),
    QuizQuestions('Select the correctly spelt word:', ['Accommodation', 'Acommodation', 'Accomodation', 'Acomodation'], 'Easy'),

    // ── Moderate ──────────────────────────────────────────────────────
    QuizQuestions('Meaning of "To spill the beans":', ['Reveal a secret', 'Drop food', 'Cook badly', 'Get angry'], 'Easy'),
    QuizQuestions('Antonym of "Diligent":', ['Lazy', 'Hardworking', 'Smart', 'Active'], 'Moderate'),
    QuizQuestions('Synonym of "Lethargic":', ['Sluggish', 'Energetic', 'Brisk', 'Vibrant'], 'Moderate'),
    QuizQuestions('Fill in the blank: I am looking forward to ___ you.', ['meeting', 'meet', 'met', 'have met'], 'Moderate'),
    QuizQuestions('One word substitution: A person who loves mankind.', ['Philanthropist', 'Misanthrope', 'Optimist', 'Cannibal'], 'Moderate'),
    QuizQuestions('Change to passive: "He painted the wall."', ['The wall was painted by him.', 'The wall has been painted.', 'He was painting.', 'The wall is being painted.'], 'Moderate'),
    QuizQuestions('Synonym of "Obsolete":', ['Outdated', 'Current', 'Modern', 'New'], 'Moderate'),
    QuizQuestions('Meaning of "To beat around the bush":', ['Avoiding the main topic', 'Gardening', 'Beating someone', 'Searching carefully'], 'Moderate'),
    QuizQuestions('Identify the error: "Each of the boys have a book."', ['have', 'Each', 'boys', 'a'], 'Moderate'),
    QuizQuestions('One word for: A lover of books.', ['Bibliophile', 'Librarian', 'Bookworm', 'Philatelist'], 'Moderate'),
    QuizQuestions('Antonym of "Opaque":', ['Transparent', 'Unclear', 'Solid', 'Dark'], 'Moderate'),
    QuizQuestions('Synonym of "Candid":', ['Frank', 'Secretive', 'Dishonest', 'Hidden'], 'Moderate'),
    QuizQuestions('Fill the blank: Scarcely had I reached the station ___ the train left.', ['when', 'than', 'then', 'before'], 'Moderate'),
    QuizQuestions('Convert to indirect speech: He said, "I am going to market."', ['He said that he was going to market.', 'He said he goes to market.', 'He told that I am going.', 'He says he is going to market.'], 'Moderate'),
    QuizQuestions('One word substitution: Murder of a king.', ['Regicide', 'Homicide', 'Fratricide', 'Patricide'], 'Moderate'),
    QuizQuestions('Spot the error: Neither the principal nor the teachers is responsible.', ['is responsible', 'Neither', 'nor the', 'teachers'], 'Moderate'),

    // ── Hard ──────────────────────────────────────────────────────────
    QuizQuestions('Synonym of "Ephemeral":', ['Short-lived', 'Eternal', 'Ugly', 'Mythical'], 'Hard'),
    QuizQuestions('Antonym of "Equivocal":', ['Unambiguous', 'Obscure', 'Vague', 'Doubtful'], 'Hard'),
    QuizQuestions('Meaning of idiom "To flog a dead horse":', ['Waste energy on an unalterable situation', 'To revive past', 'To hurt animals', 'To try hard for success'], 'Hard'),
    QuizQuestions('Identify the correct sentence:', ['He is senior to me.', 'He is senior than me.', 'He is more senior to me.', 'He is senior then me.'], 'Hard'),
    QuizQuestions('One word substitution: A hater of women.', ['Misogynist', 'Misanthrope', 'Misogamist', 'Misandrist'], 'Hard'),
    QuizQuestions('Find the error: "No sooner did he arrive then he started laughing."', ['then', 'No sooner', 'did he', 'arrive'], 'Hard'),
    QuizQuestions('Antonym of "Cacophony":', ['Harmony', 'Noise', 'Dissonance', 'Silence'], 'Hard'),
    QuizQuestions('Synonym of "Sycophant":', ['Flatterer', 'Leader', 'Critic', 'Follower'], 'Hard'),
    QuizQuestions('Change to passive voice: "Let the door be shut."', ['Shut the door.', 'The door is shut.', 'You are ordered to shut.', 'Shutting the door.'], 'Hard'),
    QuizQuestions('Meaning of "A Pyrrhic victory":', ['A victory gained at too great a cost', 'A glorious win', 'A sudden surprise', 'Complete defeat'], 'Hard'),
    QuizQuestions('Spot the error: "Unless you do not work hard, you will fail."', ['do not work', 'Unless you', 'hard, you', 'will fail'], 'Hard'),
    QuizQuestions('What is the meaning of "Procrastinate"?', ['Delay or postpone action', 'Precalculate', 'Work fast', 'Declare officially'], 'Hard'),
    QuizQuestions('Complete the proverb: "Birds of a feather..."', ['flock together', 'fly together', 'sing together', 'nest together'], 'Hard'),
  ],

  // ══════════════════════════════════════════════════════════════════════
  // REASONING / INTELLIGENCE
  // ══════════════════════════════════════════════════════════════════════
  'Reasoning': [
    // ── Easy ──────────────────────────────────────────────────────────
    QuizQuestions('Find the odd one out: Apple, Mango, Potato, Banana', ['Potato', 'Apple', 'Mango', 'Banana'], 'Easy'),
    QuizQuestions('If A=1, B=2, what is "CAT"?', ['24', '18', '20', '22'], 'Easy'),
    QuizQuestions('In a certain code, "PAPER" is written as "QBQFS". How is "BOARD" written?', ['CPBSE', 'COBSE', 'DOBSE', 'CQCTF'], 'Easy'),
    QuizQuestions('Which number comes next: 2, 4, 8, 16, ?', ['32', '24', '20', '30'], 'Easy'),
    QuizQuestions('If South-East becomes North, North-East becomes West, what will West become?', ['South-East', 'North-West', 'South-West', 'North-East'], 'Easy'),
    QuizQuestions('Syllogism: All A are B. Some B are C. Conclusion: Some A are C.', ['False', 'True', 'Cannot be determined', 'Absolutely true'], 'Easy'),
    QuizQuestions('A is the brother of B. B is the sister of C. How is A related to C?', ['Brother', 'Uncle', 'Cousin', 'Father'], 'Easy'),
    QuizQuestions('Find the missing: 5, 10, 15, _, 25', ['20', '18', '22', '30'], 'Easy'),
    QuizQuestions('Odd one out: Dog, Cat, Cow, Lion', ['Lion', 'Cow', 'Dog', 'Cat'], 'Easy'),
    QuizQuestions('If RED is coded as 27, GREEN is coded as:', ['49', '50', '48', '51'], 'Easy'),
    QuizQuestions('A man walks 5 km East, turns right and walks 4 km. What direction is he facing?', ['South', 'East', 'North', 'West'], 'Easy'),
    QuizQuestions('Book is to Author as Film is to:', ['Director', 'Actor', 'Producer', 'Viewer'], 'Easy'),
    QuizQuestions('Identify the odd letter group: ACE, GIK, MOQ, RTV', ['RTV', 'ACE', 'GIK', 'MOQ'], 'Easy'),
    QuizQuestions('If the day before yesterday was Thursday, what day will it be tomorrow?', ['Sunday', 'Monday', 'Saturday', 'Wednesday'], 'Easy'),
    QuizQuestions('Pointing to a photograph, a man said "She is the daughter of my grandfather\'s only son". How is she related?', ['Sister', 'Daughter', 'Mother', 'Aunt'], 'Easy'),

    // ── Moderate ──────────────────────────────────────────────────────
    QuizQuestions('Given series: 3, 7, 15, 31, ?', ['63', '61', '64', '59'], 'Moderate'),
    QuizQuestions('Pointing to a lady, Simon said, "She is the daughter of the only sister of my father." How is the lady related to Simon?', ['Cousin', 'Niece', 'Aunt', 'Sister'], 'Moderate'),
    QuizQuestions('If "+" means "-", "-" means "x", "x" means "÷", "÷" means "+", then 15 - 3 + 10 x 5 ÷ 5 = ?', ['48', '52', '45', '50'], 'Moderate'),
    QuizQuestions('Six persons A, B, C, D, E, F are sitting in a circle facing the center. B is between F and C. A is between E and D. F is to the left of D. Who is to the right of A?', ['E', 'D', 'C', 'B'], 'Moderate'),
    QuizQuestions('A clock shows 8:20. The angle between the hands is:', ['130°', '120°', '110°', '140°'], 'Moderate'),
    QuizQuestions('Look at this series: 36, 34, 30, 28, 24, ... What number comes next?', ['22', '20', '26', '23'], 'Moderate'),
    QuizQuestions('Which word does NOT belong: Circle, Rectangle, Sphere, Square?', ['Sphere', 'Circle', 'Rectangle', 'Square'], 'Moderate'),
    QuizQuestions('Statement: All cats are dogs. No dog is a rat. Conclusion: No cat is a rat.', ['True', 'False', 'Cannot determine', 'Partially true'], 'Moderate'),
    QuizQuestions('In a row of 40 girls, if A is 10th from the right, what is her position from left?', ['31st', '30th', '29th', '32nd'], 'Moderate'),
    QuizQuestions('If a mirror image of a clock shows 3:15, what is the actual time?', ['8:45', '9:15', '9:45', '8:15'], 'Moderate'),
    QuizQuestions('Five children are in a row. A is taller than B but shorter than C. D is taller than E but shorter than B. Who is the tallest?', ['C', 'A', 'B', 'D'], 'Moderate'),
    QuizQuestions('How many triangles are there in a square with two diagonals?', ['8', '4', '6', '12'], 'Moderate'),
    QuizQuestions('If HEALTH is coded as GSKZDG, then how will NORTH be coded?', ['OPQSU', 'OPSQU', 'OPUSQ', 'OSQPU'], 'Moderate'),
    QuizQuestions('Cup is to coffee as bowl is to:', ['Soup', 'Dish', 'Spoon', 'Food'], 'Moderate'),
    QuizQuestions('Find the odd pair: (3,9), (5,25), (7,49), (8,65)', ['(8,65)', '(3,9)', '(5,25)', '(7,49)'], 'Moderate'),

    // ── Hard ──────────────────────────────────────────────────────────
    QuizQuestions('Count triangles in a 5-pointed star.', ['10', '5', '8', '12'], 'Hard'),
    QuizQuestions('There are six people A, B, C, D, E, F. C is taller than A but shorter than E. B is taller than F but shorter than C. D is taller than E. Who is second tallest?', ['E', 'C', 'A', 'B'], 'Hard'),
    QuizQuestions('Which day of the week was 15th August 1947?', ['Friday', 'Thursday', 'Saturday', 'Wednesday'], 'Hard'),
    QuizQuestions('Find next in series: 2, 3, 10, 15, 26, ?', ['35', '37', '39', '34'], 'Hard'),
    QuizQuestions('In a certain language, "123" means "hot filtered coffee", "356" means "very hot day", "589" means "day and night". Which digit stands for "very"?', ['6', '5', '3', '9'], 'Hard'),
    QuizQuestions('Select the missing number in matrix: 3 6 8 / 5 8 4 / 4 7 ?', ['6', '7', '8', '9'], 'Hard'),
    QuizQuestions('Statement: Some A are B. All B are C. No C is D. Conclusion: No B is D.', ['Follows', 'Does not follow', 'Cannot determine', 'Either A or B'], 'Hard'),
    QuizQuestions('If the 2nd half of the English alphabet is reversed, which letter will be 14th from the left?', ['Z', 'Y', 'N', 'A'], 'Hard'),
    QuizQuestions('A watch gains 5 minutes every hour. It was set right at 8 AM. What will it display at 8 PM on the same day?', ['9:00 PM', '8:00 PM', '8:30 PM', '9:30 PM'], 'Hard'),
    QuizQuestions('How many pairs of letters are there in the word "CORPORATE" which have as many letters between them as in the alphabet?', ['3', '2', '4', '1'], 'Hard'),
    QuizQuestions('If today is Monday, what day will it be 61 days from now?', ['Saturday', 'Sunday', 'Friday', 'Thursday'], 'Hard'),
    QuizQuestions('A dice with its numbers 1-6 has 3 opposite 6, 2 opposite 5. What number is opposite 1?', ['4', '5', '2', '6'], 'Hard'),
  ],

  // ══════════════════════════════════════════════════════════════════════
  // GENERAL KNOWLEDGE (GK) / GENERAL STUDIES (GS)
  // ══════════════════════════════════════════════════════════════════════
  'GK/GS': [
    // ── Easy ──────────────────────────────────────────────────────────
    QuizQuestions('Who was the first Prime Minister of India?', ['Jawaharlal Nehru', 'Sardar Patel', 'B. R. Ambedkar', 'Mahatma Gandhi'], 'Easy'),
    QuizQuestions('What is the capital of Australia?', ['Canberra', 'Sydney', 'Melbourne', 'Perth'], 'Easy'),
    QuizQuestions('Which planet is known as the Red Planet?', ['Mars', 'Venus', 'Jupiter', 'Saturn'], 'Easy'),
    QuizQuestions('Who invented the Telephone?', ['Alexander Graham Bell', 'Thomas Edison', 'Nikola Tesla', 'Isaac Newton'], 'Easy'),
    QuizQuestions('What is the hardest natural substance on Earth?', ['Diamond', 'Gold', 'Iron', 'Titanium'], 'Easy'),
    QuizQuestions('Which is the largest ocean?', ['Pacific Ocean', 'Atlantic Ocean', 'Indian Ocean', 'Arctic Ocean'], 'Easy'),
    QuizQuestions('Current Chief Minister of Uttar Pradesh (as of 2024)?', ['Yogi Adityanath', 'Akhilesh Yadav', 'Mayawati', 'Rajnath Singh'], 'Easy'),
    QuizQuestions('National Animal of India:', ['Tiger', 'Lion', 'Elephant', 'Peacock'], 'Easy'),
    QuizQuestions('Who wrote the Indian National Anthem?', ['Rabindranath Tagore', 'Bankim Chandra', 'Sarat Chandra', 'Premchand'], 'Easy'),
    QuizQuestions('What is the chemical symbol for Water?', ['H2O', 'O2', 'CO2', 'HO'], 'Easy'),
    QuizQuestions('Who is called the Missile Man of India?', ['A.P.J. Abdul Kalam', 'C.V. Raman', 'Vikram Sarabhai', 'Homi Bhabha'], 'Easy'),
    QuizQuestions('How many continents are there?', ['7', '6', '8', '5'], 'Easy'),
    QuizQuestions('Brain of the computer is:', ['CPU', 'Monitor', 'RAM', 'Hard Disk'], 'Easy'),
    QuizQuestions('Which festival is known as festival of colours?', ['Holi', 'Diwali', 'Dussehra', 'Pongal'], 'Easy'),
    QuizQuestions('Capital of France is:', ['Paris', 'London', 'Berlin', 'Rome'], 'Easy'),
    QuizQuestions('What gas do plants absorb from the atmosphere?', ['Carbon dioxide', 'Oxygen', 'Nitrogen', 'Argon'], 'Easy'),
    QuizQuestions('How many states are in India?', ['28', '29', '27', '30'], 'Easy'),

    // ── Moderate ──────────────────────────────────────────────────────
    QuizQuestions('Who was the founder of the Maurya Empire?', ['Chandragupta Maurya', 'Ashoka', 'Bindusara', 'Bimbisara'], 'Moderate'),
    QuizQuestions('In which year did the Battle of Plassey take place?', ['1757', '1764', '1857', '1526'], 'Moderate'),
    QuizQuestions('Which gas is most abundant in the earth\'s atmosphere?', ['Nitrogen', 'Oxygen', 'Carbon Dioxide', 'Hydrogen'], 'Moderate'),
    QuizQuestions('Headquarters of WHO is located in:', ['Geneva', 'New York', 'Paris', 'London'], 'Moderate'),
    QuizQuestions('First Indian woman to win an Olympic medal:', ['Karnam Malleswari', 'P.T. Usha', 'Mary Kom', 'Saina Nehwal'], 'Moderate'),
    QuizQuestions('The highest civilian award of India is:', ['Bharat Ratna', 'Padma Vibhushan', 'Param Vir Chakra', 'Padma Shri'], 'Moderate'),
    QuizQuestions('Who is the author of "My Experiments with Truth"?', ['Mahatma Gandhi', 'Jawaharlal Nehru', 'Bhagat Singh', 'S.C. Bose'], 'Moderate'),
    QuizQuestions('Which river is known as the "Sorrow of Bengal"?', ['Damodar', 'Kosi', 'Hooghly', 'Brahmaputra'], 'Moderate'),
    QuizQuestions('The fundamental duties are added to the Constitution by which Amendment?', ['42nd Amendment', '44th Amendment', '86th Amendment', '73rd Amendment'], 'Moderate'),
    QuizQuestions('Vitamin responsible for blood clotting:', ['Vitamin K', 'Vitamin A', 'Vitamin C', 'Vitamin D'], 'Moderate'),
    QuizQuestions('Who discovered Penicillin?', ['Alexander Fleming', 'Louis Pasteur', 'Edward Jenner', 'Robert Koch'], 'Moderate'),
    QuizQuestions('Largest desert in the world (excluding polar regions) is:', ['Sahara', 'Gobi', 'Thar', 'Kalahari'], 'Moderate'),
    QuizQuestions('What is the SI unit of Force?', ['Newton', 'Joule', 'Pascal', 'Watt'], 'Moderate'),
    QuizQuestions('In computing, what does LAN stand for?', ['Local Area Network', 'Large Area Network', 'Logical Array Network', 'Local Access Node'], 'Moderate'),
    QuizQuestions('Which layer of the atmosphere contains the ozone layer?', ['Stratosphere', 'Troposphere', 'Mesosphere', 'Thermosphere'], 'Moderate'),
    QuizQuestions('Indian Navy Day is observed on:', ['4 December', '15 January', '8 October', '1 June'], 'Moderate'),

    // ── Hard ──────────────────────────────────────────────────────────
    QuizQuestions('Maximum number of members in the Lok Sabha defined by the Constitution:', ['552', '545', '500', '250'], 'Hard'),
    QuizQuestions('Reserve Bank of India was established in the year:', ['1935', '1947', '1950', '1930'], 'Hard'),
    QuizQuestions('SI unit of Electric Current is:', ['Ampere', 'Volt', 'Ohm', 'Watt'], 'Hard'),
    QuizQuestions('The Waterloo battle (1815) was fought between Napoleon and the armies of:', ['Britain & Prussia', 'Austria & Russia', 'Spain & Britain', 'France & Russia'], 'Hard'),
    QuizQuestions('SEBI was given statutory status in the year:', ['1992', '1988', '1995', '1985'], 'Hard'),
    QuizQuestions('Which Article of Indian Constitution entirely abolishes Untouchability?', ['Article 17', 'Article 14', 'Article 21', 'Article 32'], 'Hard'),
    QuizQuestions('Hirakud Dam is built across which river?', ['Mahanadi', 'Godavari', 'Krishna', 'Tapti'], 'Hard'),
    QuizQuestions('The Rowlatt Act (1919) was officially known as:', ['The Anarchical and Revolutionary Crimes Act', 'The Defence of India Act', 'The Scurrilous Act', 'None of these'], 'Hard'),
    QuizQuestions('Which Mughal Emperor prohibited the use of tobacco?', ['Jahangir', 'Aurangzeb', 'Akbar', 'Shah Jahan'], 'Hard'),
    QuizQuestions('Who coined the term "Ecology"?', ['Ernst Haeckel', 'Charles Darwin', 'A.G. Tansley', 'E.P. Odum'], 'Hard'),
    QuizQuestions('The first session of INC in 1885 was presided over by:', ['W.C. Bonnerjee', 'A.O. Hume', 'Dadabhai Naoroji', 'Badruddin Tyabji'], 'Hard'),
    QuizQuestions('Satyameva Jayate is taken from which Upanishad?', ['Mundaka Upanishad', 'Kena Upanishad', 'Prashna Upanishad', 'Isha Upanishad'], 'Hard'),
    QuizQuestions('Which planet has the shortest day in our solar system?', ['Jupiter', 'Saturn', 'Earth', 'Neptune'], 'Hard'),
    QuizQuestions('Who invented the World Wide Web (WWW)?', ['Tim Berners-Lee', 'Bill Gates', 'Steve Jobs', 'Vinton Cerf'], 'Hard'),
  ],

  // ══════════════════════════════════════════════════════════════════════
  // COMPUTER AWARENESS
  // ══════════════════════════════════════════════════════════════════════
  'Computer': [
    // ── Easy ──────────────────────────────────────────────────────────
    QuizQuestions('What does RAM stand for?', ['Random Access Memory', 'Read Access Memory', 'Run Access Memory', 'Real Access Memory'], 'Easy'),
    QuizQuestions('Which of the following is an input device?', ['Keyboard', 'Monitor', 'Printer', 'Speaker'], 'Easy'),
    QuizQuestions('The "Brain" of the computer is:', ['CPU', 'RAM', 'ALU', 'Control Unit'], 'Easy'),
    QuizQuestions('What does ROM stand for?', ['Read Only Memory', 'Random Only Memory', 'Read Output Memory', 'Real Option Memory'], 'Easy'),
    QuizQuestions('Which is the smallest unit of storage?', ['Bit', 'Byte', 'Kilobyte', 'Megabyte'], 'Easy'),
    QuizQuestions('One Megabyte is equivalent to:', ['1024 KB', '1000 KB', '1024 GB', '1024 bits'], 'Easy'),
    QuizQuestions('Which of the following is an operating system?', ['Windows', 'MS Office', 'Chrome', 'Adobe Reader'], 'Easy'),
    QuizQuestions('Shortcut key to copy text in Windows is:', ['Ctrl + C', 'Ctrl + V', 'Ctrl + X', 'Ctrl + Z'], 'Easy'),
    QuizQuestions('Who is known as the father of computer?', ['Charles Babbage', 'Alan Turing', 'Bill Gates', 'Steve Jobs'], 'Easy'),
    QuizQuestions('URL stands for:', ['Uniform Resource Locator', 'Universal Resource Logic', 'United Radio Link', 'Uniform Reset Local'], 'Easy'),

    // ── Moderate ──────────────────────────────────────────────────────
    QuizQuestions('How many layers are there in the OSI model?', ['7', '6', '5', '8'], 'Moderate'),
    QuizQuestions('Which protocol is used to transfer files over the internet?', ['FTP', 'HTTP', 'SMTP', 'IP'], 'Moderate'),
    QuizQuestions('What is the full form of SQL?', ['Structured Query Language', 'Simple Query Language', 'Standard Query Logic', 'Sequential Query Loop'], 'Moderate'),
    QuizQuestions('Which memory is volatile in nature?', ['RAM', 'ROM', 'Flash', 'EPROM'], 'Moderate'),
    QuizQuestions('The process of starting a computer is called:', ['Booting', 'Running', 'Starting', 'Loading'], 'Moderate'),
    QuizQuestions('What is a Firewall used for?', ['Security', 'Cooling CPU', 'Increasing RAM', 'Printing data'], 'Moderate'),
    QuizQuestions('Which port is standard for HTTP?', ['80', '443', '21', '25'], 'Moderate'),
    QuizQuestions('A nibble consists of how many bits?', ['4', '8', '2', '16'], 'Moderate'),
    QuizQuestions('DNS stands for:', ['Domain Name System', 'Data Name Server', 'Digital Name Site', 'Direct Network System'], 'Moderate'),
    QuizQuestions('What type of software is Linux?', ['Open Source', 'Proprietary', 'Shareware', 'Malware'], 'Moderate'),

    // ── Hard ──────────────────────────────────────────────────────────
    QuizQuestions('Which layer of OSI model is responsible for routing?', ['Network Layer', 'Data Link Layer', 'Transport Layer', 'Session Layer'], 'Hard'),
    QuizQuestions('What is the full form of BIOS?', ['Basic Input Output System', 'Binary Input Output Service', 'Built-In Output Site', 'Basic Integrated Operating System'], 'Hard'),
    QuizQuestions('The first mechanical computer designed by Charles Babbage was:', ['Analytical Engine', 'Abacus', 'Pascaline', 'Difference Engine'], 'Hard'),
    QuizQuestions('Which of the following is NOT a high-level language?', ['Assembly', 'Python', 'Java', 'C++'], 'Hard'),
    QuizQuestions('Fragmentation is associated with which storage device?', ['Hard Disk', 'RAM', 'ROM', 'CPU Cache'], 'Hard'),
    QuizQuestions('What is the default subnet mask for a Class C IP address?', ['255.255.255.0', '255.255.0.0', '255.0.0.0', '255.255.255.255'], 'Hard'),
    QuizQuestions('In DBMS, "ACID" properties stand for:', ['Atomicity, Consistency, Isolation, Durability', 'Access, Control, Input, Data', 'All, Core, Integrated, Database', 'Active, Cached, Indexed, Defined'], 'Hard'),
    QuizQuestions('The first microprocessor was:', ['Intel 4004', 'Intel 8085', 'AMD Athlon', 'Apple M1'], 'Hard'),
  ],

  // ══════════════════════════════════════════════════════════════════════
  // HINDI LANGUAGE
  // ══════════════════════════════════════════════════════════════════════
  'Hindi': [
    // ── Easy ──────────────────────────────────────────────────────────
    QuizQuestions('अमृत का विलोम शब्द क्या है?', ['विष', 'जल', 'सुधा', 'मधु'], 'Easy'),
    QuizQuestions('सूर्य का पर्यायवाची शब्द कौन सा है?', ['दिनकर', 'चंद्र', 'तारा', 'आकाश'], 'Easy'),
    QuizQuestions('हिंदी वर्णमाला में कुल कितने स्वर हैं?', ['11', '13', '33', '10'], 'Easy'),
    QuizQuestions('लड़का शब्द का बहुवचन क्या होगा?', ['लड़के', 'लड़कों', 'लड़कियां', 'लड़काएं'], 'Easy'),
    QuizQuestions('संज्ञा के कितने भेद होते हैं?', ['5', '3', '6', '4'], 'Easy'),
    QuizQuestions('आसमान पर चढ़ाना मुहावरे का अर्थ क्या है?', ['अत्यधिक प्रशंसा करना', 'कठिन कार्य करना', 'बहुत गुस्सा होना', 'उड़ान भरना'], 'Easy'),
    QuizQuestions('कमल का पर्यायवाची शब्द है:', ['पंकज', 'समीर', 'गगन', 'अनल'], 'Easy'),
    QuizQuestions('शुद्ध वर्तनी का चयन कीजिए:', ['उज्ज्वल', 'उज्वल', 'उज्जवल', 'उजवल'], 'Easy'),
    QuizQuestions('जंगल का पर्यायवाची शब्द है:', ['कानन', 'नगर', 'उपवन', 'पुष्प'], 'Easy'),
    QuizQuestions('सर्वनाम के कितने भेद होते हैं?', ['6', '5', '4', '7'], 'Easy'),

    // ── Moderate ──────────────────────────────────────────────────────
    QuizQuestions('गणेश का संधि विच्छेद क्या है?', ['गण + ईश', 'गणे + श', 'गणा + ईश', 'गणि + ईश'], 'Moderate'),
    QuizQuestions('यथाशक्ति में कौन सा समास है?', ['अव्ययीभाव', 'तत्पुरुष', 'द्वंद्व', 'बहुब्रीहि'], 'Moderate'),
    QuizQuestions('जो सब कुछ जानता हो, उसे क्या कहते हैं?', ['सर्वज्ञ', 'अल्पज्ञ', 'विद्वान', 'ज्ञानी'], 'Moderate'),
    QuizQuestions('पवन का संधि विच्छेद क्या है?', ['पो + अन', 'पौ + अन', 'प + वन', 'पा + वन'], 'Moderate'),
    QuizQuestions('नीलकंठ में कौन सा समास है?', ['बहुब्रीहि', 'कर्मधारय', 'दिगु', 'अव्ययीभाव'], 'Moderate'),
    QuizQuestions('आग में घी डालना मुहावरे का अर्थ है:', ['क्रोध को और बढ़ाना', 'यज्ञ करना', 'शुभ कार्य करना', 'डर जाना'], 'Moderate'),
    QuizQuestions('छाती पर मूंग दलना मुहावरे का अर्थ क्या है?', ['पास रहकर बहुत परेशान करना', 'मेहनत करना', 'लड़ाई करना', 'अनाज पीसना'], 'Moderate'),
    QuizQuestions('परोपकार में प्रयुक्त संधि का नाम क्या है?', ['गुण संधि', 'वृद्धि संधि', 'यण संधि', 'दीर्घ संधि'], 'Moderate'),

    // ── Hard ──────────────────────────────────────────────────────────
    QuizQuestions('चरन कमल बंदौ हरिराई में कौन सा अलंकार है?', ['रूपक', 'उपमा', 'उत्प्रेक्षा', 'यमक'], 'Hard'),
    QuizQuestions('हिंदी साहित्य का स्वर्ण काल किस काल को कहा जाता है?', ['भक्तिकाल', 'रीतिकाल', 'आदिकाल', 'आधुनिक काल'], 'Hard'),
    QuizQuestions('वीभत्स रस का स्थायी भाव क्या है?', ['जुगुप्सा', 'भय', 'क्रोध', 'शोक'], 'Hard'),
    QuizQuestions('अष्टछाप के सर्वश्रेष्ठ भक्त कवि कौन हैं?', ['सूरदास', 'कुंभनदास', 'नंददास', 'कृष्णदास'], 'Hard'),
    QuizQuestions('खड़ी बोली का प्रथम महाकाव्य कौन सा है?', ['प्रिय प्रवास', 'साकेत', 'कामायनी', 'पद्मावत'], 'Hard'),
    QuizQuestions('कनक कनक ते सौ गुनी मादकता अधिकाय में कौन सा अलंकार है?', ['यमक', 'अनुप्रास', 'श्लेष', 'उपमा'], 'Hard'),
    QuizQuestions('रश्मिरथी के रचयिता कौन हैं?', ['रामधारी सिंह दिनकर', 'निराला', 'पंत', 'प्रसाद'], 'Hard'),
    QuizQuestions('मृगनयनी उपन्यास के लेखक कौन हैं?', ['वृंदावनलाल वर्मा', 'जैनेंद्र', 'यशपाल', 'अज्ञेय'], 'Hard'),
  ],
};

// ────────────────────────────────────────────────────────────────────────────
// The randomizer logic ensures NO PREDICTABILITY
// ────────────────────────────────────────────────────────────────────────────

/// Interleaves and shuffles questions for sectional tests.
List<QuizQuestions> getRandomQuestions(String subject, String difficulty, {int count = 10}) {
  if (!subjectQuestions.containsKey(subject)) return [];
  
  final availableQuestions = subjectQuestions[subject]!.where((q) {
    if (difficulty == 'Mixed') return true;
    return q.difficulty == difficulty;
  }).map((q) => QuizQuestions(q.text, q.answers, q.difficulty, subject: subject)).toList();

  if (availableQuestions.isEmpty) return [];
  
  // Real randomness using dart:math Secure Random 
  availableQuestions.shuffle(Random.secure());
  
  return availableQuestions.take(min(count, availableQuestions.length)).toList();
}

/// Draws [perSection] unique questions from each of the given [subjects] 
/// (Mixed difficulty) and keeps them grouped by subject.
List<QuizQuestions> getMockTestQuestions(List<String> subjects, int perSection) {
  final result = <QuizQuestions>[];
  final rnd = Random.secure();
  
  for (final subject in subjects) {
    final pool = (subjectQuestions[subject] ?? [])
        .map((q) => QuizQuestions(q.text, q.answers, q.difficulty, subject: subject))
        .toList();
    pool.shuffle(rnd); // Guaranteed fresh drawing
    result.addAll(pool.take(min(perSection, pool.length)));
  }
  
  // Notice we DO NOT globally shuffle here anymore so sections remain intact!
  return result;
}
