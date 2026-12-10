# Golden cases for ita-registered-plans

Fixed on 2026-12-10, before any rule was drafted, from the official XML
(I-3.3, laws-lois-xml at 855cdfc). The draft is judged against these.

## Golden provisions

G1. s. 204.1(2.1), tax on the cumulative excess amount (RRSP).
- Kind: duty. Actor: an individual.
- Conditions: at the end of a month after December 1990; the individual
  has a cumulative excess amount in respect of registered retirement
  savings plans.
- Formula: 1% of the cumulative excess amount (typed: rate 1/100).
- Override edges on this provision: none. The waiver in s. 204.1(4)
  carries the edges ("would, but for this subsection, be required to pay
  a tax under subsection 204.1(1) or 204.1(2.1)"): two exception edges,
  targets 204.1(1) and 204.1(2.1), sitting on 204.1(4).

G2. s. 204.2(1.1), cumulative excess amount.
- Kind: definition (a computed amount).
- Formula: the excess of undeducted RRSP premiums over A + B + R + C + D + E.
  C is $2,000 where the individual attained 18 in a preceding taxation
  year, and nil otherwise. E applies only where the individual attained
  18 before 1995.
- Override edges: none.
- Links: undeducted RRSP premiums (204.2(1.2)), unused RRSP deduction
  room and earned income (146(1)), group plan amount (204.2(1.3)),
  transitional amount (204.2(1.5)).

G3. s. 207.02, tax on excess TFSA amount.
- Kind: duty. Actor: an individual.
- Conditions: at any time in a calendar month the individual has an
  excess TFSA amount.
- Formula: 1% of the highest such amount in that month.
- Override edges: none on the provision. Section 207.06(1) (waiver) is
  where a waiver edge would sit.

G4. s. 146.6(5), FHSA deduction.
- Kind: permission. Actor: a taxpayer.
- Formula: an amount not exceeding the lesser of (a) A - B, where A is
  the total of the annual FHSA limits for the year and each preceding
  year and B is the total deducted under the subsection for preceding
  years, and (b) the amount by which $40,000 exceeds the total of B and
  the net RRSP-to-FHSA transfer amount at the end of the year.
- Override edges: none expected in the subsection's own words.

G5. s. 146.6(6), FHSA withdrawals included in income.
- Conditions carry three carve-outs written in the provision: a
  qualifying withdrawal; a designated amount as defined in s. 207.01(1);
  an amount otherwise included in computing the taxpayer's income.
- Override edges: none (the carve-outs are conditions, not edges).

G6. s. 146.6(1) "annual FHSA limit".
- Kind: definition. One rule for the term.
- Statement: the least of the paragraph (a) formula A + B - C, the
  paragraph (b) formula $8,000 + D - (E - F), and nil in the years after
  the maximum participation period has ended or the taxpayer has died.
- Links: FHSA carryforward, maximum participation period, net
  RRSP-to-FHSA transfer amount, qualifying withdrawal.

G7. s. 146.2(3), TFSA conditions yield to the security-for-loan rule.
- Override edge on 146.2(3): the conditions in paragraphs (2)(a), (b)
  and (e) "do not apply to the extent that they are inconsistent with
  subsection (4)". Kind exception (or subjectTo), target 146.2(4),
  resolved inside the block.

## Worked fact patterns (computed by hand from the text)

FP1. RRSP over-contribution, s. 204.2(1.1) then s. 204.1(2.1).
Undeducted RRSP premiums 30,000. A = 10,000, B = 15,000, R = 0,
C = 2,000 (attained 18 in a preceding year), D = 0, E = 0.
Paragraph (b) total = 27,000. Cumulative excess = 30,000 - 27,000 = 3,000.
Tax for the month = 1% of 3,000 = 30.

FP2. Same room, undeducted premiums 20,000.
20,000 does not exceed 27,000, so the cumulative excess is nil ("the
amount, if any"). Tax for the month = 0.

FP3. Excess TFSA amount, s. 207.02. Highest excess in the month 4,500.
Tax = 1% of 4,500 = 45.

FP4. FHSA deduction, s. 146.6(5). A = 16,000, B = 8,000, net
RRSP-to-FHSA transfer amount 0. (a) = 8,000. (b) = 40,000 - 8,000 =
32,000. Maximum deduction = 8,000.

FP5. FHSA deduction near the lifetime cap. A = 48,000, B = 36,000, net
transfer 2,000. (a) = 12,000. (b) = 40,000 - 38,000 = 2,000.
Maximum deduction = 2,000.

FP6. Excess FHSA amount, s. 207.021. Highest excess in the month 1,250.
Tax = 1% of 1,250 = 12.50.
