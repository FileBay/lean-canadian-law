# Definition closure for ita-capital-gains

Counted on 2026-12-10, before any rule was drafted, from the official
XML (I-3.3, laws-lois-xml at 855cdfc). Scope of this pass (the encoded
subset): ss. 38 (paragraphs (a.1) to (c), plus a typed-formula extension
of the pilot's 38(a)), 39(1) and 39(1.1), 40(1), 40(1.1), 40(2)(a), (b),
(c) and (g), 41, 46(1) and 46(5), 54 (the definitions the subset uses),
54.1, and s. 257 (the negative-amounts rule the typed formulas rely on).

Every defined term the encoded provisions use, where it is defined, and
its status. "Encoded" means a definition rule in this block's slice;
"pilot" means a rule in Rules/IncomeTaxAct.lean; "gap" means used and
not encoded (named in the block's record).

## Encoded in this block (22 closure rules: 21 terms, plus s. 257)

| Term | Defined in | Rule id |
|---|---|---|
| disposition | 248(1) | ITA-248-DISP |
| property | 248(1) | ITA-248-PROP |
| capital gain (cross-reference to s. 39) | 248(1) | ITA-248-CG |
| capital loss (cross-reference to s. 39; added in the fix cycle) | 248(1) | ITA-248-CL |
| allowable capital loss (cross-reference to s. 38) | 248(1) | ITA-248-ACL |
| allowable business investment loss (cross-reference to s. 38) | 248(1) | ITA-248-ABIL |
| adjusted cost base (cross-reference to s. 54) | 248(1) | ITA-248-ACB |
| capital property (cross-reference to s. 54) | 248(1) | ITA-248-CP |
| listed personal property (cross-reference to s. 54) | 248(1) | ITA-248-LPP |
| personal-use property (cross-reference to s. 54) | 248(1) | ITA-248-PUP |
| taxable net gain from dispositions of LPP (cross-reference to s. 41) | 248(1) | ITA-248-TNG |
| adjusted cost base | 54 | ITA-54-ACB |
| capital property | 54 | ITA-54-CP |
| listed personal property | 54 | ITA-54-LPP |
| personal-use property | 54 | ITA-54-PUP |
| principal residence | 54 | ITA-54-PR |
| proceeds of disposition | 54 | ITA-54-POD |
| superficial loss | 54 | ITA-54-SL |
| property (for s. 54.1) | 54.1(2) | ITA-54.1-2 |
| listed-personal-property loss | 41(3) | ITA-41-3 |
| excluded property (for s. 46) | 46(5) | ITA-46-5 |
| negative formula amounts deemed nil | 257 | ITA-257 |

The computed amounts defined by the operative paragraphs themselves
(capital gain, capital loss and business investment loss in s. 39(1);
taxable capital gain, allowable capital loss and allowable business
investment loss in s. 38; gain and loss in s. 40(1); net gain and
taxable net gain in s. 41) are encoded as the operative rules, kind
definition, in this block, except s. 38(a), which is pilot-ita's.

## Encoded in pilot-ita (relied on, not re-encoded)

| Term | Defined in | Pilot rule |
|---|---|---|
| taxpayer | 248(1) | ITA-248-TP |
| taxable capital gain | 248(1) -> 38 | ITA-248-TCG, ITA-38-A |

defLinks cannot cross slices (the kernel's defLinksResolve is per
slice), so rules that use these two terms name the pilot rule in their
statement instead of a defLink.

## Gaps: used by the encoded provisions, not encoded (named)

| Term | Defined in | Used by |
|---|---|---|
| taxation year | 249(1) | every rule |
| depreciable property | 13(21) via 248(1) | 39(1)(b), 54 ACB, 54 CP |
| capital cost | s. 13 (undefined term, computed under s. 13) | 54 ACB (a) |
| cost (adjustments to cost) | s. 53 (not encoded) | 54 ACB (b), 38(a.3) |
| small business corporation | 248(1) | 39(1)(c) |
| Canadian-controlled private corporation | 125(7) via 248(1) | 39(1)(c) |
| arm's length | 251 | 39(1)(c), 46(3), 46(5) |
| affiliated person | 251.1 | 54 superficial loss |
| qualified donee | 149.1(1) via 248(1) | 38(a.1), 38(a.2) |
| designated stock exchange | 248(1) / 262 | 38(a.1) |
| mutual fund corporation / mutual fund trust | 131(8) / 132(6) | 38(a.1) |
| prescribed debt obligation / prescribed (form, manner, interest) | 248(1) "prescribed"; Regulations | 38(a.1), 38(a.3), 40(1)(a)(iii), 40(2)(c), 54 PR (c) |
| Canadian resource property / foreign resource property | 66(15) via 248(1) | 39(1)(a), 39(1)(b) |
| timber resource property | 13(21) via 248(1) | 39(1)(a) |
| qualifying environmental trust | 211.6(1) via 248(1) | 39(1)(a) |
| insurance policy, life insurance policy | 138(12), 248(1) | 39(1)(a) |
| personal trust | 248(1) | 54 PR |
| excluded property (for the foreign affiliate surplus computations; added after the second reading) | 95(1) | 40(2)(g) |
| spouse, common-law partner, former spouse or common-law partner | 248(1), 252(3) | 54 PR, 40(2)(b) |
| child | 252(1) | 54 PR, 40(1.1) |
| specified beneficiary | 54 PR (c.1)(ii) (an in-definition label) | 54 PR |
| qualifying individual | 54 PR (g) (an in-definition label) | 54 PR |
| qualified disability trust, electing beneficiary | 122(3) | 54 PR (c.1)(iii.1) |
| settlor | 108(1) | 54 PR (c.1)(iii.1) |
| housing unit, co-operative housing corporation | undefined in the Act (ordinary meaning) | 54 PR, 54.1 |
| resident in Canada | s. 250 extends; otherwise undefined | 40(2)(a), 40(2)(b) |
| acquisition date | 40(2)(b) (an in-section label) | 40(2)(b), 40(2)(c) |
| farming / farming business | 248(1) "farming" | 40(1.1), 40(2)(c) |
| family farm or fishing corporation / partnership | 70(10) | 40(1.1) |
| qualified small business corporation share | 110.6(1) | 40(1.1) |
| qualifying business transfer, qualifying cooperative conversion | 248(1) | 40(1.3), 40(1.4) (not encoded) |
| majority-interest partner | 248(1) | 40(2)(a)(iii) |
| control (directly or indirectly in any manner whatever) | 256(5.1) | 40(2)(a)(ii) |
| FHSA, TFSA, RRSP, RRIF, RDSP, DPSP, employees profit sharing plan | 248(1), 146 family | 40(2)(g)(iv) |
| flow-through entity | 39.1(1) | 54 ACB (c) |
| non-qualifying security, excepted gift | 118.1(18), 118.1(19) | 40(1.01) (not encoded) |
| total charitable / cultural / ecological gifts | 118.1(1) | 46(1), 46(5), 38(a.2) |
| fair market value | undefined (ordinary meaning) | 46(3), 40(2)(b) D |
| exemption threshold, flow-through share class of property, fresh-start date, specified property | 54 | not used by the encoded subset (provisions outside it) |

Closure size: 61 entries counted for the encoded subset (59 before
the second reading). 21 terms are encoded in this block (plus the
s. 257 rule), 2 are relied on from pilot-ita, and 38 gap rows are
named above (several rows group related
terms). The last row (the s. 54 flow-through and specified-property
definitions) is listed for completeness and is not counted: no encoded
provision uses those terms.

## After the second reading (2026-12-10)

The second reading (verdict_01.json, "missing") named terms that
encoded rules use without a rule. Their status here:

| Term | Defined in | Used by | Status |
|---|---|---|---|
| capital loss (cross-reference to s. 39) | 248(1) | the Act at large | now encoded, ITA-248-CL, the twin of ITA-248-CG |
| small business corporation | 248(1) | 39(1)(c) | gap, already named above |
| qualified donee | 149.1(1) via 248(1) | 38(a.1), 38(a.2) | gap, already named above |
| majority-interest partner | 248(1) | 40(2)(a)(iii) | gap, already named above |
| personal trust | 248(1) | 54 PR | gap, already named above |
| excluded property | 95(1) | 40(2)(g) | gap, added above (it was not named before) |
| specified beneficiary | 54 PR (c.1)(ii), an in-definition label | 54 PR | gap, already named above |
| qualifying individual | 54 PR (g), an in-definition label | 54 PR | gap, already named above |
| taxable capital gain as s. 38 defines it | 38 / 248(1) | 38(a.3)(i) | relied on from pilot-ita (ITA-38-A, ITA-248-TCG); not linked, since defLinks cannot cross slices |

Provisions the reader listed as having no rule remain outside this
pass and are not encoded: s. 40(1.2), (1.3) and (1.4) (the read-as
reserve rules for intergenerational business transfers, employee
ownership trusts and worker cooperatives); s. 46(2), (3) and (4); the
other paragraphs of s. 40(2) ((d), (e.1) to (f), (h), (i)); and
s. 40(3) to (16). They stay in the block's remaining scope in the
registry entry.
