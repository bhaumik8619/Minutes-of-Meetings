EXEC PR_MOM_Department_Insert 'Computer Engineering'
EXEC PR_MOM_Department_Insert 'Information Technology'
EXEC PR_MOM_Department_Insert 'Mechanical Engineering'
EXEC PR_MOM_Department_Insert 'Civil Engineering'
EXEC PR_MOM_Department_Insert 'Electrical Engineering'
EXEC PR_MOM_Department_Insert 'Electronics & Communication'
EXEC PR_MOM_Department_Insert 'Automobile Engineering'
EXEC PR_MOM_Department_Insert 'Chemical Engineering'
EXEC PR_MOM_Department_Insert 'Artificial Intelligence'
EXEC PR_MOM_Department_Insert 'Data Science'

Select * from MOM_Department;

EXEC PR_MOM_MeetingType_Insert 'Project Kickoff Meeting', 'Initial meeting to start the project';
EXEC PR_MOM_MeetingType_Insert 'Weekly Review Meeting', 'Weekly progress discussion';
EXEC PR_MOM_MeetingType_Insert 'Client Discussion', 'Meeting with client for requirement clarification';
EXEC PR_MOM_MeetingType_Insert 'Team Standup', 'Daily short status meeting';
EXEC PR_MOM_MeetingType_Insert 'Budget Planning Meeting', 'Discussion about project budget allocation';
EXEC PR_MOM_MeetingType_Insert 'Risk Assessment Meeting', 'Identify and analyze project risks';
EXEC PR_MOM_MeetingType_Insert 'Design Review Meeting', 'Review of system design and architecture';
EXEC PR_MOM_MeetingType_Insert 'Performance Evaluation Meeting', 'Employee performance discussion';
EXEC PR_MOM_MeetingType_Insert 'Vendor Meeting', 'Discussion with external vendors';
EXEC PR_MOM_MeetingType_Insert 'Project Closure Meeting', 'Final meeting before project completion';

Select * from MOM_MeetingType;

EXEC PR_MOM_MeetingVenue_Insert 'Conference Room A';
EXEC PR_MOM_MeetingVenue_Insert 'Conference Room B';
EXEC PR_MOM_MeetingVenue_Insert 'Main Board Room';
EXEC PR_MOM_MeetingVenue_Insert 'Training Hall 1';
EXEC PR_MOM_MeetingVenue_Insert 'Training Hall 2';
EXEC PR_MOM_MeetingVenue_Insert 'HR Meeting Room';
EXEC PR_MOM_MeetingVenue_Insert 'Project Discussion Room';
EXEC PR_MOM_MeetingVenue_Insert 'Client Presentation Hall';
EXEC PR_MOM_MeetingVenue_Insert 'Auditorium';
EXEC PR_MOM_MeetingVenue_Insert 'Online - Microsoft Teams';

Select * from MOM_MeetingVenue;

INSERT INTO MOM_Staff
(DepartmentID, StaffName, MobileNo, EmailAddress, Remarks, Created, Modified)
VALUES
(1, 'Rahul Patel', '9876543210', 'rahul.patel@college.com', 'Programming Faculty', GETDATE(), GETDATE()),
(2, 'Priya Shah', '9876501234', 'priya.shah@college.com', 'IT Lecturer', GETDATE(), GETDATE()),
(4, 'Amit Mehta', '9823456789', 'amit.mehta@college.com', 'Civil Site Supervisor', GETDATE(), GETDATE()),
(5, 'Neha Joshi', '9812345678', 'neha.joshi@college.com', 'Electrical Lab Incharge', GETDATE(), GETDATE()),
(6, 'Vikram Singh', '9898989898', 'vikram.singh@college.com', 'ECE Professor', GETDATE(), GETDATE()),
(7, 'Kavita Desai', '9797979797', 'kavita.desai@college.com', 'Automobile Workshop Instructor', GETDATE(), GETDATE()),
(8, 'Rohan Trivedi', '9685741236', 'rohan.trivedi@college.com', 'Chemical Lab Assistant', GETDATE(), GETDATE()),
(9, 'Sneha Parmar', '9654321870', 'sneha.parmar@college.com', 'AI Research Assistant', GETDATE(), GETDATE()),
(10, 'Jay Bhatt', '9643215789', 'jay.bhatt@college.com', 'Data Analyst', GETDATE(), GETDATE()),
(1, 'Pooja Modi', '9632587410', 'pooja.modi@college.com', 'Software Developer', GETDATE(), GETDATE());

Select * from MOM_Staff;
Delete from MOM_Staff;
DBCC CHECKIDENT ('MOM_Staff', RESEED, 0);

INSERT INTO MOM_Meetings
(MeetingDate, MeetingVenueID, MeetingTypeID, DepartmentID, 
 MeetingDescription, DocumentPath, Created, Modified)
VALUES
('2026-03-01 10:00:00', 1, 1, 1,
 'Project Kickoff for Computer Engineering', 'docs/m1.pdf', GETDATE(), GETDATE()),
('2026-03-02 11:00:00', 2, 3, 2,
 'Client Discussion for IT Department', 'docs/m2.pdf', GETDATE(), GETDATE()),
('2026-03-03 09:30:00', 3, 4, 4,
 'Civil Engineering Daily Standup', 'docs/m3.pdf', GETDATE(), GETDATE()),
('2026-03-04 02:00:00', 4, 5, 5,
 'Electrical Budget Planning Meeting', 'docs/m4.pdf', GETDATE(), GETDATE()),
('2026-03-05 12:00:00', 5, 6, 6,
 'Risk Assessment for ECE Project', 'docs/m5.pdf', GETDATE(), GETDATE()),
('2026-03-06 03:00:00', 6, 7, 7,
 'Automobile Design Review', 'docs/m6.pdf', GETDATE(), GETDATE()),
('2026-03-07 10:30:00', 8, 8, 8,
 'Chemical Department Performance Review', 'docs/m7.pdf', GETDATE(), GETDATE()),
('2026-03-08 01:00:00', 9, 9, 9,
 'AI Vendor Meeting', 'docs/m8.pdf', GETDATE(), GETDATE()),
('2026-03-09 11:30:00', 10, 10, 10,
 'Data Science Project Closure', 'docs/m9.pdf', GETDATE(), GETDATE()),
('2026-03-10 09:00:00', 1, 1, 1,
 'Final Academic Planning Session', 'docs/m10.pdf', GETDATE(), GETDATE());

Select * from MOM_Meetings;

INSERT INTO MOM_MeetingMember
(MeetingMemberID, MeetingID, StaffID, IsPresent, Remarks, Created, Modified)
VALUES
(1, 1, 1, 1, 'Kickoff meeting attended', GETDATE(), GETDATE()),
(2, 1, 10, 1, 'Planning discussion active', GETDATE(), GETDATE()),
(3, 3, 3, 1, 'Daily standup present', GETDATE(), GETDATE()),
(4, 4, 4, 1, 'Budget planning discussion', GETDATE(), GETDATE()),
(5, 5, 5, 1, 'Risk assessment meeting', GETDATE(), GETDATE()),
(6, 6, 6, 0, 'Absent due to workshop duty', GETDATE(), GETDATE()),
(7, 7, 7, 1, 'Performance review present', GETDATE(), GETDATE()),
(8, 8, 8, 1, 'Vendor meeting attended', GETDATE(), GETDATE()),
(9, 9, 2, 1, 'Closure meeting discussion', GETDATE(), GETDATE()),
(10, 10, 1, 1, 'Final planning session', GETDATE(), GETDATE());

Select * from MOM_MeetingMember;
EXEC PR_MOM_MeetingMember_SelectAll


USE MOM
GO
SELECT * FROM sys.tables
