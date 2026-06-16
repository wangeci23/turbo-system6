BIT 4107 – Mobile Application
Development

ENHANCED PROFESSIONAL STUDENT LOGBOOK
Student Name: MARGARET WANGECI Admission Number: BIT/2024/43234
School/Faculty: COMPUTING AND INFORMATICS
Programme: BACHELOR OF SCIENCE INFORMATION TECHNOLOGY
Academic Year: YEAR 4 Semester: 1
Lecturer: MR MICHAEL NYORO Phone Number: 0796800979
 
Instructions
This logbook is used to document weekly learning activities, practical exercises, skills acquired, challenges encountered, solutions applied, and reflections. Students should complete all sections every week.
Each week includes; practical Activities undertaken, screenshots, tools/software used and personal reflection. 
Week 1: Introduction to Mobile Application Development
Practical Activities Undertaken
this week focused on understanding mobile application development and setting up the complete development environment for the Biashara SACCO app project.
Activities completed
•	Researched mobile development platforms; android and cross-platform(flutter)
•	Downloaded and installed flutter SDK from flutter.dev- extracted to C:\flutter
•	Added flutter to windows PATH environment variable(user variables , path, C;\flutter\bin)
•	Installed VS code and added flutter and dart extensions from the marketplace
•	Ran flutter doctor, android licenses and accepted all 6 SDK license agreements
•	Created the flutter project ; flutter create biashara_sacco






Fig 1.2: VSCode installation
 
 

Fig 1.3: Flutter and Flutter extension installation




Tools/Software Used

Tools/Software Used
Tool/Software	Version	Purpose
Flutter SDK	Stable 3.44.0	Cross-platform mobile development framework
Chrome	Latest 2024	Android SDK management and emulator
Visual Studio Code	Latest	Primary code editor
Dart SDK	Bundled w/ Flutter	Programming language for Flutter
Java JDK	17+	Required by Android build toolchain
Git	Latest	Version control
Flutter Extension	VS Code	Flutter IntelliSense and run support
Dart Extension	VS Code	Dart language support in VS Code
 

Personal Reflection

This week I set up the flutter development environment from scratch. Installing Android studio was challenging due to my machine which opted me to use Chrome as emulator. The environment is fully functional. 
Week 2: Mobile Development Environment
this week focused on writing Dart/flutter code to build the login, registration and dashboard screens for the SACCO app with working navigation.
Activities completed
•	Studied flutter widget structure; statefulwidget and statelesswidget
•	Learned Dart basics
•	Created lib/screens/ folder and individual screen files
•	Built login screen with email/password fields an form validation
•	Implemented show/hide password toggle using obscureText and setState
•	Built Registration Screen (register_screen.dart) with 5 input fields: Full Name, ID, Email, Phone, PIN
•	Built Dashboard/Home Screen (home_screen.dart) with welcome card, balance cards and quick actions grid
•	Added import statements to connect screens to each other
•	Ran app on Chrome browser: flutter run -d chrome --web-renderer html
•	Tested login validation — empty fields show snackbar error message
•	Tested navigation flow: Login → Dashboard → Savings/Loan → back

 
Fig 2.1: login page
 
Fig 2.2: Registration page
 
 
Fig 2.3: Dashboard


Tools/Software Used
Tool/Software	Purpose
Flutter (Dart)	Building UI screens and app logic
StatefulWidget	Login, Registration and Loan screens — interactive
StatelessWidget	Dashboard and Savings screens — display only
TextEditingController	Capturing text from input fields
Navigator	Moving between screens
ScaffoldMessenger	Showing snackbar validation messages
VS Code	Writing and editing Dart code
Chrome Browser	Running and testing the app


 






Personal Reflection

This week I built the first three screens of Biashara SACCO. The biggest challenge was fixing import errors that prevented screens form connecting. I learned that statefulWidget is needed for interactive screens while StatelessWidget suits display-only screens. Navigation between screens now works correctly.































Week 3: User Interface Design
This week focused on completing the remaining app screens, applying consistent UI design principles and testing the full app flow.
Activities completed:
•	Designed color scheme: Dark Green (#1B5E20), Medium Green (#2E7D32), Light Green (#66BB6A), Background (#F1F8E9)
•	Applied consistent typography: 28pt bold titles, 18pt headings, 11pt body text
•	Built Savings Screen (savings_screen.dart) — total savings card, stats cards, scrollable monthly history
•	Built Loan Application Screen (loan_screen.dart) — loan type dropdown, amount field, repayment period, purpose textarea
•	Tested all 10 user scenarios on Chrome browser — all passed
•	Ran flutter run -d chrome --web-renderer html for final testing




 

Fig 3.1: loans application page


 
 


Fig 3.2 transaction page


Tools/Software Used
Tool/Software/Widget	Purpose
Flutter Material Design	UI framework and design system
LinearGradient	Green gradient on welcome and savings cards
GridView	Quick Actions 2×2 grid layout on Dashboard
ListView.builder	Efficient scrollable savings history list
DropdownButtonFormField	Loan type and repayment period selection
AlertDialog	Loan submission confirmation popup
Container + BoxDecoration	Styled cards with rounded corners and borders
Chrome Browser	Testing and demonstrating the app





Personal Reflection


This week I completed all screens of the app with consisted green financial theme. The app now has full navigation, form validation and professional UI design ready for database integration in future weeks 


 

Week 4: Event Handling and User Interaction
Same as week 1
 



















Week 5: Data Management
Same as week 1
 
Week 6: Networking and APIs
Same as week 1
 
Week 7: Application Architecture
Same as week 1
 
Week 8: Project Planning
 
Week 9: Device Features and Sensors
Same as week 1
 
Week 10: Notifications and Background Services
Same as week 1
 
Week 11: Mobile Security
Same as week 1






Week 12: Testing and Debugging
Same as week 1






Week 13: Application Deployment
Same as week 1






Week 14: Final Project Presentation
Same as week 1
 
Semester Project Tracking
Project Title



Project Objectives



Project Requirements



Development Milestones



Testing Results



Lessons Learned



Future Improvements
 
End of Semester Reflection
Summary of Skills Acquired



Most Interesting Topic



Major Challenges Faced



How Challenges Were Overcome



Professional Growth Achieved



Overall Course Experience




Final Approval
Student Name: 			  Student Signature: 			  Date: 	 Lecturer Name: 			 Lecturer Remarks: 		 Date: 	

