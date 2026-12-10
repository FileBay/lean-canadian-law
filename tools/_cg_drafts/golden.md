# Golden cases for ita-capital-gains

Fixed on 2026-12-10, before any rule was drafted, from the official XML
(I-3.3, laws-lois-xml at 855cdfc). The draft is judged against these.
Amounts are exact; the Act states no rounding rule for these
computations, so none is applied.

## Golden provisions

G1. s. 38(b), allowable capital loss.
- Kind: definition (a computed amount). Actor: the Act.
- Formula: 1/2 of the taxpayer's capital loss for the year from the
  disposition of the property (typed: rate 1/2).
- Override edges: none on the paragraph.
- Links: capital loss (s. 39(1)(b)).

G2. s. 40(2)(b), principal residence: the gain is A - (A x B/C) - D.
- Kind: definition (a computed amount). Actor: an individual.
- Conditions: the taxpayer is an individual; the property was the
  taxpayer's principal residence at any time after the acquisition date
  (the later of December 31, 1971 and the day last acquired).
- Formula: A - (A x B/C) - D. B is one plus the designated resident
  years when the taxpayer was resident in Canada in the year that
  includes the acquisition date (the "plus one"), otherwise the
  designated resident years; C is the years of ownership ending after
  the acquisition date; D is the 1994 election amount (zero in any other
  case). The text has no "if any"; s. 257 deems a negative formula
  amount nil, so the encoded formula is floored at zero and names s. 257.
  B/C is a ratio of two counts: the expression type has no division by a
  variable, so the environment supplies B/C as one exact amount (B over
  C), which the Amount type carries exactly.
- Override edges: "Notwithstanding subsection 40(1)" in the s. 40(2)
  chapeau, notwithstanding edge to 40(1)(a).
- Links: principal residence (s. 54).

G3. s. 40(1)(a), gain, with the reserve cap of s. 40(1)(a)(iii).
- Kind: definition. Formula (disposition in the year): the excess of
  [the excess of proceeds of disposition over ACB plus outlays and
  expenses] over the reserve claimed. Reserve cap: the lesser of a
  reasonable reserve and 1/5 of the 40(1)(a)(i) amount times the excess
  of 4 over the number of preceding taxation years ending after the
  disposition.
- Override edges: "Except as otherwise expressly provided in this Part"
  (exception, target this Part, unencoded); "subject to subsections
  (1.1) to (1.4)" on the reserve (subjectTo, target 40(1.1) resolved;
  (1.2) to (1.4) not encoded).
- Links: proceeds of disposition, adjusted cost base (s. 54).

G4. s. 46(1), personal-use property $1,000 floor.
- Two deeming rules: ACB deemed the greater of $1,000 and the ACB
  otherwise determined; proceeds deemed the greater of $1,000 and the
  proceeds otherwise determined. Two deeming edges, one per rule.
- Links: personal-use property (s. 54), excluded property (s. 46(5)).

G5. s. 54 "principal residence".
- Kind: definition. One rule for the term. A housing unit, leasehold
  interest or co-op share owned in the year, ordinarily inhabited by the
  taxpayer, spouse/partner, former spouse/partner or child (individuals),
  designated in prescribed form, one designation per family unit per
  year after 1981; the subjacent land and up to 1/2 hectare of
  contiguous land is deemed included (excess deemed not to contribute
  unless shown necessary).
- Override edges: "subject to section 54.1" (subjectTo, target 54.1(1),
  resolved); the deeming in para. (e) (land deemed included; excess
  deemed not to contribute: two deemings) and para. (f) (trust
  designation deemed made by each specified beneficiary).

## Worked fact patterns (computed by hand from the text)

FP1. Principal residence, part of the ownership period designated.
Proceeds 800,000; ACB 480,000; outlays and expenses 20,000; no reserve.
s. 40(1)(a)(i): 800,000 - (480,000 + 20,000) = 300,000 = A.
Owned 10 taxation years ending after the acquisition date (C = 10);
designated for 6 of them while resident; resident in the acquisition
year, so B = 1 + 6 = 7. D = 0.
Gain = 300,000 - 300,000 x 7/10 - 0 = 300,000 - 210,000 = 90,000.
Taxable capital gain (pilot s. 38(a), 1/2): 45,000.

FP2. Principal residence, every year designated (the plus one).
A = 300,000, C = 10, B = 1 + 10 = 11, D = 0.
A - A x 11/10 = 300,000 - 330,000 = -30,000; s. 257 deems it nil.
Gain = 0.

FP3. Reserve in the year of sale, s. 40(1)(a).
Proceeds 500,000, of which 400,000 payable after the end of the year;
ACB 200,000; no outlays. 40(1)(a)(i) amount = 300,000.
(C) reasonable reserve: 300,000 x 400,000/500,000 = 240,000.
(D) 1/5 x 300,000 x (4 - 0) = 240,000. Cap = 240,000.
Claiming the full cap, gain for the year = 300,000 - 240,000 = 60,000.
Second year after the sale (1 preceding year ending after the
disposition): (D) = 1/5 x 300,000 x 3 = 180,000; if the reasonable
reserve is still 240,000, the cap is 180,000.

FP4. Personal-use property, s. 46(1) then s. 40(1)(a).
(a) Cost 600, sold for 900: ACB deemed 1,000, proceeds deemed 1,000,
gain = 0.
(b) Cost 500, sold for 1,500: ACB deemed 1,000, proceeds 1,500,
gain = 500.

FP5. Allowable capital loss and allowable business investment loss.
Capital loss 10,000: allowable capital loss = 5,000 (s. 38(b)).
Business investment loss 8,000: ABIL = 4,000 (s. 38(c)).

FP6. Listed personal property, s. 41.
LPP gains 5,000; LPP losses 2,000: (2)(a) amount = 3,000. Carried
LPP losses claimed 4,000, but (2)(b)(iii) limits the deduction to the
(2)(a) amount: deduction 3,000, net gain 0, taxable net gain 0.
Without a carryover claim: net gain 3,000, taxable net gain 1,500.

FP7. Foreign currency, individual, s. 39(1.1).
Particular gains 1,000, particular losses 300: deemed capital gain
A - (B + C) = 1,000 - (300 + 200) = 500; deemed capital loss
D - (E + F) = 300 - (1,000 + 200) < 0, nil by s. 257.

## Added after drafting (not part of the set fixed before drafting)

The boundary generator cannot discriminate the literals of these two
formulas (see the boundary note), so two hand-computed checks were added.

FP8. Farm land including a principal residence, s. 40(2)(c)(ii) election.
Gain on the whole land 50,000; 10 designated resident years.
50,000 - (1,000 + 10 x 1,000) = 39,000.

FP9. Reserve on a transfer to a child, s. 40(1.1).
Reasonable reserve 300,000; 40(1)(a)(i) amount 300,000; 4 preceding
years ending after the disposition. 1/10 x 300,000 x (9 - 4) = 150,000;
the lesser of 300,000 and 150,000 is 150,000. (Under the general rule
the cap would be 1/5 x 300,000 x 0 = 0.)
