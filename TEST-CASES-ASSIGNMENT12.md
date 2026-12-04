# LifeLink Assignment 12 test plan

The original repository has 20 automated source/structure checks. This package adds the following functional test plan. Execute these only after Supabase and the public deployment are configured.

| ID | Test | Expected result |
|---|---|---|
| 21 | Open home page | Business problem and navigation display |
| 22 | Navigate all links | Six pages load |
| 23 | Filter O+ donors | Only O+ donor rows display |
| 24 | Filter city Bengaluru | Matching city rows display |
| 25 | Combine AB- and Kolar | Empty state if no match |
| 26 | Submit blank registration | Browser validation blocks it |
| 27 | Register valid account | Supabase Auth creates account |
| 28 | Register duplicate email | Duplicate rejected |
| 29 | Login with valid credentials | Dashboard opens |
| 30 | Login with wrong password | Error shown |
| 31 | Refresh donor directory | Database donor row persists |
| 32 | Submit blood request | Row saved in blood_requests |
| 33 | Submit units outside 1–10 | Validation rejects it |
| 34 | Open dashboard signed out | Login prompt shown |
| 35 | Logout | Session ends |
| 36 | Open at 390px viewport | Layout remains usable |
| 37 | Open production URL privately | Public pages load |
| 38 | Read another user's requests | RLS blocks unauthorized read |
| 39 | Email alert test | Email received after provider configured |
| 40 | Donor API test | Donor rows returned from Supabase |

Do not mark these planned cases as passed until actually executed against the live configured site. Sample donors are fictional and LifeLink is not an emergency medical service.
