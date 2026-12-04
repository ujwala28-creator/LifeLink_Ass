# LifeLink — Business problem and viva notes

## Business problem (10 marks)
People who urgently need blood may struggle to find potential donors of the required blood group in their city. Information is often scattered across personal contacts and social groups. LifeLink proposes a simple central interface where users can search donor profiles by blood group, city and availability, register as donors, and submit blood requests.

## Proposed solution
A responsive web application with six pages: Home, Find Donors, Register, Login, Dashboard and Blood Requests. Supabase Auth and PostgreSQL are supported after project configuration. Row Level Security protects user-owned records.

## Technology
- HTML5 — page structure
- CSS3 — responsive design
- JavaScript — filters, forms and application logic
- Supabase Auth — email/password authentication
- Supabase PostgreSQL — persistent relational data
- Supabase JS client — API integration
- Vercel — public hosting/deployment target

## Database tables
- `profiles`: user ID, full name, phone, created date
- `donors`: donor ID, user ID, blood group, city, availability
- `blood_requests`: request ID, requester ID, patient name, group, city, hospital, units, urgency, status
- `contact_messages`: message ID, sender ID/email, message and created date

## Viva questions and short answers
1. **What problem does LifeLink solve?** It helps people find potential blood donors by group and location.
2. **Who are the users?** Donors, people seeking blood and coordinators.
3. **What is the frontend?** HTML, CSS and JavaScript.
4. **Why responsive design?** So the website works on phones, tablets and computers.
5. **What is authentication?** Verifying a user's identity before granting account access.
6. **Where are passwords stored?** Supabase Auth manages password credentials; the app must never store plain-text passwords.
7. **What is a database?** An organized collection of related data.
8. **What is a primary key?** A column that uniquely identifies each row.
9. **What is a foreign key?** A reference to a key in another table.
10. **What is an API?** A defined interface that lets software systems communicate.
11. **What is Supabase?** A backend platform providing authentication and PostgreSQL database services.
12. **What is Row Level Security?** Database rules that restrict which rows a user can access.
13. **Why Vercel?** It hosts web projects publicly and can deploy from a Git repository.
14. **What is a test case?** A defined input/action and expected result used to verify software behavior.
15. **Is this a live blood bank service?** No. It is a student prototype; emergencies must be handled by hospitals and licensed blood banks.
