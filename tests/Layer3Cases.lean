import CaLaw.Lifts
import CaLaw.LiftTime
import CaLaw.Rules.Labour

open CaLaw.Lifts

-- Use a real generated record and synthetic dates. Day 12 is excluded.
private def employmentRule : DatedRule :=
  ⟨CaLaw.Rules.Labour.rule_CLC_230_1, .interval 10 12⟩

example : employmentRule.atDay 10 ClcTermination.applies
    { terminated := true, serviceMonths := 3 } = .evaluated true := by decide
example : employmentRule.atDay 11 ClcTermination.applies
    { terminated := true, serviceMonths := 2 } = .evaluated false := by decide
example : employmentRule.atDay 12 ClcTermination.applies
    { terminated := true, serviceMonths := 3 } = .unsupportedDay := by decide
example : employmentRule.atDay 11 EtaAdminGeneral.applies {} = .noGate := by decide
