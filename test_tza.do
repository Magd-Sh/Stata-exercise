



drop if hh_g03_1 == 8

gen health_sat = .
replace health_sat = 3 if inlist(hh_g03_1, 1, 2, 3)
replace health_sat = 2 if hh_g03_1 == 4
replace health_sat = 1 if inlist(hh_g03_1, 5, 6, 7)
replace health_sat = . if hh_g03_1 == .

label variable health_sat "health perception"




gen hh_c12_reduced = .
replace hh_c12_reduced = 1 if inlist(hh_c12, 1,2)
replace hh_c12_reduced = 2 if inlist(hh_c12, 5,7)
replace hh_c12_reduced = . if hh_c12 == . 

gen school_owner = .
replace school_owner = 1 if hh_c12_reduced == 1
replace school_owner = 0 if hh_c12_reduced == 2
replace school_owner = . if hh_c12_reduced == . 

label variable school_owner "school ownership" 
label define school_owner_label 0 "private" 1 "gov"
label values school_owner school_owner_label 





gen hh_c07_reduced = .
replace hh_c07_reduced = 1 if inlist(hh_c07, 1)   // Pre-Primary
replace hh_c07_reduced = 2 if inlist(hh_c07, 2)   // Adult Education
replace hh_c07_reduced = 3 if inrange(hh_c07, 11, 18)   // Primary Education (D1 - D8)
replace hh_c07_reduced = 4 if inrange(hh_c07, 19, 20)   // Pre-Secondary (PREFORM 1, MS+COURSE)
replace hh_c07_reduced = 5 if inrange(hh_c07, 21, 24)   // Secondary Education (F1 - F4)
replace hh_c07_reduced = 6 if inrange(hh_c07, 25, 32)   // Post-Secondary ('O'+COURSE, F6)
replace hh_c07_reduced = 7 if inrange(hh_c07, 33, 34)   // Tertiary Education ('A'+COURSE, DIPLOMA)
replace hh_c07_reduced = 8 if inrange(hh_c07, 43, 45)   // University Education (U3 - U5+)

label define edu_level 1 "Pre-Primary" 2 "Adult Education" 3 "Primary Education" 4 "Pre-Secondary" 5 "Secondary Education" 6 "Post-Secondary" 7 "Tertiary Education" 8 "University Education"
label values hh_c07_reduced edu_level

rename hh_c07_reduced degree1
label variable degree1 "school attainment"





rename hh_c04 age 
label variable age "age started school"





gen mother_edu = .
replace mother_edu = 1 if inlist(hh_b17, 1,8)
replace mother_edu = 2 if inlist(hh_b17, 2,3)
replace mother_edu = 3 if inlist(hh_b17, 4,5)
replace mother_edu = 4 if inlist(hh_b17, 6,7)
replace mother_edu = . if hh_b17 == . 

label variable mother_edu "mother's education"

gen father_edu = .
replace father_edu = 1 if inlist(hh_b14, 1,8)
replace father_edu = 2 if inlist(hh_b14, 2,3)
replace father_edu = 3 if inlist(hh_b14, 4,5)
replace father_edu = 4 if inlist(hh_b14, 6,7)
replace father_edu = . if hh_b14 == . 

label variable father_edu "father's education"





gen rural = .
replace rural = 1 if sdd_rural == 1
replace rural = 0 if sdd_rural == 2

label define rural_label 0 "Urban" 1 "Rural"
label values rural rural_label
label variable rural "rural dummy"





gen gender = .
replace gender = 0 if hh_b02 == 1
replace gender = 1 if hh_b02 == 2

label define gender_label 0 "Male" 1 "Female"
label values gender gender_label





