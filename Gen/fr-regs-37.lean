-- Generated shard fr-regs-37 by tools/generate.py. Do not edit by hand.
import CaLaw.Basic
import CaLaw.Index

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace CaLaw.Gen

def instr_11495 : Instr := { chapter := "TR/89-231", title := "Décret fixant au 1er novembre 1989 la date d’entrée en vigueur du 4e supplément des Lois révisées du Canada (1985)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "R-7.7", 802), ("frontmatter", "R-7.7", 802)], defRefs := [] }
theorem instr_11495_internal : internalFaults instr_11495 = [] := by decide
theorem instr_11495_external : externalFaults chaptersFR instr_11495 = [] := by decide
theorem instr_11495_defrefs : defRefFaults instr_11495 = [] := by decide

def instr_11496 : Instr := { chapter := "TR/89-51", title := "Décret de remise accordé à Bridgestone", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "5", subs := ["p:a)", "p:b)", "p:c)", "p:d)"] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/89-51", 5621), ("body:1", "TR/89-51", 5621), ("body:3", "C-54.011", 262), ("body:4", "E-15", 335)], defRefs := [] }
theorem instr_11496_internal : internalFaults instr_11496 = [] := by decide
theorem instr_11496_external : externalFaults chaptersFR instr_11496 = [] := by decide
theorem instr_11496_defrefs : defRefFaults instr_11496 = [] := by decide

def instr_11497 : Instr := { chapter := "TR/89-98", title := "Décret désignant le ministre des Finances comme ministre chargé de l’application de ladite loi", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "A-10.1", 4)], defRefs := [] }
theorem instr_11497_internal : internalFaults instr_11497 = [] := by decide
theorem instr_11497_external : externalFaults chaptersFR instr_11497 = [] := by decide
theorem instr_11497_defrefs : defRefFaults instr_11497 = [] := by decide

def instr_11498 : Instr := { chapter := "TR/90-11", title := "Décret sur la renonciation à des terres réservées à la Couronne (Territoires du Nord-Ouest)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11498_internal : internalFaults instr_11498 = [] := by decide
theorem instr_11498_external : externalFaults chaptersFR instr_11498 = [] := by decide
theorem instr_11498_defrefs : defRefFaults instr_11498 = [] := by decide

def instr_11499 : Instr := { chapter := "TR/90-111", title := "Décret mettant en activité de service des membres des Forces canadiennes (Péninsule arabique)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "N-5", 664), ("frontmatter", "N-5", 664)], defRefs := [] }
theorem instr_11499_internal : internalFaults instr_11499 = [] := by decide
theorem instr_11499_external : externalFaults chaptersFR instr_11499 = [] := by decide
theorem instr_11499_defrefs : defRefFaults instr_11499 = [] := by decide

def instr_11500 : Instr := { chapter := "TR/90-114", title := "Décret sur la renonciation à des terres réservées à la Couronne (Fleuve Mackenzie, T.N.-O)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11500_internal : internalFaults instr_11500 = [] := by decide
theorem instr_11500_external : externalFaults chaptersFR instr_11500 = [] := by decide
theorem instr_11500_defrefs : defRefFaults instr_11500 = [] := by decide

def instr_11501 : Instr := { chapter := "TR/90-115", title := "Décret sur la renonciation à des terres réservées à la Couronne (Baie de Tuktoyaktuk, T.N.-O)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11501_internal : internalFaults instr_11501 = [] := by decide
theorem instr_11501_external : externalFaults chaptersFR instr_11501 = [] := by decide
theorem instr_11501_defrefs : defRefFaults instr_11501 = [] := by decide

def instr_11502 : Instr := { chapter := "TR/90-116", title := "Décret de 1989 sur la remise de l’impôt sur les allocations familiales du Québec", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:Act"] }, { ctx := "body", label := "3", subs := ["p:a)", "cont:", "p:b)"] }], defs := ["Act"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/90-116", 5627), ("body:1", "TR/90-116", 5627), ("body:2", "I-3.3", 505), ("body:3", "", 5874), ("body:3", "", 5874)], defRefs := [] }
theorem instr_11502_internal : internalFaults instr_11502 = [] := by decide
theorem instr_11502_external : externalFaults chaptersFR instr_11502 = [("body:3", ""), ("body:3", "")] := by decide
theorem instr_11502_defrefs : defRefFaults instr_11502 = [] := by decide

def instr_11503 : Instr := { chapter := "TR/90-117", title := "Décret de remise concernant le financement de Télésat Canada", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:Protocol", "def:credit agreement", "def:financing entities", "p:a)", "p:b)", "def:lenders", "p:a)", "p:b)", "p:c)", "def:Telesat Canada"] }, { ctx := "body", label := "3", subs := ["p:a)", "cont:", "p:b)"] }], defs := ["Protocol", "credit agreement", "financing entities", "lenders", "Telesat Canada"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/90-117", 5628), ("body:1", "TR/90-117", 5628), ("body:2", "gazette", 5874), ("body:2", "", 5874), ("body:3", "I-3.3", 505), ("body:3", "I-3.3", 505)], defRefs := [] }
theorem instr_11503_internal : internalFaults instr_11503 = [] := by decide
theorem instr_11503_external : externalFaults chaptersFR instr_11503 = [("body:2", "gazette"), ("body:2", "")] := by decide
theorem instr_11503_defrefs : defRefFaults instr_11503 = [] := by decide

def instr_11504 : Instr := { chapter := "TR/90-118", title := "Décret de remise visant la Spruce Falls", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:Water Power Lease Agreement", "def:Power Rights Agreement", "def:Act", "def:Spruce Falls"] }, { ctx := "body", label := "3", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "4", subs := ["p:a)", "p:b)", "sp:(i)", "sp:(ii)", "p:c)"] }], defs := ["Water Power Lease Agreement", "Power Rights Agreement", "Act", "Spruce Falls"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/90-118", 5629), ("body:1", "TR/90-118", 5629), ("body:2", "I-3.3", 505), ("body:4", "C.R.C., ch. 945", 1512)], defRefs := [] }
theorem instr_11504_internal : internalFaults instr_11504 = [] := by decide
theorem instr_11504_external : externalFaults chaptersFR instr_11504 = [] := by decide
theorem instr_11504_defrefs : defRefFaults instr_11504 = [] := by decide

def instr_11505 : Instr := { chapter := "TR/90-15", title := "Décret mettant en activité de service des membres des Forces canadiennes (ONUCA-Amérique centrale)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "N-5", 664), ("frontmatter", "N-5", 664)], defRefs := [] }
theorem instr_11505_internal : internalFaults instr_11505 = [] := by decide
theorem instr_11505_external : externalFaults chaptersFR instr_11505 = [] := by decide
theorem instr_11505_defrefs : defRefFaults instr_11505 = [] := by decide

def instr_11506 : Instr := { chapter := "TR/90-153", title := "Décret autorisant le premier ministre à prescrire des droits (Autorité héraldique du Canada)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11506_internal : internalFaults instr_11506 = [] := by decide
theorem instr_11506_external : externalFaults chaptersFR instr_11506 = [] := by decide
theorem instr_11506_defrefs : defRefFaults instr_11506 = [] := by decide

def instr_11507 : Instr := { chapter := "TR/90-155", title := "Normes sur les ensembles de mesurage avec CAT électronique", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["ss:(1)", "def:ATC", "def:metering assembly", "def:VCF", "def:reference pressure", "p:a)", "sp:(i)", "sp:(ii)", "p:b)", "def:Regulations", "ss:(2)"] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "6", subs := [] }, { ctx := "body", label := "7", subs := [] }, { ctx := "body", label := "8", subs := [] }, { ctx := "body", label := "9", subs := [] }, { ctx := "body", label := "10", subs := [] }, { ctx := "body", label := "11", subs := [] }, { ctx := "body", label := "12", subs := [] }, { ctx := "body", label := "13", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "p:e)"] }, { ctx := "body", label := "14", subs := [] }, { ctx := "body", label := "15", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "16", subs := [] }, { ctx := "body", label := "17", subs := [] }, { ctx := "body", label := "18", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "19", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)"] }, { ctx := "body", label := "20", subs := [] }, { ctx := "body", label := "21", subs := [] }, { ctx := "body", label := "22", subs := [] }, { ctx := "body", label := "23", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "24", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "25", subs := [] }, { ctx := "body", label := "26", subs := [] }, { ctx := "body", label := "27", subs := [] }, { ctx := "body", label := "28", subs := [] }], defs := ["ATC", "metering assembly", "VCF", "reference pressure", "Regulations"], internalRefs := [], externalRefs := [("frontmatter", "W-6", 950), ("frontmatter", "C.R.C., ch. 1605", 1228), ("frontmatter", "", 5874), ("frontmatter", "gazette", 5874), ("frontmatter", "W-6", 950), ("frontmatter", "C.R.C., ch. 1605", 1228), ("frontmatter", "TR/90-155", 5632), ("frontmatter", "gazette", 5874), ("body:1", "TR/90-155", 5632), ("body:2", "C.R.C., ch. 1605", 1228), ("body:14", "", 5874), ("body:21", "", 5874), ("body:22", "", 5874)], defRefs := [] }
theorem instr_11507_internal : internalFaults instr_11507 = [] := by decide
theorem instr_11507_external : externalFaults chaptersFR instr_11507 = [("frontmatter", ""), ("frontmatter", "gazette"), ("frontmatter", "gazette"), ("body:14", ""), ("body:21", ""), ("body:22", "")] := by decide
theorem instr_11507_defrefs : defRefFaults instr_11507 = [] := by decide

def instr_11508 : Instr := { chapter := "TR/90-156", title := "Normes sur les enregistreurs électroniques et les dispositifs auxiliaires des ensembles de mesurage de liquides", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["ss:(1)", "def:register", "def:non-resettable register", "def:metering assembly", "def:registration", "def:metering installation", "def:Regulations", "ss:(2)"] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := [] }, { ctx := "body", label := "6", subs := [] }, { ctx := "body", label := "7", subs := [] }, { ctx := "body", label := "8", subs := [] }, { ctx := "body", label := "9", subs := ["p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "10", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "11", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "12", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)"] }, { ctx := "body", label := "13", subs := [] }, { ctx := "body", label := "14", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "15", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "16", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "17", subs := [] }, { ctx := "body", label := "18", subs := [] }, { ctx := "body", label := "19", subs := [] }, { ctx := "body", label := "20", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "p:e)"] }, { ctx := "body", label := "21", subs := [] }, { ctx := "body", label := "22", subs := [] }, { ctx := "body", label := "23", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "24", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "25", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "26", subs := [] }, { ctx := "body", label := "27", subs := ["p:a)", "p:b)", "p:c)", "p:d)"] }, { ctx := "body", label := "28", subs := [] }, { ctx := "body", label := "29", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "30", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "31", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "32", subs := [] }, { ctx := "body", label := "33", subs := [] }, { ctx := "body", label := "34", subs := [] }, { ctx := "body", label := "35", subs := [] }, { ctx := "body", label := "36", subs := [] }, { ctx := "body", label := "37", subs := [] }, { ctx := "body", label := "38", subs := [] }], defs := ["register", "non-resettable register", "metering assembly", "registration", "metering installation", "Regulations"], internalRefs := [], externalRefs := [("frontmatter", "W-6", 950), ("frontmatter", "C.R.C., ch. 1605", 1228), ("frontmatter", "TR/90-156", 5633), ("frontmatter", "gazette", 5874), ("frontmatter", "W-6", 950), ("frontmatter", "C.R.C., ch. 1605", 1228), ("frontmatter", "TR/90-156", 5633), ("frontmatter", "gazette", 5874), ("body:1", "TR/90-156", 5633), ("body:2", "C.R.C., ch. 1605", 1228)], defRefs := [] }
theorem instr_11508_internal : internalFaults instr_11508 = [] := by decide
theorem instr_11508_external : externalFaults chaptersFR instr_11508 = [("frontmatter", "gazette"), ("frontmatter", "gazette")] := by decide
theorem instr_11508_defrefs : defRefFaults instr_11508 = [] := by decide

def instr_11509 : Instr := { chapter := "TR/90-163", title := "Décret de remise visant Soquip Alberta Inc. (Loi de l’impôt sur les revenus pétroliers)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:net tax", "p:a)", "p:b)", "def:Act", "def:Corporation"] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := [] }], defs := ["net tax", "Act", "Corporation"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/90-163", 5634), ("body:1", "TR/90-163", 5634), ("body:2", "P-12", 695)], defRefs := [] }
theorem instr_11509_internal : internalFaults instr_11509 = [] := by decide
theorem instr_11509_external : externalFaults chaptersFR instr_11509 = [] := by decide
theorem instr_11509_defrefs : defRefFaults instr_11509 = [] := by decide

def instr_11510 : Instr := { chapter := "TR/90-29", title := "Décret chargeant le ministre de l’Industrie, des Sciences et de la Technologie de l’application de la Loi", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "S-10.9", 819)], defRefs := [] }
theorem instr_11510_internal : internalFaults instr_11510 = [] := by decide
theorem instr_11510_external : externalFaults chaptersFR instr_11510 = [] := by decide
theorem instr_11510_defrefs : defRefFaults instr_11510 = [] := by decide

def instr_11511 : Instr := { chapter := "TR/90-33", title := "Décret chargeant le ministre de l’Industrie, des Sciences et de la Technologie de l’application de la Loi", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "A-3", 32), ("frontmatter", "A-3", 32), ("frontmatter", "gazette", 5874)], defRefs := [] }
theorem instr_11511_internal : internalFaults instr_11511 = [] := by decide
theorem instr_11511_external : externalFaults chaptersFR instr_11511 = [("frontmatter", "gazette")] := by decide
theorem instr_11511_defrefs : defRefFaults instr_11511 = [] := by decide

def instr_11512 : Instr := { chapter := "TR/90-39", title := "Décret chargeant le ministre de l’Industrie, des Sciences et de la Technologie comme ministre aux fins de la Loi sur la statistique et aux fins de la Loi sur la gestion des finances publiques à l’égard de Statistique Canada", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "S-19", 842), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11512_internal : internalFaults instr_11512 = [] := by decide
theorem instr_11512_external : externalFaults chaptersFR instr_11512 = [] := by decide
theorem instr_11512_defrefs : defRefFaults instr_11512 = [] := by decide

def instr_11513 : Instr := { chapter := "TR/90-52", title := "Proclamation avisant l’entrée en vigueur le 1er octobre 1989 de l’Accord réciproque sur la sécurité sociale entre le Canada et l’Islande", sections := [{ ctx := "body", label := "« 41.", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "« 42.", subs := ["ss:(1)", "ss:(2)"] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("body:« 41.", "gazette", 5874), ("frontmatter", "", 5874), ("frontmatter", "gazette", 5874), ("frontmatter", "gazette", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688)], defRefs := [] }
theorem instr_11513_internal : internalFaults instr_11513 = [] := by decide
theorem instr_11513_external : externalFaults chaptersFR instr_11513 = [("body:« 41.", "gazette"), ("frontmatter", ""), ("frontmatter", "gazette"), ("frontmatter", "gazette"), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11513_defrefs : defRefFaults instr_11513 = [] := by decide

def instr_11514 : Instr := { chapter := "TR/90-73", title := "Proclamation avisant l’entrée en vigueur le 1er avril 1990 de l’Accord sur la sécurité sociale entre le Canada et le Luxembourg", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11514_internal : internalFaults instr_11514 = [] := by decide
theorem instr_11514_external : externalFaults chaptersFR instr_11514 = [] := by decide
theorem instr_11514_defrefs : defRefFaults instr_11514 = [] := by decide

def instr_11515 : Instr := { chapter := "TR/90-8", title := "Proclamation avisant l’entrée en vigueur le 1er septembre 1989 de l’Accord réciproque sur la sécurité sociale entre le Canada et l’Australie", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "gazette", 5874), ("frontmatter", "gazette", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11515_internal : internalFaults instr_11515 = [] := by decide
theorem instr_11515_external : externalFaults chaptersFR instr_11515 = [("frontmatter", "gazette"), ("frontmatter", "gazette"), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11515_defrefs : defRefFaults instr_11515 = [] := by decide

def instr_11516 : Instr := { chapter := "TR/90-89", title := "Décret déterminant la région de la capitale nationale comme étant le lieu du siège de certains musées", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "M-13.4", 581), ("frontmatter", "M-13.4", 581), ("frontmatter", "N-4", 663)], defRefs := [] }
theorem instr_11516_internal : internalFaults instr_11516 = [] := by decide
theorem instr_11516_external : externalFaults chaptersFR instr_11516 = [] := by decide
theorem instr_11516_defrefs : defRefFaults instr_11516 = [] := by decide

def instr_11517 : Instr := { chapter := "TR/90-95", title := "Décret sur les prestations pour bravoure", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "p:d)", "ss:(2)", "p:a)", "p:b)", "sp:(i)", "sp:(ii)"] }], defs := [], internalRefs := [], externalRefs := [], defRefs := [] }
theorem instr_11517_internal : internalFaults instr_11517 = [] := by decide
theorem instr_11517_external : externalFaults chaptersFR instr_11517 = [] := by decide
theorem instr_11517_defrefs : defRefFaults instr_11517 = [] := by decide

def instr_11518 : Instr := { chapter := "TR/91-10", title := "Décret de remise sur les produits de la pâque", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "2.1", subs := [] }, { ctx := "body", label := "3", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("body:1", "TR/91-10", 5643), ("body:2", "E-15", 335), ("body:3", "C-52.6", 259)], defRefs := [] }
theorem instr_11518_internal : internalFaults instr_11518 = [] := by decide
theorem instr_11518_external : externalFaults chaptersFR instr_11518 = [("frontmatter", "")] := by decide
theorem instr_11518_defrefs : defRefFaults instr_11518 = [] := by decide

def instr_11519 : Instr := { chapter := "TR/91-104", title := "Décret autorisant le secrétaire d’État à fixer des prix (prêts aux étudiants)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "S-23", 853)], defRefs := [] }
theorem instr_11519_internal : internalFaults instr_11519 = [] := by decide
theorem instr_11519_external : externalFaults chaptersFR instr_11519 = [] := by decide
theorem instr_11519_defrefs : defRefFaults instr_11519 = [] := by decide

def instr_11520 : Instr := { chapter := "TR/91-108", title := "Décret avisant que la Convention en matière d’impôts entre le Canada et le Grand-Duché de Luxembourg est entrée en vigueur le 8 juillet 1991", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "", 5874), ("frontmatter", "Z-02", 970)], defRefs := [] }
theorem instr_11520_internal : internalFaults instr_11520 = [] := by decide
theorem instr_11520_external : externalFaults chaptersFR instr_11520 = [("frontmatter", "")] := by decide
theorem instr_11520_defrefs : defRefFaults instr_11520 = [] := by decide

def instr_11521 : Instr := { chapter := "TR/91-11", title := "Décret de remise de 1990 relatif aux bases américaines établies à Terre-Neuve", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:duties", "def:supply", "def:real property", "def:Act", "def:Minister", "def:service"] }, { ctx := "body", label := "3", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "sp:(i)", "sp:(ii)", "sp:(iii)", "p:e)"] }, { ctx := "body", label := "4", subs := ["p:a)", "p:b)", "p:c)", "p:d)"] }], defs := ["duties", "supply", "real property", "Act", "Minister", "service"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("body:1", "TR/91-11", 5646), ("body:2", "C-52.6", 259), ("body:2", "E-15", 335), ("body:3", "E-14", 333), ("body:4", "C-52.6", 259)], defRefs := [] }
theorem instr_11521_internal : internalFaults instr_11521 = [] := by decide
theorem instr_11521_external : externalFaults chaptersFR instr_11521 = [("frontmatter", "")] := by decide
theorem instr_11521_defrefs : defRefFaults instr_11521 = [] := by decide

def instr_11522 : Instr := { chapter := "TR/91-110", title := "Normes sur les distributeurs de propane liquide", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["ss:(1)", "def:ATC", "def:propane dispenser", "def:supply tank", "ss:(2)"] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := [] }, { ctx := "body", label := "6", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "ss:(2)", "p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "7", subs := [] }, { ctx := "body", label := "8", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "9", subs := [] }, { ctx := "body", label := "10", subs := [] }, { ctx := "body", label := "11", subs := [] }, { ctx := "body", label := "12", subs := [] }, { ctx := "body", label := "13", subs := [] }], defs := ["ATC", "propane dispenser", "supply tank"], internalRefs := [], externalRefs := [("frontmatter", "W-6", 950), ("frontmatter", "W-6", 950), ("frontmatter", "C.R.C., ch. 1605", 1228), ("frontmatter", "TR/91-110", 5647), ("frontmatter", "gazette", 5874), ("frontmatter", "gazette", 5874), ("body:1", "TR/91-110", 5647), ("body:2", "C.R.C., ch. 1605", 1228), ("body:13", "W-6", 950)], defRefs := [] }
theorem instr_11522_internal : internalFaults instr_11522 = [] := by decide
theorem instr_11522_external : externalFaults chaptersFR instr_11522 = [("frontmatter", "gazette"), ("frontmatter", "gazette")] := by decide
theorem instr_11522_defrefs : defRefFaults instr_11522 = [] := by decide

def instr_11523 : Instr := { chapter := "TR/91-115", title := "Proclamation avisant l’entrée en vigueur le 1er octobre 1991 de l’Accord sur la sécurité sociale entre le Canada et les Pays-Bas", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688)], defRefs := [] }
theorem instr_11523_internal : internalFaults instr_11523 = [] := by decide
theorem instr_11523_external : externalFaults chaptersFR instr_11523 = [] := by decide
theorem instr_11523_defrefs : defRefFaults instr_11523 = [] := by decide

def instr_11524 : Instr := { chapter := "TR/91-124", title := "Proclamation avisant l’entrée en vigueur le 1er mai 1991 de l’Accord sur la sécurité sociale entre le Canada et la République de Chypre", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11524_internal : internalFaults instr_11524 = [] := by decide
theorem instr_11524_external : externalFaults chaptersFR instr_11524 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11524_defrefs : defRefFaults instr_11524 = [] := by decide

def instr_11525 : Instr := { chapter := "TR/91-13", title := "Décret de remise concernant la TPS accordée aux ministères fédéraux", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "E-15", 335)], defRefs := [] }
theorem instr_11525_internal : internalFaults instr_11525 = [] := by decide
theorem instr_11525_external : externalFaults chaptersFR instr_11525 = [] := by decide
theorem instr_11525_defrefs : defRefFaults instr_11525 = [] := by decide

def instr_11526 : Instr := { chapter := "TR/91-137", title := "Décret de remise visant des résidents de l’Inde", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:Agreement", "def:Act", "def:person"] }, { ctx := "body", label := "3", subs := ["p:a)", "cont:", "p:b)"] }], defs := ["Agreement", "Act", "person"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/91-137", 5651), ("body:1", "TR/91-137", 5651), ("body:2", "I-3.3", 505)], defRefs := [] }
theorem instr_11526_internal : internalFaults instr_11526 = [] := by decide
theorem instr_11526_external : externalFaults chaptersFR instr_11526 = [] := by decide
theorem instr_11526_defrefs : defRefFaults instr_11526 = [] := by decide

def instr_11527 : Instr := { chapter := "TR/91-146", title := "Décret mettant en activité de service des membres des Forces canadiennes (Sahara occidental)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "N-5", 664), ("frontmatter", "N-5", 664)], defRefs := [] }
theorem instr_11527_internal : internalFaults instr_11527 = [] := by decide
theorem instr_11527_external : externalFaults chaptersFR instr_11527 = [] := by decide
theorem instr_11527_defrefs : defRefFaults instr_11527 = [] := by decide

def instr_11528 : Instr := { chapter := "TR/91-153", title := "Décret de 1991 sur la remise de l’impôt sur les allocations familiales du Québec", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:Act"] }, { ctx := "body", label := "3", subs := ["p:a)", "sp:(i)", "cl:(A)", "cl:(B)", "sp:(ii)", "p:b)", "sp:(i)", "sp:(ii)"] }], defs := ["Act"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/91-153", 5653), ("body:1", "TR/91-153", 5653), ("body:2", "I-3.3", 505), ("body:3", "", 5874), ("body:3", "", 5874), ("body:3", "", 5874)], defRefs := [] }
theorem instr_11528_internal : internalFaults instr_11528 = [] := by decide
theorem instr_11528_external : externalFaults chaptersFR instr_11528 = [("body:3", ""), ("body:3", ""), ("body:3", "")] := by decide
theorem instr_11528_defrefs : defRefFaults instr_11528 = [] := by decide

def instr_11529 : Instr := { chapter := "TR/91-155", title := "Décret soustrayant certaines terres à l’aliénation (Mayo, T.Y.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "gazette", 5874), ("frontmatter", "T-7", 908), ("frontmatter", "C.R.C., ch. 1527", 1183), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "C-8.5", 296), ("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908), ("frontmatter", "C.R.C., ch. 1525", 1181)], defRefs := [] }
theorem instr_11529_internal : internalFaults instr_11529 = [] := by decide
theorem instr_11529_external : externalFaults chaptersFR instr_11529 = [("frontmatter", "gazette"), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11529_defrefs : defRefFaults instr_11529 = [] := by decide

def instr_11530 : Instr := { chapter := "TR/91-21", title := "Normes sur les ponts-bascules ferroviaires pour pesage en mouvement", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["ss:(1)", "def:wheel detector", "def:registration", "def:rollback", "def:Act", "def:double weighing", "def:in-motion weighing", "def:single weighing", "def:track scale", "def:dynamic adjustment", "def:stencilled tare", "def:actual tare", "ss:(2)"] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)"] }, { ctx := "body", label := "5", subs := [] }, { ctx := "body", label := "6", subs := [] }, { ctx := "body", label := "7", subs := [] }, { ctx := "body", label := "8", subs := [] }, { ctx := "body", label := "9", subs := [] }, { ctx := "body", label := "10", subs := [] }, { ctx := "body", label := "11", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "sp:(i)", "sp:(ii)", "sp:(iii)", "p:e)", "p:f)", "p:g)"] }, { ctx := "body", label := "12", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "13", subs := [] }, { ctx := "body", label := "14", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "15", subs := [] }, { ctx := "body", label := "16", subs := [] }, { ctx := "body", label := "17", subs := [] }, { ctx := "body", label := "18", subs := [] }, { ctx := "body", label := "19", subs := [] }, { ctx := "body", label := "20", subs := [] }, { ctx := "body", label := "21", subs := [] }, { ctx := "body", label := "22", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "23", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "24", subs := [] }, { ctx := "body", label := "25", subs := ["p:a)", "p:b)", "sp:(i)", "sp:(ii)", "sp:(iii)"] }, { ctx := "body", label := "26", subs := [] }, { ctx := "body", label := "27", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "28", subs := [] }, { ctx := "body", label := "29", subs := [] }, { ctx := "body", label := "30", subs := [] }, { ctx := "body", label := "31", subs := [] }, { ctx := "body", label := "32", subs := [] }, { ctx := "body", label := "33", subs := [] }], defs := ["wheel detector", "registration", "rollback", "Act", "double weighing", "in-motion weighing", "single weighing", "track scale", "dynamic adjustment", "stencilled tare", "actual tare"], internalRefs := [], externalRefs := [("frontmatter", "W-6", 950), ("frontmatter", "W-6", 950), ("frontmatter", "C.R.C., ch. 1605", 1228), ("frontmatter", "", 5874), ("frontmatter", "gazette", 5874), ("body:1", "TR/91-21", 5655), ("body:2", "W-6", 950), ("body:2", "C.R.C., ch. 1605", 1228)], defRefs := [] }
theorem instr_11530_internal : internalFaults instr_11530 = [] := by decide
theorem instr_11530_external : externalFaults chaptersFR instr_11530 = [("frontmatter", ""), ("frontmatter", "gazette")] := by decide
theorem instr_11530_defrefs : defRefFaults instr_11530 = [] := by decide

def instr_11531 : Instr := { chapter := "TR/91-35", title := "Proclamation avisant l’entrée en vigueur de la Convention Canada-République de Zambie à l’égard de l’impôt sur le revenu", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "", 5874), ("frontmatter", "Z-02", 970), ("frontmatter", "", 5874), ("frontmatter", "gazette", 5874)], defRefs := [] }
theorem instr_11531_internal : internalFaults instr_11531 = [] := by decide
theorem instr_11531_external : externalFaults chaptersFR instr_11531 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "gazette")] := by decide
theorem instr_11531_defrefs : defRefFaults instr_11531 = [] := by decide

def instr_11532 : Instr := { chapter := "TR/91-52", title := "Décret avisant que la Convention Canada-République Populaire de Pologne en matière d’impôts sur le revenu est entrée en vigueur le 30 novembre 1989", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "", 5874), ("frontmatter", "Z-02", 970), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11532_internal : internalFaults instr_11532 = [] := by decide
theorem instr_11532_external : externalFaults chaptersFR instr_11532 = [("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11532_defrefs : defRefFaults instr_11532 = [] := by decide

def instr_11533 : Instr := { chapter := "TR/91-53", title := "Décret avisant l’Accord en matière d’impôts entre le Canada et la Papouasie-Nouvelle-Guinée est entrée en vigueur le 21 décembre 1989", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "", 5874), ("frontmatter", "Z-02", 970), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11533_internal : internalFaults instr_11533 = [] := by decide
theorem instr_11533_external : externalFaults chaptersFR instr_11533 = [("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11533_defrefs : defRefFaults instr_11533 = [] := by decide

def instr_11534 : Instr := { chapter := "TR/91-6", title := "Décret chargeant le ministre de l’Industrie, des Sciences et de la Technologie de l’application de la Loi sur l’Agence spatiale canadienne, et désignant l’Agence spatiale canadienne comme ministère, et le président de l’Agence comme administrateur général", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "C-23.2", 166), ("frontmatter", "F-11", 383), ("frontmatter", "P-33.01", 746), ("frontmatter", "C-23.2", 166), ("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "P-33.01", 746), ("frontmatter", "P-33.01", 746)], defRefs := [] }
theorem instr_11534_internal : internalFaults instr_11534 = [] := by decide
theorem instr_11534_external : externalFaults chaptersFR instr_11534 = [] := by decide
theorem instr_11534_defrefs : defRefFaults instr_11534 = [] := by decide

def instr_11535 : Instr := { chapter := "TR/91-65", title := "Décret de 1991 approuvant l’exemption de certaines personnes et de certains postes (groupe Contrôle de la circulation aérienne)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := [] }, { ctx := "body", label := "6", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-33.01", 746), ("frontmatter", "P-33.01", 746), ("frontmatter", "P-33.01", 746), ("frontmatter", "P-33.01", 746), ("frontmatter", "P-33.01", 746), ("frontmatter", "P-33.01", 746), ("frontmatter", "P-33.01", 746), ("frontmatter", "P-33.01", 746), ("frontmatter", "P-33.01", 746), ("frontmatter", "TR/91-65", 5660), ("body:1", "TR/91-65", 5660), ("body:2", "P-33.01", 746), ("body:3", "P-33.01", 746), ("body:4", "P-33.01", 746), ("body:5", "P-33.01", 746), ("body:6", "P-33.01", 746)], defRefs := [] }
theorem instr_11535_internal : internalFaults instr_11535 = [] := by decide
theorem instr_11535_external : externalFaults chaptersFR instr_11535 = [] := by decide
theorem instr_11535_defrefs : defRefFaults instr_11535 = [] := by decide

def instr_11536 : Instr := { chapter := "TR/91-66", title := "Décret de remise visant les déposants de la Trust Standard", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:trust company"] }, { ctx := "body", label := "3", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := [] }], defs := ["trust company"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/91-66", 5661), ("body:1", "TR/91-66", 5661), ("body:3", "C-3", 200), ("body:3", "I-3.3", 505), ("body:3", "C-3", 200), ("body:3", "C-3", 200), ("body:3", "I-3.3", 505), ("body:3", "C-8", 298), ("body:3", "", 5874)], defRefs := [] }
theorem instr_11536_internal : internalFaults instr_11536 = [] := by decide
theorem instr_11536_external : externalFaults chaptersFR instr_11536 = [("body:3", "")] := by decide
theorem instr_11536_defrefs : defRefFaults instr_11536 = [] := by decide

def instr_11537 : Instr := { chapter := "TR/91-71", title := "Décret de remise visant Stelco Steel", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/91-71", 5662), ("body:1", "TR/91-71", 5662), ("body:2", "C-54.011", 262)], defRefs := [] }
theorem instr_11537_internal : internalFaults instr_11537 = [] := by decide
theorem instr_11537_external : externalFaults chaptersFR instr_11537 = [] := by decide
theorem instr_11537_defrefs : defRefFaults instr_11537 = [] := by decide

def instr_11538 : Instr := { chapter := "TR/91-84", title := "Décret de remise visant les résidents saisonniers (1991)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:droits", "def:household effects", "def:seasonal resident"] }, { ctx := "body", label := "3", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "ss:(2)"] }, { ctx := "body", label := "4", subs := ["ss:(1)", "ss:(2)"] }], defs := ["droits", "household effects", "seasonal resident"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("body:1", "TR/91-84", 5663), ("body:3", "E-15", 335)], defRefs := [] }
theorem instr_11538_internal : internalFaults instr_11538 = [] := by decide
theorem instr_11538_external : externalFaults chaptersFR instr_11538 = [("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11538_defrefs : defRefFaults instr_11538 = [] := by decide

def instr_11539 : Instr := { chapter := "TR/91-89", title := "Décret de remise visant les Indiens travaillant aux ponts", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:Indian", "def:Act", "def:Minister", "def:bridge pay"] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "5", subs := [] }], defs := ["Indian", "Act", "Minister", "bridge pay"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/91-89", 5664), ("body:1", "TR/91-89", 5664), ("body:2", "I-5", 516), ("body:2", "I-3.3", 505)], defRefs := [] }
theorem instr_11539_internal : internalFaults instr_11539 = [] := by decide
theorem instr_11539_external : externalFaults chaptersFR instr_11539 = [] := by decide
theorem instr_11539_defrefs : defRefFaults instr_11539 = [] := by decide

def instr_11540 : Instr := { chapter := "TR/91-9", title := "Décret de remise visant les projets conjoints des gouvernements du Canada et des États-Unis", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:duties", "def:supply", "def:real property", "def:Act", "def:Minister", "def:service", "def:Crown corporation"] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := ["p:a)", "p:b)", "p:c)", "p:d)"] }], defs := ["duties", "supply", "real property", "Act", "Minister", "service", "Crown corporation"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("frontmatter", "gazette", 5874), ("body:1", "TR/91-9", 5665), ("body:2", "C-52.6", 259), ("body:2", "E-14", 333), ("body:2", "E-15", 335), ("body:2", "F-11", 383), ("body:4", "C-52.6", 259), ("body:4", "C-52.6", 259)], defRefs := [] }
theorem instr_11540_internal : internalFaults instr_11540 = [] := by decide
theorem instr_11540_external : externalFaults chaptersFR instr_11540 = [("frontmatter", ""), ("frontmatter", "gazette")] := by decide
theorem instr_11540_defrefs : defRefFaults instr_11540 = [] := by decide

def instr_11541 : Instr := { chapter := "TR/92-102", title := "Décret de remise visant les Indiens et les bandes dans certains établissements indiens", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:band", "def:Indian settlement", "p:a)", "p:b)", "def:Indian", "def:reserve", "def:designated corporation"] }, { ctx := "body", label := "3", subs := ["ss:(1)", "def:tax", "def:Act", "ss:(2)"] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := ["ss:(1)", "def:Act", "def:tax", "ss:(2)"] }, { ctx := "body", label := "6", subs := ["p:a)", "cont:", "p:b)"] }, { ctx := "body", label := "7", subs := ["p:a)", "cont:", "p:b)"] }, { ctx := "body", label := "8", subs := [] }], defs := ["band", "Indian settlement", "Indian", "reserve", "designated corporation", "tax", "Act", "Act", "tax"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("body:1", "TR/92-102", 5666), ("body:2", "I-5", 516), ("body:2", "I-5", 516), ("body:2", "", 5874), ("body:2", "I-5", 516), ("body:2", "I-5", 516), ("body:3", "I-3.3", 505), ("body:5", "E-15", 335)], defRefs := [] }
theorem instr_11541_internal : internalFaults instr_11541 = [] := by decide
theorem instr_11541_external : externalFaults chaptersFR instr_11541 = [("frontmatter", ""), ("body:2", "")] := by decide
theorem instr_11541_defrefs : defRefFaults instr_11541 = [] := by decide

def instr_11542 : Instr := { chapter := "TR/92-106", title := "Règles de procédure de la cour d’appel du Manitoba en matière criminelle", sections := [{ ctx := "body", label := "1", subs := ["ss:(1)", "ss:1 (2)", "def:initiating document", "def:judge", "def:trial judge", "def:registrar", "def:court", "def:summary conviction appeal court"] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "p:g)", "p:h)", "p:i)", "p:j)", "p:k)", "p:l)", "cont:", "ss:3 (1.1)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "p:g)", "p:h)", "p:i)", "p:j)", "cont:", "ss:3 (2)"] }, { ctx := "body", label := "4", subs := ["ss:(1)", "ss:4 (2)"] }, { ctx := "body", label := "4.1", subs := ["ss:(1)", "p:a)", "p:b)", "ss:4.1 (2)"] }, { ctx := "body", label := "5", subs := ["ss:(1)", "ss:5 (2)"] }, { ctx := "body", label := "6", subs := ["ss:(1)", "p:a)", "p:b)", "ss:6 (2)"] }, { ctx := "body", label := "7", subs := ["ss:(1)", "ss:7 (2)", "p:a)", "p:b)", "p:c)", "ss:7 (3)"] }, { ctx := "body", label := "8", subs := [] }, { ctx := "body", label := "9", subs := [] }, { ctx := "body", label := "10", subs := [] }, { ctx := "body", label := "11", subs := ["ss:(1)", "p:a)", "p:b)", "ss:11 (2)", "ss:11 (3)", "ss:11 (4)", "p:a)", "p:b)", "ss:11 (5)", "ss:11 (6)"] }, { ctx := "body", label := "12", subs := [] }, { ctx := "body", label := "13", subs := [] }, { ctx := "body", label := "14", subs := [] }, { ctx := "body", label := "15", subs := [] }, { ctx := "body", label := "16", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "17", subs := ["ss:(1)", "ss:17 (2)"] }, { ctx := "body", label := "18", subs := ["ss:(1)", "p:a)", "p:b)", "ss:18 (1.1)", "ss:18 (2)", "ss:18 (3)", "p:a)", "p:b)", "ss:18 (4)", "ss:18 (5)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "ss:18 (6)", "ss:18 (7)"] }, { ctx := "body", label := "19", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "20", subs := ["ss:(1)", "p:a)", "p:b)", "ss:20 (2)"] }, { ctx := "body", label := "21", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "22", subs := [] }, { ctx := "body", label := "23", subs := ["ss:(1)", "ss:23 (2)", "p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "24", subs := [] }, { ctx := "body", label := "25", subs := ["ss:(1)", "ss:25 (2)", "ss:25 (3)", "ss:25 (4)", "p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "26", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "27", subs := [] }, { ctx := "body", label := "28", subs := [] }, { ctx := "body", label := "29", subs := [] }, { ctx := "body", label := "30", subs := [] }, { ctx := "body", label := "31", subs := [] }, { ctx := "body", label := "32", subs := [] }, { ctx := "body", label := "33", subs := [] }, { ctx := "body", label := "34", subs := ["ss:(1)", "ss:34 (2)"] }, { ctx := "body", label := "35", subs := ["ss:(1)", "ss:35 (2)"] }, { ctx := "body", label := "36", subs := ["ss:(1)", "ss:36 (2)"] }, { ctx := "body", label := "37", subs := [] }, { ctx := "body", label := "38", subs := [] }, { ctx := "body", label := "39", subs := [] }, { ctx := "body", label := "40", subs := [] }, { ctx := "body", label := "41", subs := [] }, { ctx := "body", label := "42", subs := [] }, { ctx := "body", label := "43", subs := [] }, { ctx := "body", label := "43.1", subs := [] }, { ctx := "body", label := "44", subs := [] }, { ctx := "body", label := "45", subs := [] }, { ctx := "body", label := "46", subs := [] }, { ctx := "body", label := "47", subs := [] }], defs := ["initiating document", "judge", "trial judge", "registrar", "court", "summary conviction appeal court"], internalRefs := [], externalRefs := [("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "gazette", 5874), ("body:1", "C-46", 244), ("body:7", "C-46", 244), ("body:7", "C-46", 244), ("body:8", "C-46", 244), ("body:11", "C-46", 244), ("body:12", "C-46", 244), ("body:14", "", 5874), ("body:14", "F-27", 399), ("body:16", "C-46", 244), ("body:22", "", 5874), ("body:27", "", 5874), ("body:44", "const", 5874), ("body:45", "", 5874), ("body:46", "", 5874), ("body:46", "C-46", 244)], defRefs := [] }
theorem instr_11542_internal : internalFaults instr_11542 = [] := by decide
theorem instr_11542_external : externalFaults chaptersFR instr_11542 = [("frontmatter", "gazette"), ("body:14", ""), ("body:22", ""), ("body:27", ""), ("body:44", "const"), ("body:45", ""), ("body:46", "")] := by decide
theorem instr_11542_defrefs : defRefFaults instr_11542 = [] := by decide

def instr_11543 : Instr := { chapter := "TR/92-107", title := "Décret attribuant au ministre de l’Environnement l’administration, la gestion et la surveillance de certaines terres publiques", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "W-9", 953), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11543_internal : internalFaults instr_11543 = [] := by decide
theorem instr_11543_external : externalFaults chaptersFR instr_11543 = [("frontmatter", "")] := by decide
theorem instr_11543_defrefs : defRefFaults instr_11543 = [] := by decide

def instr_11544 : Instr := { chapter := "TR/92-109", title := "Décret avisant que la Convention sur l’échange de renseignements fiscaux entre le Canada et les États-Unis Mexicains est entrée en vigueur le 27 avril 1992", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "C-6.87", 281), ("frontmatter", "Z-02", 970), ("frontmatter", "C-6.87", 281)], defRefs := [] }
theorem instr_11544_internal : internalFaults instr_11544 = [] := by decide
theorem instr_11544_external : externalFaults chaptersFR instr_11544 = [] := by decide
theorem instr_11544_defrefs : defRefFaults instr_11544 = [] := by decide

def instr_11545 : Instr := { chapter := "TR/92-110", title := "Décret avisant que la Convention en matière d’impôts entre le Canada et les États-Unis Mexicains est entrée en vigueur le 11 mai 1992", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "", 5874), ("frontmatter", "Z-02", 970), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11545_internal : internalFaults instr_11545 = [] := by decide
theorem instr_11545_external : externalFaults chaptersFR instr_11545 = [("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11545_defrefs : defRefFaults instr_11545 = [] := by decide

def instr_11546 : Instr := { chapter := "TR/92-111", title := "Décret soustrayant certaines terres à l’aliénation (l’inlet Fry du lac Contwoyto, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908), ("frontmatter", "C.R.C., ch. 1527", 1183), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "C.R.C., ch. 1525", 1181), ("frontmatter", "T-7", 908), ("frontmatter", "C.R.C., ch. 1525", 1181), ("frontmatter", "C.R.C., ch. 1518", 1174), ("frontmatter", "C.R.C., ch. 1527", 1183), ("frontmatter", "C-8.5", 296), ("frontmatter", "C.R.C., ch. 1522", 1178), ("frontmatter", "C.R.C., ch. 1523", 1179)], defRefs := [] }
theorem instr_11546_internal : internalFaults instr_11546 = [] := by decide
theorem instr_11546_external : externalFaults chaptersFR instr_11546 = [("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11546_defrefs : defRefFaults instr_11546 = [] := by decide

def instr_11547 : Instr := { chapter := "TR/92-119", title := "Décret sur la renonciation des terres réservées à la Couronne (Hay River, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11547_internal : internalFaults instr_11547 = [] := by decide
theorem instr_11547_external : externalFaults chaptersFR instr_11547 = [] := by decide
theorem instr_11547_defrefs : defRefFaults instr_11547 = [] := by decide

def instr_11548 : Instr := { chapter := "TR/92-131", title := "Décret sur les mensurations et autres opérations de dactyloscopie, de palmiscopie et de photographie", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "I-1", 477), ("frontmatter", "I-1", 477), ("frontmatter", "I-1", 477)], defRefs := [] }
theorem instr_11548_internal : internalFaults instr_11548 = [] := by decide
theorem instr_11548_external : externalFaults chaptersFR instr_11548 = [] := by decide
theorem instr_11548_defrefs : defRefFaults instr_11548 = [] := by decide

def instr_11549 : Instr := { chapter := "TR/92-133", title := "Tarif des honoraires référendaires (Règles électorales spéciales)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "E-2.01", 341), ("frontmatter", "R-4.7", 790), ("frontmatter", "R-4.7", 790), ("frontmatter", "R-4.7", 790), ("frontmatter", "TR/92-133", 5674), ("frontmatter", "gazette", 5874), ("body:1", "TR/92-133", 5674), ("body:2", "DORS/78-148", 3250), ("frontmatter", "DORS/78-148", 3250)], defRefs := [] }
theorem instr_11549_internal : internalFaults instr_11549 = [] := by decide
theorem instr_11549_external : externalFaults chaptersFR instr_11549 = [("frontmatter", "gazette")] := by decide
theorem instr_11549_defrefs : defRefFaults instr_11549 = [] := by decide

def instr_11550 : Instr := { chapter := "TR/92-139", title := "Décret soustrayant certaines terres à l’aliénation (nord et sud de Baffin, est et ouest de Kitikmeot et Keewatin, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908), ("frontmatter", "gazette", 5874), ("frontmatter", "gazette", 5874), ("frontmatter", "gazette", 5874), ("frontmatter", "", 5874), ("frontmatter", "C.R.C., ch. 1525", 1181), ("frontmatter", "T-7", 908), ("frontmatter", "C.R.C., ch. 1525", 1181), ("frontmatter", "C.R.C., ch. 1518", 1174), ("frontmatter", "C.R.C., ch. 1527", 1183), ("frontmatter", "C-8.5", 296), ("frontmatter", "C.R.C., ch. 1522", 1178), ("frontmatter", "C.R.C., ch. 1523", 1179), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11550_internal : internalFaults instr_11550 = [] := by decide
theorem instr_11550_external : externalFaults chaptersFR instr_11550 = [("frontmatter", "gazette"), ("frontmatter", "gazette"), ("frontmatter", "gazette"), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11550_defrefs : defRefFaults instr_11550 = [] := by decide

def instr_11551 : Instr := { chapter := "TR/92-147", title := "Décret autorisant le ministre de l’Agriculture à prescrire des frais", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11551_internal : internalFaults instr_11551 = [] := by decide
theorem instr_11551_external : externalFaults chaptersFR instr_11551 = [] := by decide
theorem instr_11551_defrefs : defRefFaults instr_11551 = [] := by decide

def instr_11552 : Instr := { chapter := "TR/92-158", title := "Décret sur la distribution des mises à jour de la codification à feuilles mobiles des Lois du Canada", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "S-20", 845), ("frontmatter", "Z-0.91", 967)], defRefs := [] }
theorem instr_11552_internal : internalFaults instr_11552 = [] := by decide
theorem instr_11552_external : externalFaults chaptersFR instr_11552 = [] := by decide
theorem instr_11552_defrefs : defRefFaults instr_11552 = [] := by decide

def instr_11553 : Instr := { chapter := "TR/92-168", title := "Décret transférant à la Commission de l’emploi et de l’immigration du Canada la responsabilité du Secteur des affaires consulaires, immigration et des passeports et les sections d’immigration des Directions des programmes du ministère des affaires extérieures", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11553_internal : internalFaults instr_11553 = [] := by decide
theorem instr_11553_external : externalFaults chaptersFR instr_11553 = [] := by decide
theorem instr_11553_defrefs : defRefFaults instr_11553 = [] := by decide

def instr_11554 : Instr := { chapter := "TR/92-169", title := "Décret mettant en activité de service des membres des Forces canadiennes (Somalie)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "N-5", 664), ("frontmatter", "N-5", 664)], defRefs := [] }
theorem instr_11554_internal : internalFaults instr_11554 = [] := by decide
theorem instr_11554_external : externalFaults chaptersFR instr_11554 = [] := by decide
theorem instr_11554_defrefs : defRefFaults instr_11554 = [] := by decide

def instr_11555 : Instr := { chapter := "TR/92-180", title := "Proclamation soumettant un référendum relatif à la Constitution du Canada", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "R-4.7", 790), ("frontmatter", "R-4.7", 790)], defRefs := [] }
theorem instr_11555_internal : internalFaults instr_11555 = [] := by decide
theorem instr_11555_external : externalFaults chaptersFR instr_11555 = [] := by decide
theorem instr_11555_defrefs : defRefFaults instr_11555 = [] := by decide

def instr_11556 : Instr := { chapter := "TR/92-181", title := "Décret autorisant l’émission des brefs référendaires", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "R-4.7", 790), ("frontmatter", "R-4.7", 790), ("frontmatter", "R-4.7", 790)], defRefs := [] }
theorem instr_11556_internal : internalFaults instr_11556 = [] := by decide
theorem instr_11556_external : externalFaults chaptersFR instr_11556 = [] := by decide
theorem instr_11556_defrefs : defRefFaults instr_11556 = [] := by decide

def instr_11557 : Instr := { chapter := "TR/92-2", title := "Nouveau-Brunswick — Règle 64 régissant les appels contre des déclarations sommaires de culpabilité relativement aux appels contre les déclarations sommaires de culpabilité devant la Cour du Banc de la Reine", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "", 5874), ("frontmatter", "gazette", 5874), ("frontmatter", "", 5874), ("frontmatter", "C-46", 244), ("frontmatter", "", 5874), ("frontmatter", "C-46", 244), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "C-46", 244), ("frontmatter", "", 5874), ("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "Y-1", 957), ("frontmatter", "Y-1", 957), ("frontmatter", "C-46", 244)], defRefs := [] }
theorem instr_11557_internal : internalFaults instr_11557 = [] := by decide
theorem instr_11557_external : externalFaults chaptersFR instr_11557 = [("frontmatter", ""), ("frontmatter", "gazette"), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11557_defrefs : defRefFaults instr_11557 = [] := by decide

def instr_11558 : Instr := { chapter := "TR/92-202", title := "Décret de remise visant les importations de certaines sociétés de services de traitement (TPS)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:processor", "def:process"] }, { ctx := "body", label := "3", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "4", subs := ["p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "5", subs := ["p:a)", "p:b)"] }], defs := ["processor", "process"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("body:1", "TR/92-202", 5683), ("body:3", "E-15", 335), ("body:4", "C-52.6", 259), ("body:4", "E-15", 335)], defRefs := [] }
theorem instr_11558_internal : internalFaults instr_11558 = [] := by decide
theorem instr_11558_external : externalFaults chaptersFR instr_11558 = [("frontmatter", "")] := by decide
theorem instr_11558_defrefs : defRefFaults instr_11558 = [] := by decide

def instr_11559 : Instr := { chapter := "TR/92-205", title := "Décret sur la renonciation aux terres réservées à la Couronne (Grand lac des Esclaves, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11559_internal : internalFaults instr_11559 = [] := by decide
theorem instr_11559_external : externalFaults chaptersFR instr_11559 = [] := by decide
theorem instr_11559_defrefs : defRefFaults instr_11559 = [] := by decide

def instr_11560 : Instr := { chapter := "TR/92-209", title := "Décret de remise sur l’équipement d’entretien d’aéronefs étrangers (1992)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := ["p:a)", "p:b)"] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "E-15", 335), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("frontmatter", "TR/92-209", 5685), ("frontmatter", "E-15", 335), ("body:1", "TR/92-209", 5685), ("body:2", "C-54.011", 262), ("body:3", "E-15", 335)], defRefs := [] }
theorem instr_11560_internal : internalFaults instr_11560 = [] := by decide
theorem instr_11560_external : externalFaults chaptersFR instr_11560 = [("frontmatter", "")] := by decide
theorem instr_11560_defrefs : defRefFaults instr_11560 = [] := by decide

def instr_11561 : Instr := { chapter := "TR/92-210", title := "Décret de remise visant les forces étrangères présentes au Canada (partie IX de la Loi sur la taxe d’accise)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:fiscal year", "def:visiting force", "def:supply", "def:real property", "def:service", "def:tax"] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := ["p:a)", "sp:(i)", "sp:(ii)", "p:b)", "p:c)"] }], defs := ["fiscal year", "visiting force", "supply", "real property", "service", "tax"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/92-210", 5686), ("body:1", "TR/92-210", 5686), ("body:2", "V-2", 927), ("body:2", "E-15", 335), ("body:2", "E-15", 335), ("body:2", "E-15", 335), ("body:2", "E-15", 335)], defRefs := [] }
theorem instr_11561_internal : internalFaults instr_11561 = [] := by decide
theorem instr_11561_external : externalFaults chaptersFR instr_11561 = [] := by decide
theorem instr_11561_defrefs : defRefFaults instr_11561 = [] := by decide

def instr_11562 : Instr := { chapter := "TR/92-222", title := "Décret no 2 mettant en activité de service des membres des Forces canadiennes (Somalie)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "N-5", 664), ("frontmatter", "N-5", 664)], defRefs := [] }
theorem instr_11562_internal : internalFaults instr_11562 = [] := by decide
theorem instr_11562_external : externalFaults chaptersFR instr_11562 = [] := by decide
theorem instr_11562_defrefs : defRefFaults instr_11562 = [] := by decide

def instr_11563 : Instr := { chapter := "TR/92-228", title := "Décret transférant au ministre des Communications, les attributions et la responsabilité de la Direction des expositions internationales", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11563_internal : internalFaults instr_11563 = [] := by decide
theorem instr_11563_external : externalFaults chaptersFR instr_11563 = [] := by decide
theorem instr_11563_defrefs : defRefFaults instr_11563 = [] := by decide

def instr_11564 : Instr := { chapter := "TR/92-28", title := "Décret de remise d’impôts sur le revenu et de cotisations RPC visant l’équipement agricole", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:taxpayer", "def:contributions", "def:taxes", "def:Act", "def:trade-in allowance"] }, { ctx := "body", label := "3", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "4", subs := ["p:a)", "sp:(i)", "contp:", "sp:(ii)", "p:b)"] }], defs := ["taxpayer", "contributions", "taxes", "Act", "trade-in allowance"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/92-28", 5689), ("body:1", "TR/92-28", 5689), ("body:2", "C-8", 298), ("body:2", "I-3.3", 505)], defRefs := [] }
theorem instr_11564_internal : internalFaults instr_11564 = [] := by decide
theorem instr_11564_external : externalFaults chaptersFR instr_11564 = [] := by decide
theorem instr_11564_defrefs : defRefFaults instr_11564 = [] := by decide

def instr_11565 : Instr := { chapter := "TR/92-35", title := "Règles de la Cour du Banc de la Reine du Manitoba (affaires criminelles)", sections := [{ ctx := "body", label := "1.01", subs := [] }, { ctx := "body", label := "1.02", subs := [] }, { ctx := "body", label := "1.03", subs := [] }, { ctx := "body", label := "2.01", subs := [] }, { ctx := "body", label := "2.02", subs := [] }, { ctx := "body", label := "2.03", subs := [] }, { ctx := "body", label := "2.04", subs := [] }, { ctx := "body", label := "2.05", subs := [] }, { ctx := "body", label := "2.06", subs := [] }, { ctx := "body", label := "3.01", subs := [] }, { ctx := "body", label := "3.02", subs := [] }, { ctx := "body", label := "3.03", subs := [] }, { ctx := "body", label := "4.01", subs := [] }, { ctx := "body", label := "4.02", subs := [] }, { ctx := "body", label := "5.01", subs := [] }, { ctx := "body", label := "5.02", subs := [] }, { ctx := "body", label := "5.03", subs := [] }, { ctx := "body", label := "5.04", subs := [] }, { ctx := "body", label := "5.05", subs := [] }, { ctx := "body", label := "5.06", subs := [] }, { ctx := "body", label := "5.07", subs := [] }, { ctx := "body", label := "5.08", subs := [] }, { ctx := "body", label := "5.09", subs := [] }, { ctx := "body", label := "6.01", subs := [] }, { ctx := "body", label := "6.02", subs := [] }, { ctx := "body", label := "6.03", subs := [] }, { ctx := "body", label := "7.01", subs := [] }, { ctx := "body", label := "7.02", subs := [] }, { ctx := "body", label := "7.03", subs := [] }, { ctx := "body", label := "7.04", subs := [] }, { ctx := "body", label := "7.05", subs := [] }, { ctx := "body", label := "7.06", subs := [] }, { ctx := "body", label := "8.01", subs := [] }, { ctx := "body", label := "8.02", subs := [] }, { ctx := "body", label := "8.03", subs := [] }, { ctx := "body", label := "8.04", subs := [] }, { ctx := "body", label := "8.05", subs := [] }, { ctx := "body", label := "8.06", subs := [] }, { ctx := "body", label := "8.07", subs := [] }, { ctx := "body", label := "8.08", subs := [] }, { ctx := "body", label := "8.09", subs := [] }, { ctx := "body", label := "8.10", subs := [] }, { ctx := "body", label := "8.11", subs := [] }, { ctx := "body", label := "8.12", subs := [] }, { ctx := "body", label := "8.13", subs := [] }, { ctx := "body", label := "9.01", subs := [] }, { ctx := "body", label := "9.02", subs := [] }, { ctx := "body", label := "9.03", subs := [] }, { ctx := "body", label := "9.04", subs := [] }, { ctx := "body", label := "9.05", subs := [] }, { ctx := "body", label := "9.06", subs := [] }, { ctx := "body", label := "9.07", subs := [] }, { ctx := "body", label := "9.08", subs := [] }, { ctx := "body", label := "10.01", subs := [] }, { ctx := "body", label := "10.02", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "C-46", 244)], defRefs := [] }
theorem instr_11565_internal : internalFaults instr_11565 = [] := by decide
theorem instr_11565_external : externalFaults chaptersFR instr_11565 = [] := by decide
theorem instr_11565_defrefs : defRefFaults instr_11565 = [] := by decide

def instr_11566 : Instr := { chapter := "TR/92-39", title := "Décret désignant la Commission d’examen de la Loi sur les transports nationaux comme ministère et le premier ministre comme ministre compétent", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11566_internal : internalFaults instr_11566 = [] := by decide
theorem instr_11566_external : externalFaults chaptersFR instr_11566 = [] := by decide
theorem instr_11566_defrefs : defRefFaults instr_11566 = [] := by decide

def instr_11567 : Instr := { chapter := "TR/92-41", title := "Décret soustrayant certaines terres à l’aliénation (région nord de l’île de Baffin, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "C.R.C., ch. 1525", 1181), ("frontmatter", "T-7", 908), ("frontmatter", "C.R.C., ch. 1525", 1181), ("frontmatter", "C.R.C., ch. 1518", 1174), ("frontmatter", "C.R.C., ch. 1527", 1183), ("frontmatter", "C-8.5", 296), ("frontmatter", "C.R.C., ch. 1522", 1178), ("frontmatter", "C.R.C., ch. 1523", 1179), ("frontmatter", "T-7", 908), ("frontmatter", "C.R.C., ch. 1525", 1181)], defRefs := [] }
theorem instr_11567_internal : internalFaults instr_11567 = [] := by decide
theorem instr_11567_external : externalFaults chaptersFR instr_11567 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11567_defrefs : defRefFaults instr_11567 = [] := by decide

def instr_11568 : Instr := { chapter := "TR/92-42", title := "Décret mettant en activité de service des membres des Forces canadiennes (Yougoslavie)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "N-5", 664), ("frontmatter", "N-5", 664)], defRefs := [] }
theorem instr_11568_internal : internalFaults instr_11568 = [] := by decide
theorem instr_11568_external : externalFaults chaptersFR instr_11568 = [] := by decide
theorem instr_11568_defrefs : defRefFaults instr_11568 = [] := by decide

def instr_11569 : Instr := { chapter := "TR/92-43", title := "Décret mettant en activité de service des membres des Forces canadiennes (Cambodge)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "N-5", 664), ("frontmatter", "N-5", 664)], defRefs := [] }
theorem instr_11569_internal : internalFaults instr_11569 = [] := by decide
theorem instr_11569_external : externalFaults chaptersFR instr_11569 = [] := by decide
theorem instr_11569_defrefs : defRefFaults instr_11569 = [] := by decide

def instr_11570 : Instr := { chapter := "TR/92-53", title := "Proclamation avisant l’entrée en vigueur le 1er janvier 1992 de l’Accord sur la sécurité sociale entre le Canada et l’Irlande", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11570_internal : internalFaults instr_11570 = [] := by decide
theorem instr_11570_external : externalFaults chaptersFR instr_11570 = [] := by decide
theorem instr_11570_defrefs : defRefFaults instr_11570 = [] := by decide

def instr_11571 : Instr := { chapter := "TR/92-73", title := "Décret soustrayant certaines terres à l’aliénation (Bassin de la rivière Peel, T.Y.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908), ("frontmatter", "C.R.C., ch. 1527", 1183), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "C-8.5", 296), ("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908), ("frontmatter", "C.R.C., ch. 1525", 1181)], defRefs := [] }
theorem instr_11571_internal : internalFaults instr_11571 = [] := by decide
theorem instr_11571_external : externalFaults chaptersFR instr_11571 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11571_defrefs : defRefFaults instr_11571 = [] := by decide

def instr_11572 : Instr := { chapter := "TR/92-74", title := "Décret soustrayant certaines terres à l’aliénation (Région du delta Mackenzie, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908), ("frontmatter", "C.R.C., ch. 1525", 1181)], defRefs := [] }
theorem instr_11572_internal : internalFaults instr_11572 = [] := by decide
theorem instr_11572_external : externalFaults chaptersFR instr_11572 = [] := by decide
theorem instr_11572_defrefs : defRefFaults instr_11572 = [] := by decide

def instr_11573 : Instr := { chapter := "TR/92-96", title := "Décret de remise visant les employés de la Saskatchewan Liquor Board", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:strike pay", "def:taxpayer", "p:a)", "p:b)", "p:c)", "def:Act"] }, { ctx := "body", label := "3", subs := [] }], defs := ["strike pay", "taxpayer", "Act"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("body:1", "TR/92-96", 5698), ("body:2", "I-3.3", 505)], defRefs := [] }
theorem instr_11573_internal : internalFaults instr_11573 = [] := by decide
theorem instr_11573_external : externalFaults chaptersFR instr_11573 = [("frontmatter", "")] := by decide
theorem instr_11573_defrefs : defRefFaults instr_11573 = [] := by decide

def instr_11574 : Instr := { chapter := "TR/92-97", title := "Décret de remise visant les employés pré-retraités de la Société de développement du Cap-Breton", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:Act", "def:individual", "def:severance benefit"] }, { ctx := "body", label := "3", subs := [] }], defs := ["Act", "individual", "severance benefit"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("body:1", "TR/92-97", 5699), ("body:2", "", 5874), ("body:3", "C-8", 298)], defRefs := [] }
theorem instr_11574_internal : internalFaults instr_11574 = [] := by decide
theorem instr_11574_external : externalFaults chaptersFR instr_11574 = [("frontmatter", ""), ("body:2", "")] := by decide
theorem instr_11574_defrefs : defRefFaults instr_11574 = [] := by decide

def instr_11575 : Instr := { chapter := "TR/92-98", title := "Décret de remise des cotisations d’assurance-chômage — emploi auprès du conjoint", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:employee’s premium", "def:employer’s premium", "def:spousal employment", "p:a)", "p:b)", "def:Act", "def:Minister"] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := ["p:a)", "p:b)", "p:c)"] }], defs := ["employee’s premium", "employer’s premium", "spousal employment", "Act", "Minister"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("body:1", "TR/92-98", 5700), ("body:2", "", 5874)], defRefs := [] }
theorem instr_11575_internal : internalFaults instr_11575 = [] := by decide
theorem instr_11575_external : externalFaults chaptersFR instr_11575 = [("frontmatter", ""), ("body:2", "")] := by decide
theorem instr_11575_defrefs : defRefFaults instr_11575 = [] := by decide

def instr_11576 : Instr := { chapter := "TR/92-99", title := "Règles de procédure en matière criminelle de la Cour de justice de l’Ontario", sections := [{ ctx := "body", label := "1.01", subs := [] }, { ctx := "body", label := "1.02", subs := [] }, { ctx := "body", label := "1.03", subs := [] }, { ctx := "body", label := "1.04", subs := [] }, { ctx := "body", label := "1.05", subs := [] }, { ctx := "body", label := "1.06", subs := [] }, { ctx := "body", label := "2.01", subs := [] }, { ctx := "body", label := "2.02", subs := [] }, { ctx := "body", label := "3.01", subs := [] }, { ctx := "body", label := "3.02", subs := [] }, { ctx := "body", label := "4.01", subs := [] }, { ctx := "body", label := "4.02", subs := [] }, { ctx := "body", label := "4.03", subs := [] }, { ctx := "body", label := "4.04", subs := [] }, { ctx := "body", label := "4.05", subs := [] }, { ctx := "body", label := "4.06", subs := [] }, { ctx := "body", label := "4.07", subs := [] }, { ctx := "body", label := "4.08", subs := [] }, { ctx := "body", label := "4.09", subs := [] }, { ctx := "body", label := "4.10", subs := [] }, { ctx := "body", label := "5.01", subs := [] }, { ctx := "body", label := "5.02", subs := [] }, { ctx := "body", label := "5.03", subs := [] }, { ctx := "body", label := "5.04", subs := [] }, { ctx := "body", label := "5.05", subs := [] }, { ctx := "body", label := "5.06", subs := [] }, { ctx := "body", label := "5.07", subs := [] }, { ctx := "body", label := "5.08", subs := [] }, { ctx := "body", label := "5.09", subs := [] }, { ctx := "body", label := "6.01", subs := [] }, { ctx := "body", label := "6.02", subs := [] }, { ctx := "body", label := "6.03", subs := [] }, { ctx := "body", label := "6.04", subs := [] }, { ctx := "body", label := "6.05", subs := [] }, { ctx := "body", label := "6.06", subs := [] }, { ctx := "body", label := "6.07", subs := [] }, { ctx := "body", label := "6.08", subs := [] }, { ctx := "body", label := "6.09", subs := [] }, { ctx := "body", label := "6.10", subs := [] }, { ctx := "body", label := "6.11", subs := [] }, { ctx := "body", label := "6.12", subs := [] }, { ctx := "body", label := "6.13", subs := [] }, { ctx := "body", label := "6.14", subs := [] }, { ctx := "body", label := "6.15", subs := [] }, { ctx := "body", label := "7.01", subs := [] }, { ctx := "body", label := "20.01", subs := [] }, { ctx := "body", label := "20.02", subs := [] }, { ctx := "body", label := "20.03", subs := [] }, { ctx := "body", label := "20.04", subs := [] }, { ctx := "body", label := "20.05", subs := [] }, { ctx := "body", label := "20.06", subs := [] }, { ctx := "body", label := "21.01", subs := [] }, { ctx := "body", label := "21.02", subs := [] }, { ctx := "body", label := "21.03", subs := [] }, { ctx := "body", label := "21.04", subs := [] }, { ctx := "body", label := "21.05", subs := [] }, { ctx := "body", label := "21.06", subs := [] }, { ctx := "body", label := "22.01", subs := [] }, { ctx := "body", label := "22.02", subs := [] }, { ctx := "body", label := "22.03", subs := [] }, { ctx := "body", label := "22.04", subs := [] }, { ctx := "body", label := "22.05", subs := [] }, { ctx := "body", label := "22.06", subs := [] }, { ctx := "body", label := "23.01", subs := [] }, { ctx := "body", label := "23.02", subs := [] }, { ctx := "body", label := "23.03", subs := [] }, { ctx := "body", label := "23.04", subs := [] }, { ctx := "body", label := "24.01", subs := [] }, { ctx := "body", label := "24.02", subs := [] }, { ctx := "body", label := "24.03", subs := [] }, { ctx := "body", label := "24.04", subs := [] }, { ctx := "body", label := "24.05", subs := [] }, { ctx := "body", label := "24.06", subs := [] }, { ctx := "body", label := "24.07", subs := [] }, { ctx := "body", label := "24.08", subs := [] }, { ctx := "body", label := "24.09", subs := [] }, { ctx := "body", label := "24.10", subs := [] }, { ctx := "body", label := "24.11", subs := [] }, { ctx := "body", label := "24.12", subs := [] }, { ctx := "body", label := "24.13", subs := [] }, { ctx := "body", label := "24.14", subs := [] }, { ctx := "body", label := "24.15", subs := [] }, { ctx := "body", label := "24.16", subs := [] }, { ctx := "body", label := "24.17", subs := [] }, { ctx := "body", label := "25.01", subs := [] }, { ctx := "body", label := "25.02", subs := [] }, { ctx := "body", label := "25.03", subs := [] }, { ctx := "body", label := "25.04", subs := [] }, { ctx := "body", label := "25.05", subs := [] }, { ctx := "body", label := "26.01", subs := [] }, { ctx := "body", label := "26.02", subs := [] }, { ctx := "body", label := "26.03", subs := [] }, { ctx := "body", label := "26.04", subs := [] }, { ctx := "body", label := "26.05", subs := [] }, { ctx := "body", label := "27.01", subs := [] }, { ctx := "body", label := "27.02", subs := [] }, { ctx := "body", label := "27.03", subs := [] }, { ctx := "body", label := "27.04", subs := [] }, { ctx := "body", label := "27.05", subs := [] }, { ctx := "body", label := "27.06", subs := [] }, { ctx := "body", label := "28.01", subs := [] }, { ctx := "body", label := "28.02", subs := [] }, { ctx := "body", label := "28.03", subs := [] }, { ctx := "body", label := "28.04", subs := [] }, { ctx := "body", label := "28.05", subs := [] }, { ctx := "body", label := "40.01", subs := [] }, { ctx := "body", label := "40.02", subs := [] }, { ctx := "body", label := "40.03", subs := [] }, { ctx := "body", label := "40.04", subs := [] }, { ctx := "body", label := "40.05", subs := [] }, { ctx := "body", label := "40.06", subs := [] }, { ctx := "body", label := "40.07", subs := [] }, { ctx := "body", label := "40.08", subs := [] }, { ctx := "body", label := "40.09", subs := [] }, { ctx := "body", label := "40.10", subs := [] }, { ctx := "body", label := "40.11", subs := [] }, { ctx := "body", label := "40.12", subs := [] }, { ctx := "body", label := "40.13", subs := [] }, { ctx := "body", label := "40.14", subs := [] }, { ctx := "body", label := "40.15", subs := [] }, { ctx := "body", label := "40.16", subs := [] }, { ctx := "body", label := "40.17", subs := [] }, { ctx := "body", label := "40.18", subs := [] }, { ctx := "body", label := "41.01", subs := [] }, { ctx := "body", label := "41.02", subs := [] }, { ctx := "body", label := "41.03", subs := [] }, { ctx := "body", label := "41.04", subs := [] }, { ctx := "body", label := "41.05", subs := [] }, { ctx := "body", label := "42.01", subs := [] }, { ctx := "body", label := "42.02", subs := [] }, { ctx := "body", label := "42.03", subs := [] }, { ctx := "body", label := "42.04", subs := [] }, { ctx := "body", label := "42.05", subs := [] }, { ctx := "body", label := "42.06", subs := [] }, { ctx := "body", label := "43.01", subs := [] }, { ctx := "body", label := "43.02", subs := [] }, { ctx := "body", label := "43.03", subs := [] }, { ctx := "body", label := "43.04", subs := [] }, { ctx := "body", label := "43.05", subs := [] }, { ctx := "body", label := "43.06", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "C-46", 244)], defRefs := [] }
theorem instr_11576_internal : internalFaults instr_11576 = [] := by decide
theorem instr_11576_external : externalFaults chaptersFR instr_11576 = [] := by decide
theorem instr_11576_defrefs : defRefFaults instr_11576 = [] := by decide

def instr_11577 : Instr := { chapter := "TR/93-10", title := "Décret de remise visant les associations de pâture à but non lucratif (TPS)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:Act"] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "sp:(i)", "sp:(ii)"] }], defs := ["Act"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("body:1", "TR/93-10", 5702), ("body:2", "E-15", 335)], defRefs := [] }
theorem instr_11577_internal : internalFaults instr_11577 = [] := by decide
theorem instr_11577_external : externalFaults chaptersFR instr_11577 = [("frontmatter", "")] := by decide
theorem instr_11577_defrefs : defRefFaults instr_11577 = [] := by decide

def instr_11578 : Instr := { chapter := "TR/93-104", title := "Décret nommant le secrétaire d’État du Canada ministre de tutelle des Archives nationales, de l’Office national du film, de la Bibliothèque nationale, du Musée des beaux-arts, du Musée canadien de la nature, du Musée canadien des civilisations et du Musée national des sciences et de la technologie", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11578_internal : internalFaults instr_11578 = [] := by decide
theorem instr_11578_external : externalFaults chaptersFR instr_11578 = [] := by decide
theorem instr_11578_defrefs : defRefFaults instr_11578 = [] := by decide

def instr_11579 : Instr := { chapter := "TR/93-108", title := "Décret chargeant le ministre du Commerce extérieur de l’application de la Loi sur le développement des exportations et le nommant ministre de tutelle d’Exportation et développement Canada aux fins de la Loi sur la gestion des finances publiques", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "E-20", 342), ("frontmatter", "F-11", 383), ("frontmatter", "E-20", 342), ("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11579_internal : internalFaults instr_11579 = [] := by decide
theorem instr_11579_external : externalFaults chaptersFR instr_11579 = [] := by decide
theorem instr_11579_defrefs : defRefFaults instr_11579 = [] := by decide

def instr_11580 : Instr := { chapter := "TR/93-111", title := "Décret nommant le ministre des Approvisionnements et Services ministre de tutelle de Construction de défense (1951) Limitée", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11580_internal : internalFaults instr_11580 = [] := by decide
theorem instr_11580_external : externalFaults chaptersFR instr_11580 = [] := by decide
theorem instr_11580_defrefs : defRefFaults instr_11580 = [] := by decide

def instr_11581 : Instr := { chapter := "TR/93-112", title := "Décret nommant le ministre des Approvisionnements et Services ministre de tutelle de la Queens Quay West Land Corporation", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11581_internal : internalFaults instr_11581 = [] := by decide
theorem instr_11581_external : externalFaults chaptersFR instr_11581 = [] := by decide
theorem instr_11581_defrefs : defRefFaults instr_11581 = [] := by decide

def instr_11582 : Instr := { chapter := "TR/93-113", title := "Décret chargeant le ministre des Approvisionnements et Services de l’application de la Loi", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-16", 897), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11582_internal : internalFaults instr_11582 = [] := by decide
theorem instr_11582_external : externalFaults chaptersFR instr_11582 = [("frontmatter", "")] := by decide
theorem instr_11582_defrefs : defRefFaults instr_11582 = [] := by decide

def instr_11583 : Instr := { chapter := "TR/93-117", title := "Décret chargeant le ministre de l’Industrie, des Sciences et de la Technologie de l’application de la Loi sur le Conseil national canadien des normes", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "S-16", 839), ("frontmatter", "S-16", 839), ("frontmatter", "gazette", 5874), ("frontmatter", "S-16", 839)], defRefs := [] }
theorem instr_11583_internal : internalFaults instr_11583 = [] := by decide
theorem instr_11583_external : externalFaults chaptersFR instr_11583 = [("frontmatter", "gazette")] := by decide
theorem instr_11583_defrefs : defRefFaults instr_11583 = [] := by decide

def instr_11584 : Instr := { chapter := "TR/93-126", title := "Décret regroupant le Bureau du Conseil privé et le Bureau des relations fédérales-provinciales sous l’autorité de la première ministre", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11584_internal : internalFaults instr_11584 = [] := by decide
theorem instr_11584_external : externalFaults chaptersFR instr_11584 = [] := by decide
theorem instr_11584_defrefs : defRefFaults instr_11584 = [] := by decide

def instr_11585 : Instr := { chapter := "TR/93-138", title := "Décret transférant au ministère des Approvisionnements et Services la responsabilité à l’égard de l’Agence des télécommunications gouvernementales et du Bureau de traduction et transférant au ministre des Approvisionnements et Services l’ensemble des attributions conférées au ministre des Travaux publics et regroupement du ministère des Approvisionnements et Services et du ministère des Travaux publics sous l’autorité du ministre des Approvisionnements et Services", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11585_internal : internalFaults instr_11585 = [] := by decide
theorem instr_11585_external : externalFaults chaptersFR instr_11585 = [] := by decide
theorem instr_11585_defrefs : defRefFaults instr_11585 = [] := by decide

def instr_11586 : Instr := { chapter := "TR/93-140", title := "Décret transférant au ministère de l’Agriculture la responsabilité à l’égard du secteur ayant trait à la transformation et à la production agro-alimentaires du ministère de l’Industrie, des Sciences et de la Technologie et du secteur ayant trait à l’agro-alimentaire et à l’étiquette du ministère de la Consommation et des Affaires commerciales", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11586_internal : internalFaults instr_11586 = [] := by decide
theorem instr_11586_external : externalFaults chaptersFR instr_11586 = [] := by decide
theorem instr_11586_defrefs : defRefFaults instr_11586 = [] := by decide

def instr_11587 : Instr := { chapter := "TR/93-141", title := "Décret transférant au ministère de l’Industrie, des Sciences et de la Technologie la responsabilité à l’égard de certains secteurs de l’administration publique et transférant au ministre de l’Industrie, des Sciences et de la Technologie l’ensemble des attributions conférées au ministre de la Consommation et des Affaires commerciales et regroupement du ministère de l’Industrie, des Sciences et de la Technologie et du ministère de la Consommation et des Affaires commerciales sous l’autorité du ministre de l’Industrie, des Sciences et de la Technologie", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11587_internal : internalFaults instr_11587 = [] := by decide
theorem instr_11587_external : externalFaults chaptersFR instr_11587 = [] := by decide
theorem instr_11587_defrefs : defRefFaults instr_11587 = [] := by decide

def instr_11588 : Instr := { chapter := "TR/93-142", title := "Décret transférant au ministère de l’Emploi et de l’Immigration la responsabilité à l’égard de certains secteurs de l’Administration publique et transférant au ministre de l’Emploi et de l’Immigration l’ensemble des attributions conférées au ministre du Travail et regroupement du ministère de l’Emploi et de l’Immigration et du ministère du Travail sous l’autorité du ministre de l’Emploi et de l’Immigration", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11588_internal : internalFaults instr_11588 = [] := by decide
theorem instr_11588_external : externalFaults chaptersFR instr_11588 = [] := by decide
theorem instr_11588_defrefs : defRefFaults instr_11588 = [] := by decide

def instr_11589 : Instr := { chapter := "TR/93-144", title := "Décret transférant au ministre de l’Énergie, des Mines et des Ressources l’ensemble des attributions conférées au ministre des Forêts et regroupement du ministère de l’Énergie, des Mines et des Ressources et du ministère des Forêts sous l’autorité du ministre de l’Énergie, des Mines et des Ressources", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11589_internal : internalFaults instr_11589 = [] := by decide
theorem instr_11589_external : externalFaults chaptersFR instr_11589 = [] := by decide
theorem instr_11589_defrefs : defRefFaults instr_11589 = [] := by decide

def instr_11590 : Instr := { chapter := "TR/93-145", title := "Décret transférant au ministère de la Santé nationale et du Bien-être social la responsabilité à l’égard de la Direction de la sécurité des produits du ministère de la Consommation et des Affaires commerciales", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11590_internal : internalFaults instr_11590 = [] := by decide
theorem instr_11590_external : externalFaults chaptersFR instr_11590 = [] := by decide
theorem instr_11590_defrefs : defRefFaults instr_11590 = [] := by decide

def instr_11591 : Instr := { chapter := "TR/93-146", title := "Décret transférant au ministère des Affaires extérieures la responsabilité à l’égard de la Division du développement des investissements de Investissement Canada", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11591_internal : internalFaults instr_11591 = [] := by decide
theorem instr_11591_external : externalFaults chaptersFR instr_11591 = [] := by decide
theorem instr_11591_defrefs : defRefFaults instr_11591 = [] := by decide

def instr_11592 : Instr := { chapter := "TR/93-150", title := "Décret soustrayant certaines terres à l’aliénation (Lac Contwoyto, T.N.-O.)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "p:g)", "p:h)"] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908), ("frontmatter", "", 5874), ("body:1", "TR/93-150", 5717), ("body:4", "", 5874), ("body:4", "C.R.C., ch. 1525", 1181), ("body:4", "T-7", 908), ("body:4", "C.R.C., ch. 1525", 1181), ("body:4", "C.R.C., ch. 1518", 1174), ("body:4", "C.R.C., ch. 1527", 1183), ("body:4", "C-8.5", 296), ("body:4", "C.R.C., ch. 1522", 1178), ("body:4", "C.R.C., ch. 1523", 1179)], defRefs := [] }
theorem instr_11592_internal : internalFaults instr_11592 = [] := by decide
theorem instr_11592_external : externalFaults chaptersFR instr_11592 = [("frontmatter", ""), ("body:4", "")] := by decide
theorem instr_11592_defrefs : defRefFaults instr_11592 = [] := by decide

def instr_11593 : Instr := { chapter := "TR/93-166", title := "Décret de remise d’impôt sur le revenu visant les Indiens", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "I-5", 516), ("frontmatter", "TR/93-166", 5718)], defRefs := [] }
theorem instr_11593_internal : internalFaults instr_11593 = [] := by decide
theorem instr_11593_external : externalFaults chaptersFR instr_11593 = [] := by decide
theorem instr_11593_defrefs : defRefFaults instr_11593 = [] := by decide

def instr_11594 : Instr := { chapter := "TR/93-167", title := "Décret transférant au ministère de la Santé nationale et du Bien-être social la responsabilité à l’égard de certains secteurs de l’administration publique qui font partie de la Direction générale des programmes de service social du ministère de l’Emploi et de l’Immigration", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752), ("frontmatter", "gazette", 5874), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11594_internal : internalFaults instr_11594 = [] := by decide
theorem instr_11594_external : externalFaults chaptersFR instr_11594 = [("frontmatter", "gazette")] := by decide
theorem instr_11594_defrefs : defRefFaults instr_11594 = [] := by decide

def instr_11595 : Instr := { chapter := "TR/93-169", title := "Règles de procédure de la Cour d’appel en matière criminelle", sections := [{ ctx := "body", label := "1", subs := ["ss:(1)", "def:acquittal", "p:a)", "p:b)", "def:appellant", "def:inmate appeal", "def:notice of appeal", "def:Code", "def:French version only", "def:Registrar", "def:judge", "def:convicted person", "def:civil rule", "def:criminal panel", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)", "ss:(6)", "ss:(7)"] }, { ctx := "body", label := "2", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "3", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)"] }, { ctx := "body", label := "4", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "5", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "6", subs := [] }, { ctx := "body", label := "7", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)", "ss:(6)", "ss:(7)", "ss:(8)"] }, { ctx := "body", label := "8", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)", "ss:(6)", "ss:(7)", "ss:(8)", "p:a)", "p:b)", "p:c)", "p:d)", "sp:(i)", "sp:(ii)", "sp:(iii)", "p:e)", "p:f)", "ss:(9)", "ss:(10)", "ss:(11)", "p:a)", "sp:(i)", "sp:(ii)", "sp:(iii)", "sp:(iv)", "sp:(v)", "sp:(vi)", "p:b)", "sp:(i)", "sp:(ii)", "sp:(iii)", "sp:(iv)", "sp:(v)", "sp:(vi)", "p:c)", "sp:(i)", "sp:(ii)", "sp:(iii)", "sp:(iv)", "sp:(v)", "sp:(vi)", "ss:(12)", "ss:(13)", "ss:(14)", "ss:(15)", "ss:(16)", "ss:(17)", "ss:(18)"] }, { ctx := "body", label := "9", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)"] }, { ctx := "body", label := "10", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "11", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "12", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)"] }, { ctx := "body", label := "13", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "14", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "p:g)", "p:h)", "p:i)", "p:j)", "p:k)", "p:l)", "p:m)", "p:n)", "p:o)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)"] }, { ctx := "body", label := "15", subs := [] }, { ctx := "body", label := "16", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "ss:(4)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "ss:(5)", "ss:(6)", "ss:(7)", "ss:(8)", "ss:(9)", "ss:(10)"] }, { ctx := "body", label := "17", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)"] }, { ctx := "body", label := "18", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)", "p:a)", "p:b)", "p:c)", "p:d)", "ss:(3)", "ss:(4)", "p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "19", subs := [] }, { ctx := "body", label := "20", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "p:a)", "p:b)", "p:c)", "ss:(4)", "ss:(5)"] }, { ctx := "body", label := "21", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)"] }, { ctx := "body", label := "22", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)", "ss:(6)"] }, { ctx := "body", label := "23", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "24", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)", "ss:(6)", "ss:(7)", "ss:(8)", "ss:(9)"] }, { ctx := "body", label := "25", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "p:g)", "p:h)", "p:i)", "p:j)", "ss:(4)", "ss:(5)"] }, { ctx := "body", label := "26", subs := [] }, { ctx := "body", label := "27", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "28", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)", "ss:(6)", "ss:(7)", "ss:(8)", "ss:(9)"] }, { ctx := "body", label := "29", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "p:g)"] }, { ctx := "body", label := "30", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "31", subs := [] }, { ctx := "body", label := "32", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "p:g)", "p:h)", "p:i)", "ss:(2)", "ss:(3)", "ss:(4)"] }, { ctx := "body", label := "33", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "p:e)"] }, { ctx := "body", label := "34", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "35", subs := [] }, { ctx := "body", label := "36", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "37", subs := [] }, { ctx := "body", label := "38", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "39", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "p:a)", "p:b)", "ss:(4)", "ss:(5)", "ss:(6)", "ss:(7)", "ss:(8)", "p:a)", "p:b)", "p:c)", "ss:(9)"] }, { ctx := "body", label := "40", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "p:a)", "p:b)", "p:c)", "ss:(5)", "ss:(6)"] }, { ctx := "body", label := "41", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "p:g)", "p:h)", "p:i)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)", "ss:(6)"] }, { ctx := "body", label := "42", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)"] }, { ctx := "body", label := "43", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)", "p:a)", "p:b)", "p:c)", "p:d)", "ss:(3)", "ss:(4)"] }, { ctx := "body", label := "44", subs := [] }, { ctx := "body", label := "45", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "ss:(4)"] }, { ctx := "body", label := "46", subs := [] }, { ctx := "body", label := "47", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "48", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "49", subs := [] }], defs := ["acquittal", "appellant", "inmate appeal", "notice of appeal", "Code", "French version only", "Registrar", "judge", "convicted person", "civil rule", "criminal panel"], internalRefs := [], externalRefs := [("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "", 5874), ("frontmatter", "gazette", 5874), ("frontmatter", "TR/93-169", 5720), ("frontmatter", "TR/93-169", 5720), ("frontmatter", "gazette", 5874), ("body:1", "", 5874), ("body:1", "C-46", 244), ("body:1", "", 5874), ("body:1", "", 5874), ("body:1", "", 5874), ("body:1", "Y-1", 957), ("body:1", "", 5874), ("body:2", "", 5874), ("body:2", "", 5874), ("body:3", "", 5874), ("body:6", "", 5874), ("body:8", "", 5874), ("body:8", "", 5874), ("body:8", "", 5874), ("body:11", "", 5874), ("body:14", "", 5874), ("body:14", "", 5874), ("body:16", "", 5874), ("body:16", "Y-1", 957), ("body:16", "", 5874), ("body:16", "Y-1", 957), ("body:24", "", 5874), ("body:32", "", 5874), ("body:34", "", 5874), ("body:35", "", 5874), ("body:38", "", 5874), ("body:38", "", 5874), ("body:38", "", 5874), ("body:38", "", 5874), ("body:39", "", 5874), ("body:39", "", 5874), ("body:40", "", 5874), ("body:41", "", 5874), ("body:41", "", 5874), ("body:41", "", 5874), ("body:45", "", 5874), ("body:48", "gazette", 5874), ("frontmatter", "C-46", 244), ("frontmatter", "", 5874), ("frontmatter", "C-46", 244), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "C-46", 244)], defRefs := [] }
theorem instr_11595_internal : internalFaults instr_11595 = [] := by decide
theorem instr_11595_external : externalFaults chaptersFR instr_11595 = [("frontmatter", ""), ("frontmatter", "gazette"), ("frontmatter", "gazette"), ("body:1", ""), ("body:1", ""), ("body:1", ""), ("body:1", ""), ("body:1", ""), ("body:2", ""), ("body:2", ""), ("body:3", ""), ("body:6", ""), ("body:8", ""), ("body:8", ""), ("body:8", ""), ("body:11", ""), ("body:14", ""), ("body:14", ""), ("body:16", ""), ("body:16", ""), ("body:24", ""), ("body:32", ""), ("body:34", ""), ("body:35", ""), ("body:38", ""), ("body:38", ""), ("body:38", ""), ("body:38", ""), ("body:39", ""), ("body:39", ""), ("body:40", ""), ("body:41", ""), ("body:41", ""), ("body:41", ""), ("body:45", ""), ("body:48", "gazette"), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11595_defrefs : defRefFaults instr_11595 = [] := by decide

def instr_11596 : Instr := { chapter := "TR/93-170", title := "Décret transférant au ministère de l’Industrie, des Sciences et de la Technologie la responsabilité à l’égard de certains secteurs de l’administration publique qui font partie du ministère des Communications", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752), ("frontmatter", "gazette", 5874)], defRefs := [] }
theorem instr_11596_internal : internalFaults instr_11596 = [] := by decide
theorem instr_11596_external : externalFaults chaptersFR instr_11596 = [("frontmatter", "gazette")] := by decide
theorem instr_11596_defrefs : defRefFaults instr_11596 = [] := by decide

def instr_11597 : Instr := { chapter := "TR/93-173", title := "Décret chargeant le ministre des Finances de l’application de la Loi", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "N-23.7", 634), ("frontmatter", "N-23.7", 634), ("frontmatter", "gazette", 5874)], defRefs := [] }
theorem instr_11597_internal : internalFaults instr_11597 = [] := by decide
theorem instr_11597_external : externalFaults chaptersFR instr_11597 = [("frontmatter", "gazette")] := by decide
theorem instr_11597_defrefs : defRefFaults instr_11597 = [] := by decide

def instr_11598 : Instr := { chapter := "TR/93-174", title := "Décret chargeant le ministre des Finances de l’application de la Loi", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-11.1", 694), ("frontmatter", "P-11.1", 694), ("frontmatter", "gazette", 5874)], defRefs := [] }
theorem instr_11598_internal : internalFaults instr_11598 = [] := by decide
theorem instr_11598_external : externalFaults chaptersFR instr_11598 = [("frontmatter", "gazette")] := by decide
theorem instr_11598_defrefs : defRefFaults instr_11598 = [] := by decide

def instr_11599 : Instr := { chapter := "TR/93-200", title := "Décret transférant au ministre des Communications et au ministre du Multiculturalisme et de la Citoyenneté certaines attributions du secrétaire d’État du Canada et dégroupant les ministères du Secrétariat d’État du Canada, du Multiculturalisme et de la Citoyenneté et des Communications", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752), ("frontmatter", "gazette", 5874)], defRefs := [] }
theorem instr_11599_internal : internalFaults instr_11599 = [] := by decide
theorem instr_11599_external : externalFaults chaptersFR instr_11599 = [("frontmatter", "gazette")] := by decide
theorem instr_11599_defrefs : defRefFaults instr_11599 = [] := by decide

def instr_11600 : Instr := { chapter := "TR/93-201", title := "Décret transférant au secrétaire d’État du Canada certaines attributions des ministres de l’Emploi et de l’Immigration, du solliciteur général du Canada et du Multiculturalisme et de la Citoyenneté ayant trait à l’immigration et à la citoyenneté ainsi que le transfert du Secrétariat d’État du Canada de certains secteurs publics relatifs à ce sujet", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752), ("frontmatter", "gazette", 5874), ("frontmatter", "gazette", 5874), ("frontmatter", "gazette", 5874), ("frontmatter", "gazette", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11600_internal : internalFaults instr_11600 = [] := by decide
theorem instr_11600_external : externalFaults chaptersFR instr_11600 = [("frontmatter", "gazette"), ("frontmatter", "gazette"), ("frontmatter", "gazette"), ("frontmatter", "gazette"), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11600_defrefs : defRefFaults instr_11600 = [] := by decide

def instr_11601 : Instr := { chapter := "TR/93-202", title := "Décret transférant au ministère des Communications la responsabilité à l’égard de certains secteurs de l’administration publique et au ministre des Communications l’ensemble des attributions conférées au secrétaire d’État du Canada et au ministre du Multiculturalisme et de la Citoyenneté et regroupant le ministère des Communications et le ministère du Multiculturalisme et de la Citoyenneté sous l’autorité du ministre des Communications", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752), ("frontmatter", "gazette", 5874), ("frontmatter", "gazette", 5874)], defRefs := [] }
theorem instr_11601_internal : internalFaults instr_11601 = [] := by decide
theorem instr_11601_external : externalFaults chaptersFR instr_11601 = [("frontmatter", "gazette"), ("frontmatter", "gazette")] := by decide
theorem instr_11601_defrefs : defRefFaults instr_11601 = [] := by decide

def instr_11602 : Instr := { chapter := "TR/93-203", title := "Décret transférant au ministère des Affaires extérieures la responsabilité à l’égard du Bureau des passeports qui fait partie du ministère du Solliciteur général", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752), ("frontmatter", "gazette", 5874), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11602_internal : internalFaults instr_11602 = [] := by decide
theorem instr_11602_external : externalFaults chaptersFR instr_11602 = [("frontmatter", "gazette")] := by decide
theorem instr_11602_defrefs : defRefFaults instr_11602 = [] := by decide

def instr_11603 : Instr := { chapter := "TR/93-225", title := "Décret désignant la Commission d’enquête sur l’approvisionnement en sang au Canada comme ministère et le premier ministre comme ministre compétent", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11603_internal : internalFaults instr_11603 = [] := by decide
theorem instr_11603_external : externalFaults chaptersFR instr_11603 = [] := by decide
theorem instr_11603_defrefs : defRefFaults instr_11603 = [] := by decide

def instr_11604 : Instr := { chapter := "TR/93-227", title := "Décret chargeant le ministre des Communications de l’administration de la Commission des champs de bataille nationaux", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "gazette", 5874), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11604_internal : internalFaults instr_11604 = [] := by decide
theorem instr_11604_external : externalFaults chaptersFR instr_11604 = [("frontmatter", "gazette")] := by decide
theorem instr_11604_defrefs : defRefFaults instr_11604 = [] := by decide

def instr_11605 : Instr := { chapter := "TR/93-228", title := "Décret chargeant le ministre de l’application de la Loi", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "C-51", 258), ("frontmatter", "C-51", 258), ("frontmatter", "gazette", 5874)], defRefs := [] }
theorem instr_11605_internal : internalFaults instr_11605 = [] := by decide
theorem instr_11605_external : externalFaults chaptersFR instr_11605 = [("frontmatter", "gazette")] := by decide
theorem instr_11605_defrefs : defRefFaults instr_11605 = [] := by decide

def instr_11606 : Instr := { chapter := "TR/93-229", title := "Décret chargeant le ministre de l’Industrie, des Sciences et de la Technologie de l’application de la Loi", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "C-23.2", 166), ("frontmatter", "C-23.2", 166), ("frontmatter", "gazette", 5874)], defRefs := [] }
theorem instr_11606_internal : internalFaults instr_11606 = [] := by decide
theorem instr_11606_external : externalFaults chaptersFR instr_11606 = [("frontmatter", "gazette")] := by decide
theorem instr_11606_defrefs : defRefFaults instr_11606 = [] := by decide

def instr_11607 : Instr := { chapter := "TR/93-232", title := "Décret désignant le ministre des Communications comme ministre pour l’application de l’article 47 de la Loi", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-33.01", 746), ("frontmatter", "P-33.01", 746), ("frontmatter", "P-33.01", 746)], defRefs := [] }
theorem instr_11607_internal : internalFaults instr_11607 = [] := by decide
theorem instr_11607_external : externalFaults chaptersFR instr_11607 = [] := by decide
theorem instr_11607_defrefs : defRefFaults instr_11607 = [] := by decide

def instr_11608 : Instr := { chapter := "TR/93-234", title := "Décret chargeant le ministre de l’Industrie, des Sciences et de la Technologie de l’application de la Loi sur le Conseil de recherches en sciences naturelles et en génie et de l’administration du Conseil de recherches en sciences naturelles et en génie aux fins de la Loi sur la gestion des finances publiques", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "N-21", 627), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11608_internal : internalFaults instr_11608 = [] := by decide
theorem instr_11608_external : externalFaults chaptersFR instr_11608 = [] := by decide
theorem instr_11608_defrefs : defRefFaults instr_11608 = [] := by decide

def instr_11609 : Instr := { chapter := "TR/93-235", title := "Décret chargeant le ministre de l’Industrie, des Sciences et de la Technologie de l’application de la Loi sur le Conseil national de recherches et de l’administration du Conseil national de recherches du Canada aux fins de la Loi sur la gestion des finances publiques", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "N-15", 608), ("frontmatter", "F-11", 383), ("frontmatter", "N-15", 608), ("frontmatter", "F-11", 383), ("frontmatter", "gazette", 5874), ("frontmatter", "N-15", 608), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11609_internal : internalFaults instr_11609 = [] := by decide
theorem instr_11609_external : externalFaults chaptersFR instr_11609 = [("frontmatter", "gazette")] := by decide
theorem instr_11609_defrefs : defRefFaults instr_11609 = [] := by decide

def instr_11610 : Instr := { chapter := "TR/93-238", title := "Décret transférant du ministre de l’Industrie, des Sciences et de la Technologie au ministre de la Santé nationale et du Bien-être social l’ensemble des attributions conférées au ministre de l’Industrie, des Sciences et de la Technologie par la Loi sur le contrôle des renseignements relatifs aux matières dangereuses", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752), ("frontmatter", "gazette", 5874), ("frontmatter", "P-34", 752), ("frontmatter", "H-2.7", 458)], defRefs := [] }
theorem instr_11610_internal : internalFaults instr_11610 = [] := by decide
theorem instr_11610_external : externalFaults chaptersFR instr_11610 = [("frontmatter", "gazette")] := by decide
theorem instr_11610_defrefs : defRefFaults instr_11610 = [] := by decide

def instr_11611 : Instr := { chapter := "TR/93-240", title := "Décret sur la renonciation aux terres réservées à la couronne (lac Prosperous, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11611_internal : internalFaults instr_11611 = [] := by decide
theorem instr_11611_external : externalFaults chaptersFR instr_11611 = [] := by decide
theorem instr_11611_defrefs : defRefFaults instr_11611 = [] := by decide

def instr_11612 : Instr := { chapter := "TR/93-255", title := "Décret sur les pays désignés (Conseil canadien des normes)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)"] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "S-16", 839), ("frontmatter", "S-16", 839), ("frontmatter", "TR/93-255", 5737), ("frontmatter", "", 5874), ("body:1", "TR/93-255", 5737), ("body:2", "S-16", 839), ("body:2", "C-10.65", 122)], defRefs := [("body:2", "Accord", 0)] }
theorem instr_11612_internal : internalFaults instr_11612 = [] := by decide
theorem instr_11612_external : externalFaults chaptersFR instr_11612 = [("frontmatter", "")] := by decide
theorem instr_11612_defrefs : defRefFaults instr_11612 = [("body:2", "Accord")] := by decide

def instr_11613 : Instr := { chapter := "TR/93-27", title := "Décret sur la renonciation aux terres réservées à la Couronne (Kam, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11613_internal : internalFaults instr_11613 = [] := by decide
theorem instr_11613_external : externalFaults chaptersFR instr_11613 = [] := by decide
theorem instr_11613_defrefs : defRefFaults instr_11613 = [] := by decide

def instr_11614 : Instr := { chapter := "TR/93-30", title := "Décret ordonnant que certains documents ne soient plus préparés", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "I-6", 518), ("frontmatter", "", 5874), ("frontmatter", "V-1", 926), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "T-18", 899)], defRefs := [] }
theorem instr_11614_internal : internalFaults instr_11614 = [] := by decide
theorem instr_11614_external : externalFaults chaptersFR instr_11614 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11614_defrefs : defRefFaults instr_11614 = [] := by decide

def instr_11615 : Instr := { chapter := "TR/93-32", title := "Décret autorisant le ministre des Communications à prescrire des frais", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11615_internal : internalFaults instr_11615 = [] := by decide
theorem instr_11615_external : externalFaults chaptersFR instr_11615 = [] := by decide
theorem instr_11615_defrefs : defRefFaults instr_11615 = [] := by decide

def instr_11616 : Instr := { chapter := "TR/93-42", title := "Décret de 1992 sur la remise de l’impôt payable sur les allocations familiales du Québec", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:Act"] }, { ctx := "body", label := "3", subs := ["p:a)", "sp:(i)", "cl:(A)", "cl:(B)", "sp:(ii)", "p:b)", "sp:(i)", "sp:(ii)"] }], defs := ["Act"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/93-42", 5741), ("body:1", "TR/93-42", 5741), ("body:2", "I-3.3", 505), ("body:3", "", 5874), ("body:3", "", 5874), ("body:3", "", 5874)], defRefs := [] }
theorem instr_11616_internal : internalFaults instr_11616 = [] := by decide
theorem instr_11616_external : externalFaults chaptersFR instr_11616 = [("body:3", ""), ("body:3", ""), ("body:3", "")] := by decide
theorem instr_11616_defrefs : defRefFaults instr_11616 = [] := by decide

def instr_11617 : Instr := { chapter := "TR/93-44", title := "Décret de remise de l’impôt sur le revenu visant les Indiens", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:Indian settlement", "def:Indian", "def:Act", "def:reserve", "p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "3", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)", "p:a)", "p:b)", "ss:(3)", "p:« a)"] }, { ctx := "body", label := "4", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)", "p:a)", "p:b)", "ss:(3)"] }, { ctx := "body", label := "5", subs := [] }], defs := ["Indian settlement", "Indian", "Act", "reserve"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("body:1", "TR/93-44", 5742), ("body:2", "TR/92-102", 5666), ("body:2", "I-5", 516), ("body:2", "I-3.3", 505), ("body:2", "I-5", 516), ("body:2", "", 5874), ("body:2", "S-6.6", 860), ("body:4", "I-5", 516)], defRefs := [] }
theorem instr_11617_internal : internalFaults instr_11617 = [] := by decide
theorem instr_11617_external : externalFaults chaptersFR instr_11617 = [("frontmatter", ""), ("body:2", "")] := by decide
theorem instr_11617_defrefs : defRefFaults instr_11617 = [] := by decide

def instr_11618 : Instr := { chapter := "TR/93-52", title := "Décret attribuant au ministre de l’Énergie, des Mines et des Ressources les attributions du ministre de l’Industrie, des Sciences et de la Technologie qui sont dévolues en vertu des articles 9 et 15 de la Loi sur le ministère de l’Industrie, des Sciences et de la Technologie concernant le Projet de développement Hibernia", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11618_internal : internalFaults instr_11618 = [] := by decide
theorem instr_11618_external : externalFaults chaptersFR instr_11618 = [("frontmatter", "")] := by decide
theorem instr_11618_defrefs : defRefFaults instr_11618 = [] := by decide

def instr_11619 : Instr := { chapter := "TR/93-53", title := "Règles de 1993 de la Cour d’appel du Yukon pour les appels en matière criminelle", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "1.1", subs := ["ss:(1)", "def:appeal", "def:appellant", "def:notice of appeal", "def:court", "def:defendant", "def:file", "def:registrar", "p:a)", "p:b)", "def:respondent", "p:a)", "p:b)", "def:justice", "def:order under appeal", "ss:(2)"] }, { ctx := "body", label := "2", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)"] }, { ctx := "body", label := "3", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "4", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "5", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)", "ss:(6)", "p:a)", "p:b)", "ss:(7)"] }, { ctx := "body", label := "6", subs := [] }, { ctx := "body", label := "7", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "8", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "p:a)", "p:b)", "p:c)", "ss:(4)", "ss:(5)", "ss:(6)", "p:a)", "p:b)", "ss:(7)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "p:g)", "ss:(8)", "p:a)", "p:b)", "p:c)", "ss:(9)", "p:a)", "p:b)", "p:c)", "p:d)", "sp:(i)", "sp:(ii)", "p:e)", "cont:", "p:f)", "p:g)", "p:h)", "ss:(10)", "p:a)", "p:b)", "cont:", "ss:(11)"] }, { ctx := "body", label := "9", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)"] }, { ctx := "body", label := "10", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)", "ss:(6)", "p:a)", "p:b)", "ss:(7)"] }, { ctx := "body", label := "11", subs := [] }, { ctx := "body", label := "12", subs := [] }, { ctx := "body", label := "13", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)", "p:a)", "p:b)", "ss:(3)", "ss:(4)", "p:a)", "p:b)"] }, { ctx := "body", label := "14", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)"] }, { ctx := "body", label := "15", subs := ["ss:(1)", "ss:(2)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "ss:(3)"] }, { ctx := "body", label := "16", subs := [] }, { ctx := "body", label := "17", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "p:a)", "p:b)"] }, { ctx := "body", label := "18", subs := [] }, { ctx := "body", label := "19", subs := ["ss:(1)", "ss:(2)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "ss:(3)", "ss:(4)", "ss:(5)", "p:a)", "p:b)", "ss:(6)"] }, { ctx := "body", label := "20", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "ss:(2)", "ss:(3)", "ss:(4)"] }, { ctx := "body", label := "21", subs := [] }, { ctx := "body", label := "22", subs := [] }], defs := ["appeal", "appellant", "notice of appeal", "court", "defendant", "file", "registrar", "respondent", "justice", "order under appeal"], internalRefs := [], externalRefs := [("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "TR/93-53", 5744), ("frontmatter", "gazette", 5874), ("frontmatter", "gazette", 5874), ("body:1", "TR/93-53", 5744), ("body:1.1", "C-46", 244), ("body:2", "", 5874), ("body:2", "", 5874), ("body:19", "C-46", 244), ("body:20", "C-46", 244), ("body:20", "C-46", 244), ("body:21", "", 5874), ("body:21", "", 5874)], defRefs := [] }
theorem instr_11619_internal : internalFaults instr_11619 = [] := by decide
theorem instr_11619_external : externalFaults chaptersFR instr_11619 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "gazette"), ("frontmatter", "gazette"), ("body:2", ""), ("body:2", ""), ("body:21", ""), ("body:21", "")] := by decide
theorem instr_11619_defrefs : defRefFaults instr_11619 = [] := by decide

def instr_11620 : Instr := { chapter := "TR/93-76", title := "Proclamation désignant certains pays comme États admissibles au Programme d’aide à l’instruction militaire", sections := [], defs := [], internalRefs := [], externalRefs := [], defRefs := [] }
theorem instr_11620_internal : internalFaults instr_11620 = [] := by decide
theorem instr_11620_external : externalFaults chaptersFR instr_11620 = [] := by decide
theorem instr_11620_defrefs : defRefFaults instr_11620 = [] := by decide

def instr_11621 : Instr := { chapter := "TR/93-8", title := "Décret autorisant le ministre du Revenu national à prescrire des droits", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11621_internal : internalFaults instr_11621 = [] := by decide
theorem instr_11621_external : externalFaults chaptersFR instr_11621 = [] := by decide
theorem instr_11621_defrefs : defRefFaults instr_11621 = [] := by decide

def instr_11622 : Instr := { chapter := "TR/93-80", title := "Décret de remise de certains frais d’entreposage (1993)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "3", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("body:1", "", 5874), ("body:2", "DORS/86-991", 3627)], defRefs := [] }
theorem instr_11622_internal : internalFaults instr_11622 = [] := by decide
theorem instr_11622_external : externalFaults chaptersFR instr_11622 = [("frontmatter", ""), ("body:1", "")] := by decide
theorem instr_11622_defrefs : defRefFaults instr_11622 = [] := by decide

def instr_11623 : Instr := { chapter := "TR/93-81", title := "Décret sur la désignation des administrateurs généraux de l’administration publique fédérale (Loi sur le Service canadien du renseignement de sécurité)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "C-23", 171)], defRefs := [] }
theorem instr_11623_internal : internalFaults instr_11623 = [] := by decide
theorem instr_11623_external : externalFaults chaptersFR instr_11623 = [] := by decide
theorem instr_11623_defrefs : defRefFaults instr_11623 = [] := by decide

def instr_11624 : Instr := { chapter := "TR/93-98", title := "Décret transférant du ministre de la Santé nationale et du Bien-être social au ministre du Travail, l’ensemble des attributions relativement au développement économique régional dans la province de Québec et la responsabilité du Bureau fédéral de développement régional (Québec)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11624_internal : internalFaults instr_11624 = [] := by decide
theorem instr_11624_external : externalFaults chaptersFR instr_11624 = [] := by decide
theorem instr_11624_defrefs : defRefFaults instr_11624 = [] := by decide

def instr_11625 : Instr := { chapter := "TR/94-106", title := "Décret autorisant le ministre des Communications à fixer des prix (Archives nationales du Canada)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("frontmatter", "gazette", 5874), ("body:1", "", 5874)], defRefs := [] }
theorem instr_11625_internal : internalFaults instr_11625 = [] := by decide
theorem instr_11625_external : externalFaults chaptersFR instr_11625 = [("frontmatter", ""), ("frontmatter", "gazette"), ("body:1", "")] := by decide
theorem instr_11625_defrefs : defRefFaults instr_11625 = [] := by decide

def instr_11626 : Instr := { chapter := "TR/94-113", title := "Décret sur la renonciation aux terres réservées à la Couronne (Yellowknife, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11626_internal : internalFaults instr_11626 = [] := by decide
theorem instr_11626_external : externalFaults chaptersFR instr_11626 = [] := by decide
theorem instr_11626_defrefs : defRefFaults instr_11626 = [] := by decide

def instr_11627 : Instr := { chapter := "TR/94-130", title := "Décret sur la renonciation à des terres réservées à la Couronne (Fleuve Mackenzie, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11627_internal : internalFaults instr_11627 = [] := by decide
theorem instr_11627_external : externalFaults chaptersFR instr_11627 = [] := by decide
theorem instr_11627_defrefs : defRefFaults instr_11627 = [] := by decide

def instr_11628 : Instr := { chapter := "TR/94-143", title := "Décret modifiant la décision CRTC 94-19", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-3.4", 904), ("frontmatter", "T-3.4", 904), ("frontmatter", "T-3.4", 904), ("frontmatter", "T-3.4", 904)], defRefs := [] }
theorem instr_11628_internal : internalFaults instr_11628 = [] := by decide
theorem instr_11628_external : externalFaults chaptersFR instr_11628 = [] := by decide
theorem instr_11628_defrefs : defRefFaults instr_11628 = [] := by decide

def instr_11629 : Instr := { chapter := "TR/94-147", title := "Décret autorisant le ministre de l’Agriculture à prescrire des frais", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11629_internal : internalFaults instr_11629 = [] := by decide
theorem instr_11629_external : externalFaults chaptersFR instr_11629 = [] := by decide
theorem instr_11629_defrefs : defRefFaults instr_11629 = [] := by decide

def instr_11630 : Instr := { chapter := "TR/94-18", title := "Décret chargeant le ministre de l’Industrie, des Sciences et de la Technologie de l’application de la Loi sur le Conseil de recherches en sciences humaines et de l’administration du Conseil de recherches en sciences humaines aux fins de la Loi sur la gestion des finances publiques", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "S-12", 823), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11630_internal : internalFaults instr_11630 = [] := by decide
theorem instr_11630_external : externalFaults chaptersFR instr_11630 = [] := by decide
theorem instr_11630_defrefs : defRefFaults instr_11630 = [] := by decide

def instr_11631 : Instr := { chapter := "TR/94-28", title := "Décret soustrayant certaines terres à l’aliénation (Grand lac des Esclaves, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11631_internal : internalFaults instr_11631 = [] := by decide
theorem instr_11631_external : externalFaults chaptersFR instr_11631 = [] := by decide
theorem instr_11631_defrefs : defRefFaults instr_11631 = [] := by decide

def instr_11632 : Instr := { chapter := "TR/94-34", title := "Décret ordonnant que certains documents ne soient plus préparés", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "S-19", 842), ("frontmatter", "C-44.6", 236), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "S-13", 825), ("frontmatter", "", 5874), ("frontmatter", "L-2", 547), ("frontmatter", "L-2", 547), ("frontmatter", "L-2", 547), ("frontmatter", "L-2", 547), ("frontmatter", "P-14.6", 700), ("frontmatter", "P-14.6", 700), ("frontmatter", "C-22", 164), ("frontmatter", "", 5874), ("frontmatter", "C-23.2", 166), ("frontmatter", "A-13.7", 21)], defRefs := [] }
theorem instr_11632_internal : internalFaults instr_11632 = [] := by decide
theorem instr_11632_external : externalFaults chaptersFR instr_11632 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11632_defrefs : defRefFaults instr_11632 = [] := by decide

def instr_11633 : Instr := { chapter := "TR/94-39", title := "Décret de remise des droits pour le recouvrement des coûts de la Commission de contrôle de l’énergie atomique", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := ["p:a)", "sp:(i)", "sp:(ii)", "p:b)", "sp:(i)", "sp:(ii)", "p:c)", "sp:(i)", "sp:(ii)"] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/94-39", 5758), ("body:1", "TR/94-39", 5758), ("body:2", "", 5874), ("body:3", "", 5874), ("body:3", "", 5874), ("body:4", "", 5874), ("body:4", "", 5874), ("body:4", "", 5874), ("body:4", "", 5874)], defRefs := [] }
theorem instr_11633_internal : internalFaults instr_11633 = [] := by decide
theorem instr_11633_external : externalFaults chaptersFR instr_11633 = [("body:2", ""), ("body:3", ""), ("body:3", ""), ("body:4", ""), ("body:4", ""), ("body:4", ""), ("body:4", "")] := by decide
theorem instr_11633_defrefs : defRefFaults instr_11633 = [] := by decide

def instr_11634 : Instr := { chapter := "TR/94-4", title := "Proclamation avisant l’entrée en vigueur le 1er janvier 1994 de l’Accord sur la sécurité sociale entre Jersey, Guernesey et le Canada", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11634_internal : internalFaults instr_11634 = [] := by decide
theorem instr_11634_external : externalFaults chaptersFR instr_11634 = [("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11634_defrefs : defRefFaults instr_11634 = [] := by decide

def instr_11635 : Instr := { chapter := "TR/94-47", title := "Décret de remise visant les droits fonciers issus de traités (Saskatchewan)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:framework agreement", "def:specific agreement", "p:a)", "p:b)", "p:c)", "def:band", "def:Act", "def:land"] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := ["p:a)", "p:b)", "p:c)"] }], defs := ["framework agreement", "specific agreement", "band", "Act", "land"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/94-47", 5760), ("body:2", "E-15", 335), ("body:4", "F-11", 383)], defRefs := [] }
theorem instr_11635_internal : internalFaults instr_11635 = [] := by decide
theorem instr_11635_external : externalFaults chaptersFR instr_11635 = [] := by decide
theorem instr_11635_defrefs : defRefFaults instr_11635 = [] := by decide

def instr_11636 : Instr := { chapter := "TR/94-5", title := "Proclamation avisant l’entrée en vigueur le 1er janvier 1994 de l’Accord sur la sécurité sociale entre le Canada et Antigua et Barbuda", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11636_internal : internalFaults instr_11636 = [] := by decide
theorem instr_11636_external : externalFaults chaptersFR instr_11636 = [("frontmatter", "")] := by decide
theorem instr_11636_defrefs : defRefFaults instr_11636 = [] := by decide

def instr_11637 : Instr := { chapter := "TR/94-56", title := "Arrêté autorisant le ministre des Transports à fixer le prix à payer (communications navire-terre)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11637_internal : internalFaults instr_11637 = [] := by decide
theorem instr_11637_external : externalFaults chaptersFR instr_11637 = [] := by decide
theorem instr_11637_defrefs : defRefFaults instr_11637 = [] := by decide

def instr_11638 : Instr := { chapter := "TR/94-57", title := "Arrêté autorisant le ministre des Transports à fixer le prix à payer (embarcations de plaisance)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11638_internal : internalFaults instr_11638 = [] := by decide
theorem instr_11638_external : externalFaults chaptersFR instr_11638 = [] := by decide
theorem instr_11638_defrefs : defRefFaults instr_11638 = [] := by decide

def instr_11639 : Instr := { chapter := "TR/94-6", title := "Proclamation avisant l’entrée en vigueur le 1er janvier 1994 de l’Accord sur la sécurité sociale entre le Canada et la Fédération de Saint-Kitts-et-Nevis", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11639_internal : internalFaults instr_11639 = [] := by decide
theorem instr_11639_external : externalFaults chaptersFR instr_11639 = [("frontmatter", "")] := by decide
theorem instr_11639_defrefs : defRefFaults instr_11639 = [] := by decide

def instr_11640 : Instr := { chapter := "TR/94-61", title := "Décret désignant la région de la capitale nationale comme lieu au Canada où siègera la Table ronde nationale sur l’environnement et l’économie au Canada", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "N-16.4", 610), ("frontmatter", "N-16.4", 610)], defRefs := [] }
theorem instr_11640_internal : internalFaults instr_11640 = [] := by decide
theorem instr_11640_external : externalFaults chaptersFR instr_11640 = [] := by decide
theorem instr_11640_defrefs : defRefFaults instr_11640 = [] := by decide

def instr_11641 : Instr := { chapter := "TR/94-62", title := "Décret sur la Médaille canadienne des Volontaires", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:common-law partner", "def:Medal", "def:World War II", "def:active service", "def:survivor", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)"] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := ["ss:(1)", "p:a)", "sp:(i)", "sp:(ii)", "sp:(iii)", "p:b)", "p:c)", "p:d)", "sp:(i)", "sp:(ii)", "p:e)", "p:f)", "sp:(i)", "sp:(ii)", "p:g)", "sp:(i)", "sp:(ii)", "p:h)", "sp:(i)", "sp:(ii)", "sp:(iii)", "p:i)", "sp:(i)", "sp:(ii)", "p:j)", "sp:(i)", "sp:(ii)", "p:j.1)", "sp:(i)", "sp:(ii)", "sp:(iii)", "p:k)", "p:l)", "p:m)", "ss:(2)"] }, { ctx := "body", label := "6", subs := ["p:a)", "p:b)", "p:c)", "p:d)"] }, { ctx := "body", label := "7", subs := ["p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "8", subs := [] }, { ctx := "body", label := "9", subs := ["p:a)", "sp:(i)", "sp:(ii)", "p:b)"] }, { ctx := "body", label := "10", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)"] }, { ctx := "body", label := "11", subs := [] }, { ctx := "body", label := "12", subs := [] }, { ctx := "body", label := "13", subs := [] }, { ctx := "body", label := "14", subs := [] }, { ctx := "body", label := "15", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "16", subs := ["p:a)", "p:b)"] }], defs := ["common-law partner", "Medal", "World War II", "active service", "survivor"], internalRefs := [], externalRefs := [("frontmatter", "", 5874), ("frontmatter", "TR/94-62", 5766), ("body:1", "TR/94-62", 5766), ("body:5", "P-6", 764), ("body:5", "W-3", 941), ("body:14", "", 5874)], defRefs := [] }
theorem instr_11641_internal : internalFaults instr_11641 = [] := by decide
theorem instr_11641_external : externalFaults chaptersFR instr_11641 = [("frontmatter", ""), ("body:14", "")] := by decide
theorem instr_11641_defrefs : defRefFaults instr_11641 = [] := by decide

def instr_11642 : Instr := { chapter := "TR/94-70", title := "Décret de remise visant les Indiens et la bande Webequie de l’établissement indien de Webequie", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:band", "def:Webequie Indian Settlement", "def:Indian", "def:reserve"] }, { ctx := "body", label := "3", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "6", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "7", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "8", subs := [] }], defs := ["band", "Webequie Indian Settlement", "Indian", "reserve"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/94-70", 5767), ("body:1", "TR/94-70", 5767), ("body:2", "I-5", 516), ("body:2", "I-5", 516), ("body:2", "I-5", 516), ("body:3", "I-3.3", 505), ("body:3", "I-3.3", 505), ("body:4", "I-3.3", 505), ("body:5", "E-15", 335), ("body:5", "E-15", 335)], defRefs := [] }
theorem instr_11642_internal : internalFaults instr_11642 = [] := by decide
theorem instr_11642_external : externalFaults chaptersFR instr_11642 = [] := by decide
theorem instr_11642_defrefs : defRefFaults instr_11642 = [] := by decide

def instr_11643 : Instr := { chapter := "TR/94-71", title := "Décret de remise visant les Indiens et la bande War Lake First Nation de l’établissement indien d’Ilford", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:band", "def:Ilford Indian Settlement", "def:Indian", "def:reserve"] }, { ctx := "body", label := "3", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "6", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "7", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "8", subs := [] }], defs := ["band", "Ilford Indian Settlement", "Indian", "reserve"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/94-71", 5768), ("body:1", "TR/94-71", 5768), ("body:2", "I-5", 516), ("body:2", "I-5", 516), ("body:2", "I-5", 516), ("body:3", "I-3.3", 505), ("body:3", "I-3.3", 505), ("body:4", "I-3.3", 505), ("body:5", "E-15", 335), ("body:5", "E-15", 335)], defRefs := [] }
theorem instr_11643_internal : internalFaults instr_11643 = [] := by decide
theorem instr_11643_external : externalFaults chaptersFR instr_11643 = [] := by decide
theorem instr_11643_defrefs : defRefFaults instr_11643 = [] := by decide

def instr_11644 : Instr := { chapter := "TR/94-8", title := "Décret désignant le ministre du Commerce extérieur à titre de ministre chargé de l’application des articles 1 à 9 et des parties I et III de la Loi", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "N-23.8", 635), ("frontmatter", "N-23.8", 635)], defRefs := [] }
theorem instr_11644_internal : internalFaults instr_11644 = [] := by decide
theorem instr_11644_external : externalFaults chaptersFR instr_11644 = [] := by decide
theorem instr_11644_defrefs : defRefFaults instr_11644 = [] := by decide

def instr_11645 : Instr := { chapter := "TR/94-87", title := "Décret autorisant le ministre des Communications à fixer le prix des services fournis par la Bibliothèque nationale", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["p:a)", "p:b)", "p:c)", "p:d)"] }, { ctx := "body", label := "3", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "P-34", 752), ("frontmatter", "gazette", 5874), ("frontmatter", "F-11", 383), ("frontmatter", "gazette", 5874), ("frontmatter", "gazette", 5874), ("frontmatter", "gazette", 5874), ("frontmatter", "gazette", 5874), ("frontmatter", "TR/94-87", 5770), ("body:1", "", 5874), ("body:3", "", 5874)], defRefs := [] }
theorem instr_11645_internal : internalFaults instr_11645 = [] := by decide
theorem instr_11645_external : externalFaults chaptersFR instr_11645 = [("frontmatter", "gazette"), ("frontmatter", "gazette"), ("frontmatter", "gazette"), ("frontmatter", "gazette"), ("frontmatter", "gazette"), ("body:1", ""), ("body:3", "")] := by decide
theorem instr_11645_defrefs : defRefFaults instr_11645 = [] := by decide

def instr_11646 : Instr := { chapter := "TR/95-102", title := "Décret transférant au ministre du Revenu national les attributions conférées au ministre de l’Industrie par la Loi sur la cession du droit au remboursement en matière d’impôt", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "I-9.2", 526), ("frontmatter", "T-3", 905), ("frontmatter", "gazette", 5874), ("frontmatter", "P-34", 752), ("frontmatter", "T-3", 905)], defRefs := [] }
theorem instr_11646_internal : internalFaults instr_11646 = [] := by decide
theorem instr_11646_external : externalFaults chaptersFR instr_11646 = [("frontmatter", "gazette")] := by decide
theorem instr_11646_defrefs : defRefFaults instr_11646 = [] := by decide

def instr_11647 : Instr := { chapter := "TR/95-112", title := "Proclamation avisant l’entrée en vigueur le 1er octobre 1995 de la Convention de sécurité sociale entre le Canada et la Confédération suisse", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688)], defRefs := [] }
theorem instr_11647_internal : internalFaults instr_11647 = [] := by decide
theorem instr_11647_external : externalFaults chaptersFR instr_11647 = [("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11647_defrefs : defRefFaults instr_11647 = [] := by decide

def instr_11648 : Instr := { chapter := "TR/95-118", title := "Proclamation avisant l’entrée en vigueur le 1er décembre 1995 des Arrangements Codifiés sur la sécurité sociale entre le Canada et le Royaume-Uni", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688)], defRefs := [] }
theorem instr_11648_internal : internalFaults instr_11648 = [] := by decide
theorem instr_11648_external : externalFaults chaptersFR instr_11648 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11648_defrefs : defRefFaults instr_11648 = [] := by decide

def instr_11649 : Instr := { chapter := "TR/95-122", title := "Décret de remise no 9 visant l’importation temporaire de navires", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "3", subs := ["p:a)", "sp:(i)", "sp:(ii)", "p:b)", "p:c)", "p:d)", "sp:(i)", "sp:(ii)", "sp:(iii)"] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/95-122", 5774), ("body:1", "TR/95-122", 5774), ("body:2", "C-54.011", 262), ("body:2", "E-15", 335), ("body:3", "C-53", 261), ("body:3", "C-54.011", 262), ("body:3", "C-54.011", 262), ("body:3", "E-15", 335)], defRefs := [] }
theorem instr_11649_internal : internalFaults instr_11649 = [] := by decide
theorem instr_11649_external : externalFaults chaptersFR instr_11649 = [] := by decide
theorem instr_11649_defrefs : defRefFaults instr_11649 = [] := by decide

def instr_11650 : Instr := { chapter := "TR/95-126", title := "Décret sur la Médaille du service spécial avec barrette « NATO—OTAN »", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "gazette", 5874)], defRefs := [] }
theorem instr_11650_internal : internalFaults instr_11650 = [] := by decide
theorem instr_11650_external : externalFaults chaptersFR instr_11650 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "gazette")] := by decide
theorem instr_11650_defrefs : defRefFaults instr_11650 = [] := by decide

def instr_11651 : Instr := { chapter := "TR/95-2", title := "Décret autorisant la ministre de l’Énergie, des Mines et des Ressources à prescrire des frais", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11651_internal : internalFaults instr_11651 = [] := by decide
theorem instr_11651_external : externalFaults chaptersFR instr_11651 = [] := by decide
theorem instr_11651_defrefs : defRefFaults instr_11651 = [] := by decide

def instr_11652 : Instr := { chapter := "TR/95-21", title := "Décret de remise visant l’impôt sur le revenu (Régime de pensions du Canada)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "I-3.3", 505), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11652_internal : internalFaults instr_11652 = [] := by decide
theorem instr_11652_external : externalFaults chaptersFR instr_11652 = [] := by decide
theorem instr_11652_defrefs : defRefFaults instr_11652 = [] := by decide

def instr_11653 : Instr := { chapter := "TR/95-22", title := "Proclamation annonçant la nomination du Gouverneur général", sections := [], defs := [], internalRefs := [], externalRefs := [], defRefs := [] }
theorem instr_11653_internal : internalFaults instr_11653 = [] := by decide
theorem instr_11653_external : externalFaults chaptersFR instr_11653 = [] := by decide
theorem instr_11653_defrefs : defRefFaults instr_11653 = [] := by decide

def instr_11654 : Instr := { chapter := "TR/95-23", title := "Décret soustrayant certaines terres à l’aliénation (Région de Kelly Lake, T.N.-O.)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "p:g)", "p:h)"] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908), ("frontmatter", "TR/95-23", 5779), ("frontmatter", "gazette", 5874), ("frontmatter", "", 5874), ("body:1", "TR/95-23", 5779), ("body:2", "S-1.5", 813), ("body:4", "", 5874), ("body:4", "T-7", 908), ("body:4", "C.R.C., ch. 1525", 1181), ("body:4", "T-7", 908), ("body:4", "C.R.C., ch. 1525", 1181), ("body:4", "C.R.C., ch. 1518", 1174), ("body:4", "C.R.C., ch. 1527", 1183), ("body:4", "C-8.5", 296), ("body:4", "C.R.C., ch. 1522", 1178), ("body:4", "C.R.C., ch. 1523", 1179), ("body:4", "", 5874), ("frontmatter", "C.R.C., ch. 1527", 1183), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11654_internal : internalFaults instr_11654 = [] := by decide
theorem instr_11654_external : externalFaults chaptersFR instr_11654 = [("frontmatter", "gazette"), ("frontmatter", ""), ("body:4", ""), ("body:4", ""), ("frontmatter", "")] := by decide
theorem instr_11654_defrefs : defRefFaults instr_11654 = [] := by decide

def instr_11655 : Instr := { chapter := "TR/95-33", title := "Décret de remise de la taxe sur les produits et services (constructeurs)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["def:Act", "def:estimated federal sales tax", "p:a)", "p:b)"] }, { ctx := "body", label := "3", subs := ["p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := ["p:a)", "sp:(i)", "sp:(ii)", "p:b)", "sp:(i)", "sp:(ii)"] }, { ctx := "body", label := "6", subs := ["p:a)", "p:b)", "p:c)"] }], defs := ["Act", "estimated federal sales tax"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/95-33", 5780), ("body:1", "TR/95-33", 5780), ("body:2", "E-15", 335)], defRefs := [] }
theorem instr_11655_internal : internalFaults instr_11655 = [] := by decide
theorem instr_11655_external : externalFaults chaptersFR instr_11655 = [] := by decide
theorem instr_11655_defrefs : defRefFaults instr_11655 = [] := by decide

def instr_11656 : Instr := { chapter := "TR/95-35", title := "Décret transférant du ministère de l’Emploi et de l’Immigration au ministère du Revenu national la responsabilité à l’égard du secteur ayant trait au programme de prestation fiscale pour enfants et du secteur ayant trait aux allocations spéciales prévues par la Loi sur les allocations spéciales pour enfants de l’administration publique qui font partie de la Direction générale des programmes de la sécurité du revenu", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752), ("frontmatter", "gazette", 5874), ("frontmatter", "P-34", 752), ("frontmatter", "C-28.5", 184)], defRefs := [] }
theorem instr_11656_internal : internalFaults instr_11656 = [] := by decide
theorem instr_11656_external : externalFaults chaptersFR instr_11656 = [("frontmatter", "gazette")] := by decide
theorem instr_11656_defrefs : defRefFaults instr_11656 = [] := by decide

def instr_11657 : Instr := { chapter := "TR/95-36", title := "Décret transférant du ministre de l’Emploi et de l’Immigration au ministre du Travail, tous les pouvoirs, devoirs et fonctions du ministère de l’Emploi et de l’Immigration sous certaines attributions", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752), ("frontmatter", "gazette", 5874), ("frontmatter", "P-34", 752), ("frontmatter", "L-2", 547), ("frontmatter", "C-13", 135), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "L-4", 549), ("frontmatter", "G-5", 450), ("frontmatter", "H-2.7", 458), ("frontmatter", "H-5.6", 471), ("frontmatter", "M-6", 588), ("frontmatter", "N-23.6", 633), ("frontmatter", "S-19.6", 841), ("frontmatter", "W-1", 930), ("frontmatter", "W-6.4", 945)], defRefs := [] }
theorem instr_11657_internal : internalFaults instr_11657 = [] := by decide
theorem instr_11657_external : externalFaults chaptersFR instr_11657 = [("frontmatter", "gazette"), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11657_defrefs : defRefFaults instr_11657 = [] := by decide

def instr_11658 : Instr := { chapter := "TR/95-42", title := "Décret confiant au ministre de l’Environnement la gestion de certaines terres domaniales", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "W-9", 953), ("frontmatter", "W-9", 953)], defRefs := [] }
theorem instr_11658_internal : internalFaults instr_11658 = [] := by decide
theorem instr_11658_external : externalFaults chaptersFR instr_11658 = [] := by decide
theorem instr_11658_defrefs : defRefFaults instr_11658 = [] := by decide

def instr_11659 : Instr := { chapter := "TR/95-44", title := "Décret transférant du ministre de l’Agriculture et de l’Agroalimentaire au ministre de la Santé nationale et du Bien-être social l’ensemble des attributions conférées par certaines lois", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752), ("frontmatter", "P-9.01", 769), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11659_internal : internalFaults instr_11659 = [] := by decide
theorem instr_11659_external : externalFaults chaptersFR instr_11659 = [("frontmatter", "")] := by decide
theorem instr_11659_defrefs : defRefFaults instr_11659 = [] := by decide

def instr_11660 : Instr := { chapter := "TR/95-45", title := "Décret transférant du ministère de l’Emploi et de l’Immigration au Bureau de la coordinatrice de la Condition féminine la responsabilité à l’égard du secteur ayant trait au Programme de la promotion de la femme", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11660_internal : internalFaults instr_11660 = [] := by decide
theorem instr_11660_external : externalFaults chaptersFR instr_11660 = [] := by decide
theorem instr_11660_defrefs : defRefFaults instr_11660 = [] := by decide

def instr_11661 : Instr := { chapter := "TR/95-46", title := "Décret transférant du ministère des Transports au ministère des Pêches et des Océans la responsabilité à l’égard de la Garde côtière canadienne à l’exception de la Direction des havres et des ports et les divisions régionales des havres et des ports, la Direction de la réglementation maritime, la Direction des inspections des navires et les divisions régionales des inspections des navires", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11661_internal : internalFaults instr_11661 = [] := by decide
theorem instr_11661_external : externalFaults chaptersFR instr_11661 = [] := by decide
theorem instr_11661_defrefs : defRefFaults instr_11661 = [] := by decide

def instr_11662 : Instr := { chapter := "TR/95-47", title := "Décret désignant la Commission d’enquête sur le déploiement des Forces canadiennes en Somalie comme ministère et le premier ministre comme ministre compétent", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11662_internal : internalFaults instr_11662 = [] := by decide
theorem instr_11662_external : externalFaults chaptersFR instr_11662 = [] := by decide
theorem instr_11662_defrefs : defRefFaults instr_11662 = [] := by decide

def instr_11663 : Instr := { chapter := "TR/95-49", title := "Décret transférant au ministre de l’Industrie du ministre des Finances, les attributions sous certains articles de la Loi", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752), ("frontmatter", "I-9.2", 526)], defRefs := [] }
theorem instr_11663_internal : internalFaults instr_11663 = [] := by decide
theorem instr_11663_external : externalFaults chaptersFR instr_11663 = [] := by decide
theorem instr_11663_defrefs : defRefFaults instr_11663 = [] := by decide

def instr_11664 : Instr := { chapter := "TR/95-52", title := "Décret transférant du ministre des Finances au ministre de la Santé nationale et du Bien-être social et au ministre de l’Emploi et de l’Immigration certaines attributions à l’égard de certains programmes", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11664_internal : internalFaults instr_11664 = [] := by decide
theorem instr_11664_external : externalFaults chaptersFR instr_11664 = [("frontmatter", "")] := by decide
theorem instr_11664_defrefs : defRefFaults instr_11664 = [] := by decide

def instr_11665 : Instr := { chapter := "TR/95-56", title := "Décret confiant au ministre de l’Environnement la gestion de certaines terres domaniales", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "W-9", 953), ("frontmatter", "W-9", 953)], defRefs := [] }
theorem instr_11665_internal : internalFaults instr_11665 = [] := by decide
theorem instr_11665_external : externalFaults chaptersFR instr_11665 = [] := by decide
theorem instr_11665_defrefs : defRefFaults instr_11665 = [] := by decide

def instr_11666 : Instr := { chapter := "TR/95-59", title := "Décret autorisant le solliciteur général du Canada à prescrire des frais", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11666_internal : internalFaults instr_11666 = [] := by decide
theorem instr_11666_external : externalFaults chaptersFR instr_11666 = [] := by decide
theorem instr_11666_defrefs : defRefFaults instr_11666 = [] := by decide

def instr_11667 : Instr := { chapter := "TR/95-62", title := "Décret de remise visant Harbourfront", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["ss:(1)", "def:exchange", "def:Act", "def:transferor corporation", "p:a)", "p:b)", "def:transferor partnership", "p:a)", "p:b)", "ss:(2)"] }, { ctx := "body", label := "3", subs := ["ss:(1)", "p:a)", "sp:(i)", "sp:(ii)", "p:b)", "sp:(i)", "sp:(ii)", "ss:(2)"] }, { ctx := "body", label := "4", subs := ["p:a)", "p:b)", "sp:(i)", "sp:(ii)"] }], defs := ["exchange", "Act", "transferor corporation", "transferor partnership"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/95-62", 5792), ("body:1", "TR/95-62", 5792), ("body:2", "I-3.3", 505)], defRefs := [] }
theorem instr_11667_internal : internalFaults instr_11667 = [] := by decide
theorem instr_11667_external : externalFaults chaptersFR instr_11667 = [] := by decide
theorem instr_11667_defrefs : defRefFaults instr_11667 = [] := by decide

def instr_11668 : Instr := { chapter := "TR/95-64", title := "Proclamation sur la Semaine minière nationale", sections := [], defs := [], internalRefs := [], externalRefs := [], defRefs := [] }
theorem instr_11668_internal : internalFaults instr_11668 = [] := by decide
theorem instr_11668_external : externalFaults chaptersFR instr_11668 = [] := by decide
theorem instr_11668_defrefs : defRefFaults instr_11668 = [] := by decide

def instr_11669 : Instr := { chapter := "TR/95-66", title := "Décret autorisant le ministre des Affaires étrangères à prescrire des frais", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "E-19", 340), ("frontmatter", "gazette", 5874)], defRefs := [] }
theorem instr_11669_internal : internalFaults instr_11669 = [] := by decide
theorem instr_11669_external : externalFaults chaptersFR instr_11669 = [("frontmatter", "gazette")] := by decide
theorem instr_11669_defrefs : defRefFaults instr_11669 = [] := by decide

def instr_11670 : Instr := { chapter := "TR/95-68", title := "Décret de remise concernant l’usine de traitement des eaux usées du Conseil de bande mohawk d’Akwesasne", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("body:1", "TR/95-68", 5795), ("body:2", "E-15", 335)], defRefs := [] }
theorem instr_11670_internal : internalFaults instr_11670 = [] := by decide
theorem instr_11670_external : externalFaults chaptersFR instr_11670 = [("frontmatter", "")] := by decide
theorem instr_11670_defrefs : defRefFaults instr_11670 = [] := by decide

def instr_11671 : Instr := { chapter := "TR/95-69", title := "Décret transférant au ministre des Finances, les attributions du ministre des Affaires indiennes et du Nord canadien en ce qui a trait à l’administration du Programme de paiements de transfert aux gouvernements territoriaux", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11671_internal : internalFaults instr_11671 = [] := by decide
theorem instr_11671_external : externalFaults chaptersFR instr_11671 = [] := by decide
theorem instr_11671_defrefs : defRefFaults instr_11671 = [] := by decide

def instr_11672 : Instr := { chapter := "TR/95-79", title := "Décret désignant l’autorité compétente à l’égard des provinces pour l’application de la Loi", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "S-22.7", 849), ("frontmatter", "S-22.7", 849)], defRefs := [] }
theorem instr_11672_internal : internalFaults instr_11672 = [] := by decide
theorem instr_11672_external : externalFaults chaptersFR instr_11672 = [] := by decide
theorem instr_11672_defrefs : defRefFaults instr_11672 = [] := by decide

def instr_11673 : Instr := { chapter := "TR/95-85", title := "Décret transférant au ministère de l’Agriculture et de l’Agroalimentaire la responsabilité à l’égard du secteur de l’administration publique connu sous le nom de Programme des aliments au détail du ministère de l’Industrie", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11673_internal : internalFaults instr_11673 = [] := by decide
theorem instr_11673_external : externalFaults chaptersFR instr_11673 = [] := by decide
theorem instr_11673_defrefs : defRefFaults instr_11673 = [] := by decide

def instr_11674 : Instr := { chapter := "TR/96-100", title := "Proclamation avisant l’entrée en vigueur le 1er décembre 1996 de l’Accord supplémentaire à l’Accord sur la sécurité sociale entre le Canada et la République d’Autriche", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688)], defRefs := [] }
theorem instr_11674_internal : internalFaults instr_11674 = [] := by decide
theorem instr_11674_external : externalFaults chaptersFR instr_11674 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11674_defrefs : defRefFaults instr_11674 = [] := by decide

def instr_11675 : Instr := { chapter := "TR/96-120", title := "Proclamation modifiant l’Accord sur la sécurité sociale entre le Canada et la République de la Finlande en vigueur à compter du 1er janvier 1997", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11675_internal : internalFaults instr_11675 = [] := by decide
theorem instr_11675_external : externalFaults chaptersFR instr_11675 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11675_defrefs : defRefFaults instr_11675 = [] := by decide

def instr_11676 : Instr := { chapter := "TR/96-16", title := "Décret transférant du ministre des Finances au ministre de l’Industrie l’ensemble des attributions relativement au développement économique régional dans la province de Québec et la responsabilité de l’Agence de développement économique du Canada pour les régions du Québec", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11676_internal : internalFaults instr_11676 = [] := by decide
theorem instr_11676_external : externalFaults chaptersFR instr_11676 = [] := by decide
theorem instr_11676_defrefs : defRefFaults instr_11676 = [] := by decide

def instr_11677 : Instr := { chapter := "TR/96-22", title := "Décret de remise relatif au Régime d’assistance publique du Canada (Colombie-Britannique)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("body:1", "TR/96-22", 5802), ("body:2", "", 5874), ("body:3", "", 5874), ("body:3", "", 5874)], defRefs := [] }
theorem instr_11677_internal : internalFaults instr_11677 = [] := by decide
theorem instr_11677_external : externalFaults chaptersFR instr_11677 = [("frontmatter", ""), ("body:2", ""), ("body:3", ""), ("body:3", "")] := by decide
theorem instr_11677_defrefs : defRefFaults instr_11677 = [] := by decide

def instr_11678 : Instr := { chapter := "TR/96-24", title := "Décret chargeant le ministre de l’Industrie de l’application des articles 11.12 à 11.2 de la Loi", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-13", 894)], defRefs := [] }
theorem instr_11678_internal : internalFaults instr_11678 = [] := by decide
theorem instr_11678_external : externalFaults chaptersFR instr_11678 = [] := by decide
theorem instr_11678_defrefs : defRefFaults instr_11678 = [] := by decide

def instr_11679 : Instr := { chapter := "TR/96-31", title := "Décret transférant au ministère du Revenu national la responsabilité à l’égard du secteur de l’administration publique connu sous le nom de Section des conseils sur les régimes de retraite qui fait partie du Bureau du surintendant des institutions financières", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752)], defRefs := [] }
theorem instr_11679_internal : internalFaults instr_11679 = [] := by decide
theorem instr_11679_external : externalFaults chaptersFR instr_11679 = [] := by decide
theorem instr_11679_defrefs : defRefFaults instr_11679 = [] := by decide

def instr_11680 : Instr := { chapter := "TR/96-32", title := "Proclamation avisant l’entrée en vigueur le 1er mai 1996 de la Convention de sécurité sociale entre le Canada et les États-Unis du Mexique", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11680_internal : internalFaults instr_11680 = [] := by decide
theorem instr_11680_external : externalFaults chaptersFR instr_11680 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11680_defrefs : defRefFaults instr_11680 = [] := by decide

def instr_11681 : Instr := { chapter := "TR/96-36", title := "Proclamation désignant l’érable en tant qu’emblème arboricole du Canada", sections := [], defs := [], internalRefs := [], externalRefs := [], defRefs := [] }
theorem instr_11681_internal : internalFaults instr_11681 = [] := by decide
theorem instr_11681_external : externalFaults chaptersFR instr_11681 = [] := by decide
theorem instr_11681_defrefs : defRefFaults instr_11681 = [] := by decide

def instr_11682 : Instr := { chapter := "TR/96-49", title := "Décret conférant le statut d’administration aéroportuaire désignée à la « Greater Toronto Airports Authority » et désignant la date de cession de l’Aéroport international Lester B. Pearson de Toronto à la « Greater Toronto Airports Authority »", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "A-10.4", 5), ("frontmatter", "A-10.4", 5)], defRefs := [] }
theorem instr_11682_internal : internalFaults instr_11682 = [] := by decide
theorem instr_11682_external : externalFaults chaptersFR instr_11682 = [] := by decide
theorem instr_11682_defrefs : defRefFaults instr_11682 = [] := by decide

def instr_11683 : Instr := { chapter := "TR/96-52", title := "Décret transférant des activités d’inspection des aliments du ministre de la Santé nationale et du Bien-être social au ministre de l’Agriculture et de l’Agroalimentaire et transférant des activités relatives à la salubrité des aliments du ministère de l’Agriculture et de l’Agroalimentaire au ministère de la Santé nationale et du Bien-être social", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "P-34", 752), ("frontmatter", "P-34", 752), ("frontmatter", "F-27", 399)], defRefs := [] }
theorem instr_11683_internal : internalFaults instr_11683 = [] := by decide
theorem instr_11683_external : externalFaults chaptersFR instr_11683 = [] := by decide
theorem instr_11683_defrefs : defRefFaults instr_11683 = [] := by decide

def instr_11684 : Instr := { chapter := "TR/96-55", title := "Proclamation désignant le 21 juin de chaque année comme Journée nationale des Autochtones", sections := [], defs := [], internalRefs := [], externalRefs := [], defRefs := [] }
theorem instr_11684_internal : internalFaults instr_11684 = [] := by decide
theorem instr_11684_external : externalFaults chaptersFR instr_11684 = [] := by decide
theorem instr_11684_defrefs : defRefFaults instr_11684 = [] := by decide

def instr_11685 : Instr := { chapter := "TR/96-66", title := "Décret désignant Charlottetown (Île-du-Prince-Édouard) comme le siège du Tribunal des anciens combattants (révision et appel)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "V-1.6", 924), ("frontmatter", "V-1.6", 924)], defRefs := [] }
theorem instr_11685_internal : internalFaults instr_11685 = [] := by decide
theorem instr_11685_external : externalFaults chaptersFR instr_11685 = [] := by decide
theorem instr_11685_defrefs : defRefFaults instr_11685 = [] := by decide

def instr_11686 : Instr := { chapter := "TR/96-80", title := "Décret de remise d’impôt aux investisseurs, autres que les promoteurs", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "I-3.3", 505)], defRefs := [] }
theorem instr_11686_internal : internalFaults instr_11686 = [] := by decide
theorem instr_11686_external : externalFaults chaptersFR instr_11686 = [] := by decide
theorem instr_11686_defrefs : defRefFaults instr_11686 = [] := by decide

def instr_11687 : Instr := { chapter := "TR/96-82", title := "Décret de remise d’impôt aux investisseurs, autres que les promoteurs", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11687_internal : internalFaults instr_11687 = [] := by decide
theorem instr_11687_external : externalFaults chaptersFR instr_11687 = [] := by decide
theorem instr_11687_defrefs : defRefFaults instr_11687 = [] := by decide

def instr_11688 : Instr := { chapter := "TR/96-84", title := "Décret conférant le statut d’administration aéroportuaire désignée à la « Winnipeg Airports Authority Inc. » et désignant la date de cession de la « Winnipeg International Airport » à la « Winnipeg Airports Authority Inc. »", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "A-10.4", 5), ("frontmatter", "A-10.4", 5)], defRefs := [] }
theorem instr_11688_internal : internalFaults instr_11688 = [] := by decide
theorem instr_11688_external : externalFaults chaptersFR instr_11688 = [] := by decide
theorem instr_11688_defrefs : defRefFaults instr_11688 = [] := by decide

def instr_11689 : Instr := { chapter := "TR/96-85", title := "Décret conférant le statut d’administration aéroportuaire désignée à la « Ottawa Macdonald-Cartier International Airport Authority » et désignant la date de cession de « Ottawa Macdonald-Cartier International Airport » à la « Ottawa Macdonald-Cartier International Airport Authority »", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "A-10.4", 5), ("frontmatter", "A-10.4", 5)], defRefs := [] }
theorem instr_11689_internal : internalFaults instr_11689 = [] := by decide
theorem instr_11689_external : externalFaults chaptersFR instr_11689 = [] := by decide
theorem instr_11689_defrefs : defRefFaults instr_11689 = [] := by decide

def instr_11690 : Instr := { chapter := "TR/96-87", title := "Décret soustrayant certaines terres à l’aliénation (Parc national Wager Bay, T.N.-O.)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "p:g)", "p:h)"] }, { ctx := "body", label := "5", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908), ("frontmatter", "", 5874), ("body:1", "TR/96-87", 5815), ("body:4", "", 5874), ("body:4", "T-7", 908), ("body:4", "C.R.C., ch. 1525", 1181), ("body:4", "T-7", 908), ("body:4", "C.R.C., ch. 1525", 1181), ("body:4", "C.R.C., ch. 1518", 1174), ("body:4", "C.R.C., ch. 1527", 1183), ("body:4", "C-8.5", 296), ("body:4", "C.R.C., ch. 1522", 1178), ("body:4", "C.R.C., ch. 1523", 1179), ("body:4", "", 5874), ("frontmatter", "T-7", 908), ("frontmatter", "C.R.C., ch. 1525", 1181), ("frontmatter", "C.R.C., ch. 1527", 1183), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11690_internal : internalFaults instr_11690 = [] := by decide
theorem instr_11690_external : externalFaults chaptersFR instr_11690 = [("frontmatter", ""), ("body:4", ""), ("body:4", ""), ("frontmatter", "")] := by decide
theorem instr_11690_defrefs : defRefFaults instr_11690 = [] := by decide

def instr_11691 : Instr := { chapter := "TR/96-96", title := "Décret sur la renonciation aux terres réservées à la Couronne (lac Niven, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11691_internal : internalFaults instr_11691 = [] := by decide
theorem instr_11691_external : externalFaults chaptersFR instr_11691 = [] := by decide
theorem instr_11691_defrefs : defRefFaults instr_11691 = [] := by decide

def instr_11692 : Instr := { chapter := "TR/97-104", title := "Décret chargeant le ministre de l’Industrie de l’application de la Loi sur la Banque de développement du Canada et ministre de tutelle de la Banque de développement du Canada aux fins de la Loi sur la gestion des finances publiques", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "B-9.9", 87), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11692_internal : internalFaults instr_11692 = [] := by decide
theorem instr_11692_external : externalFaults chaptersFR instr_11692 = [] := by decide
theorem instr_11692_defrefs : defRefFaults instr_11692 = [] := by decide

def instr_11693 : Instr := { chapter := "TR/97-111", title := "Proclamation avisant l’entrée en vigueur le 1er octobre 1997 du deuxième Accord supplémentaire modifiant l’Accord sur la sécurité sociale entre le Canada et les États-Unis d’Amérique", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11693_internal : internalFaults instr_11693 = [] := by decide
theorem instr_11693_external : externalFaults chaptersFR instr_11693 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11693_defrefs : defRefFaults instr_11693 = [] := by decide

def instr_11694 : Instr := { chapter := "TR/97-127", title := "Décret de remise visant les Indiens et les bandes dans certains établissements indiens (1997)", sections := [{ ctx := "body", label := "1", subs := ["def:band", "def:Indian Settlement", "def:Indian", "def:reserve"] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "4", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "5", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "6", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "7", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "8", subs := [] }, { ctx := "body", label := "9", subs := ["p:a)", "p:b)"] }], defs := ["band", "Indian Settlement", "Indian", "reserve"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/97-127", 5819), ("body:1", "I-5", 516), ("body:1", "I-5", 516), ("body:1", "I-5", 516), ("body:3", "I-3.3", 505), ("body:3", "I-3.3", 505), ("body:4", "I-3.3", 505), ("body:5", "E-15", 335), ("body:5", "E-15", 335)], defRefs := [] }
theorem instr_11694_internal : internalFaults instr_11694 = [] := by decide
theorem instr_11694_external : externalFaults chaptersFR instr_11694 = [] := by decide
theorem instr_11694_defrefs : defRefFaults instr_11694 = [] := by decide

def instr_11695 : Instr := { chapter := "TR/97-133", title := "Règles de procédure de la Cour de justice de l’Ontario en matière criminelle", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "C-46", 244)], defRefs := [] }
theorem instr_11695_internal : internalFaults instr_11695 = [] := by decide
theorem instr_11695_external : externalFaults chaptersFR instr_11695 = [] := by decide
theorem instr_11695_defrefs : defRefFaults instr_11695 = [] := by decide

def instr_11696 : Instr := { chapter := "TR/97-134", title := "Proclamation modifiant l’Accord sur la sécurité sociale entre le Canada et la République hellénique en vigueur à compter du 1er décembre 1997", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11696_internal : internalFaults instr_11696 = [] := by decide
theorem instr_11696_external : externalFaults chaptersFR instr_11696 = [] := by decide
theorem instr_11696_defrefs : defRefFaults instr_11696 = [] := by decide

def instr_11697 : Instr := { chapter := "TR/97-140", title := "Règles de la Cour suprême de la Colombie-Britannique en matière pénale", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "C-46", 244), ("frontmatter", "", 5874), ("frontmatter", "C-46", 244), ("frontmatter", "Y-1", 957), ("frontmatter", "C-46", 244), ("frontmatter", "Y-1", 957)], defRefs := [] }
theorem instr_11697_internal : internalFaults instr_11697 = [] := by decide
theorem instr_11697_external : externalFaults chaptersFR instr_11697 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11697_defrefs : defRefFaults instr_11697 = [] := by decide

def instr_11698 : Instr := { chapter := "TR/97-32", title := "Proclamation déclarant l’Accord sur la sécurité sociale entre le Canada et la République des Philippines en vigueur à compter du 1er mars 1997", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11698_internal : internalFaults instr_11698 = [] := by decide
theorem instr_11698_external : externalFaults chaptersFR instr_11698 = [("frontmatter", "")] := by decide
theorem instr_11698_defrefs : defRefFaults instr_11698 = [] := by decide

def instr_11699 : Instr := { chapter := "TR/97-48", title := "Proclamation déclarant l’Accord sur la sécurité sociale entre le Canada et la Nouvelle-Zélande en vigueur à compter du 1er mai 1997", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688)], defRefs := [] }
theorem instr_11699_internal : internalFaults instr_11699 = [] := by decide
theorem instr_11699_external : externalFaults chaptersFR instr_11699 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11699_defrefs : defRefFaults instr_11699 = [] := by decide

def instr_11700 : Instr := { chapter := "TR/97-49", title := "Proclamation modifiant l’Accord sur la sécurité sociale entre le Canada et l’Espagne en vigueur à compter du 1er mai 1997", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11700_internal : internalFaults instr_11700 = [] := by decide
theorem instr_11700_external : externalFaults chaptersFR instr_11700 = [] := by decide
theorem instr_11700_defrefs : defRefFaults instr_11700 = [] := by decide

def instr_11701 : Instr := { chapter := "TR/97-5", title := "Décret sur la reproduction de la législation fédérale et des décisions des tribunaux de constitution fédérale", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "TR/97-5", 5826)], defRefs := [] }
theorem instr_11701_internal : internalFaults instr_11701 = [] := by decide
theorem instr_11701_external : externalFaults chaptersFR instr_11701 = [] := by decide
theorem instr_11701_defrefs : defRefFaults instr_11701 = [] := by decide

def instr_11702 : Instr := { chapter := "TR/97-93", title := "Décret déclarant inaliénables certaines terres du territoire du Yukon (Première Nation de Dawson, Yuk.)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "4", subs := ["p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "5", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "gazette", 5874), ("body:3", "C.R.C., ch. 1527", 1183), ("body:3", "", 5874), ("body:4", "", 5874), ("body:4", "", 5874), ("body:4", "C-8.5", 296), ("body:4", "T-7", 908), ("body:4", "C.R.C., ch. 1525", 1181)], defRefs := [] }
theorem instr_11702_internal : internalFaults instr_11702 = [] := by decide
theorem instr_11702_external : externalFaults chaptersFR instr_11702 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "gazette"), ("body:3", ""), ("body:4", ""), ("body:4", "")] := by decide
theorem instr_11702_defrefs : defRefFaults instr_11702 = [] := by decide

def instr_11703 : Instr := { chapter := "TR/97-96", title := "Décret sur la sécurité des navires non canadiens", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := [] }, { ctx := "body", label := "6", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "S-9", 874)], defRefs := [] }
theorem instr_11703_internal : internalFaults instr_11703 = [] := by decide
theorem instr_11703_external : externalFaults chaptersFR instr_11703 = [] := by decide
theorem instr_11703_defrefs : defRefFaults instr_11703 = [] := by decide

def instr_11704 : Instr := { chapter := "TR/98-103", title := "Décret confiant à la ministre de l’Environnement la gestion de certaines terres domaniales", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "W-9", 953), ("frontmatter", "W-9", 953)], defRefs := [] }
theorem instr_11704_internal : internalFaults instr_11704 = [] := by decide
theorem instr_11704_external : externalFaults chaptersFR instr_11704 = [] := by decide
theorem instr_11704_defrefs : defRefFaults instr_11704 = [] := by decide

def instr_11705 : Instr := { chapter := "TR/98-120", title := "Proclamation donnant avis que l’Accord entre le Canada et Saint-Vincent et les Grenadines entrera en vigueur à compter du 1er novembre 1998", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11705_internal : internalFaults instr_11705 = [] := by decide
theorem instr_11705_external : externalFaults chaptersFR instr_11705 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11705_defrefs : defRefFaults instr_11705 = [] := by decide

def instr_11706 : Instr := { chapter := "TR/98-3", title := "Décret soustrayant certaines terres à l’aliénation (parc national du Bras-Est-du-Grand-lac-des-Esclaves, Grand lac des Esclaves (T.N.-O.))", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "p:g)", "p:h)"] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "gazette", 5874), ("body:1", "", 5874), ("body:4", "", 5874), ("body:4", "T-7", 908), ("body:4", "C.R.C., ch. 1525", 1181), ("body:4", "T-7", 908), ("body:4", "C.R.C., ch. 1525", 1181), ("body:4", "C.R.C., ch. 1518", 1174), ("body:4", "C.R.C., ch. 1527", 1183), ("body:4", "C-8.5", 296), ("body:4", "C.R.C., ch. 1522", 1178), ("body:4", "C.R.C., ch. 1523", 1179), ("body:4", "", 5874)], defRefs := [] }
theorem instr_11706_internal : internalFaults instr_11706 = [] := by decide
theorem instr_11706_external : externalFaults chaptersFR instr_11706 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "gazette"), ("body:1", ""), ("body:4", ""), ("body:4", "")] := by decide
theorem instr_11706_defrefs : defRefFaults instr_11706 = [] := by decide

def instr_11707 : Instr := { chapter := "TR/98-4", title := "Décret de remise concernant les paiements de secours relatifs aux inondations dans ou près du Bassin de la rivière Rouge au Manitoba", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "I-3.3", 505), ("frontmatter", "C-8", 298), ("frontmatter", "E-5.6", 355), ("frontmatter", "I-3.3", 505)], defRefs := [] }
theorem instr_11707_internal : internalFaults instr_11707 = [] := by decide
theorem instr_11707_external : externalFaults chaptersFR instr_11707 = [] := by decide
theorem instr_11707_defrefs : defRefFaults instr_11707 = [] := by decide

def instr_11708 : Instr := { chapter := "TR/98-49", title := "Proclamation donnant avis que la Convention sur la sécurité sociale entre le gouvernement du Canada et le gouvernement du Royaume-Uni de Grande-Bretagne et d’Irlande du Nord entre en vigueur le 1er avril 1998", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11708_internal : internalFaults instr_11708 = [] := by decide
theorem instr_11708_external : externalFaults chaptersFR instr_11708 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11708_defrefs : defRefFaults instr_11708 = [] := by decide

def instr_11709 : Instr := { chapter := "TR/98-50", title := "Proclamation donnant avis que le Protocole d’entente entre le gouvernement du Canada et le gouvernement du Royaume-Uni de Grande-Bretagne et d’Irlande du Nord concernant la coopération et l’assistance mutuelle en vue de l’administration des programmes de sécurité sociale entre en vigueur le 1er avril 1998", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11709_internal : internalFaults instr_11709 = [] := by decide
theorem instr_11709_external : externalFaults chaptersFR instr_11709 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11709_defrefs : defRefFaults instr_11709 = [] := by decide

def instr_11710 : Instr := { chapter := "TR/98-51", title := "Proclamation donnant avis que l’Entente administrative sur l’assistance mutuelle entrera en vigueur au moment de l’entrée en vigueur du deuxième accord supplémentaire entre le Canada et les États-Unis d’Amérique", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688)], defRefs := [] }
theorem instr_11710_internal : internalFaults instr_11710 = [] := by decide
theorem instr_11710_external : externalFaults chaptersFR instr_11710 = [] := by decide
theorem instr_11710_defrefs : defRefFaults instr_11710 = [] := by decide

def instr_11711 : Instr := { chapter := "TR/98-55", title := "Directive canadienne sur les ordres, décorations et médailles (1998)", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := [] }, { ctx := "body", label := "6", subs := [] }, { ctx := "body", label := "7", subs := [] }, { ctx := "body", label := "8", subs := [] }, { ctx := "body", label := "9", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "TR/98-55", 5836)], defRefs := [] }
theorem instr_11711_internal : internalFaults instr_11711 = [] := by decide
theorem instr_11711_external : externalFaults chaptersFR instr_11711 = [] := by decide
theorem instr_11711_defrefs : defRefFaults instr_11711 = [] := by decide

def instr_11712 : Instr := { chapter := "TR/98-57", title := "Proclamation reconnaissant le service exceptionnel fourni aux Canadiens par les employés de la fonction publique du Canada lors de catastrophes naturelles", sections := [], defs := [], internalRefs := [], externalRefs := [], defRefs := [] }
theorem instr_11712_internal : internalFaults instr_11712 = [] := by decide
theorem instr_11712_external : externalFaults chaptersFR instr_11712 = [] := by decide
theorem instr_11712_defrefs : defRefFaults instr_11712 = [] := by decide

def instr_11713 : Instr := { chapter := "TR/98-59", title := "Décret de remise visant Honeywell", sections := [{ ctx := "body", label := "1", subs := ["def:aircraft", "def:Honeywell", "def:testing equipment", "def:tax"] }, { ctx := "body", label := "2", subs := [] }], defs := ["aircraft", "Honeywell", "testing equipment", "tax"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/98-59", 5838), ("body:1", "E-15", 335)], defRefs := [] }
theorem instr_11713_internal : internalFaults instr_11713 = [] := by decide
theorem instr_11713_external : externalFaults chaptersFR instr_11713 = [] := by decide
theorem instr_11713_defrefs : defRefFaults instr_11713 = [] := by decide

def instr_11714 : Instr := { chapter := "TR/98-62", title := "Proclamation avisant que l’Accord sur la sécurité sociale entre le gouvernement du Canada et le gouvernement de la République du Chili entrera en vigueur le 1er juin 1998", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11714_internal : internalFaults instr_11714 = [] := by decide
theorem instr_11714_external : externalFaults chaptersFR instr_11714 = [] := by decide
theorem instr_11714_defrefs : defRefFaults instr_11714 = [] := by decide

def instr_11715 : Instr := { chapter := "TR/98-78", title := "Règles de procédure en matière criminelle de la Cour suprême des Territoires du Nord-Ouest", sections := [{ ctx := "body", label := "1", subs := ["def:originating process", "def:counsel", "def:Charter", "def:Code", "def:application", "def:Clerk", "def:proceeding", "def:respondent", "def:judge", "def:Chief Justice", "def:prosecutor", "def:solicitor", "def:Attorney General", "def:solicitor of record", "def:Court"] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := [] }, { ctx := "body", label := "6", subs := [] }, { ctx := "body", label := "7", subs := [] }, { ctx := "body", label := "8", subs := [] }, { ctx := "body", label := "9", subs := [] }, { ctx := "body", label := "10", subs := ["p:a)", "p:b)", "sp:(i)", "sp:(ii)"] }, { ctx := "body", label := "11", subs := ["p:a)", "p:b)", "p:c)", "sp:(i)", "sp:(ii)", "sp:(iii)", "sp:(iv)", "sp:(v)", "sp:(vi)"] }, { ctx := "body", label := "12", subs := [] }, { ctx := "body", label := "13", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "14", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "15", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "16", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)"] }, { ctx := "body", label := "17", subs := [] }, { ctx := "body", label := "18", subs := [] }, { ctx := "body", label := "19", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "p:e)"] }, { ctx := "body", label := "20", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)"] }, { ctx := "body", label := "21", subs := [] }, { ctx := "body", label := "22", subs := [] }, { ctx := "body", label := "23", subs := [] }, { ctx := "body", label := "24", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "25", subs := [] }, { ctx := "body", label := "26", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "p:a)", "p:b)"] }, { ctx := "body", label := "27", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)"] }, { ctx := "body", label := "28", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "29", subs := [] }, { ctx := "body", label := "30", subs := ["ss:(1)", "p:a)", "p:b)", "sp:(i)", "sp:(ii)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "31", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "ss:(2)"] }, { ctx := "body", label := "32", subs := ["ss:(1)", "ss:(2)", "p:a)", "p:b)", "p:c)", "p:d)", "ss:(3)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "sp:(i)", "sp:(ii)", "ss:(4)", "ss:(5)"] }, { ctx := "body", label := "33", subs := [] }, { ctx := "body", label := "34", subs := [] }, { ctx := "body", label := "35", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "36", subs := [] }, { ctx := "body", label := "37", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)", "ss:(3)", "p:a)", "p:b)", "ss:(4)", "ss:(5)", "ss:(6)"] }, { ctx := "body", label := "38", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "39", subs := [] }, { ctx := "body", label := "40", subs := [] }, { ctx := "body", label := "41", subs := [] }, { ctx := "body", label := "42", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "p:d)", "ss:(2)"] }, { ctx := "body", label := "43", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "44", subs := [] }, { ctx := "body", label := "45", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)", "ss:(3)", "ss:(4)"] }, { ctx := "body", label := "46", subs := ["p:a)", "p:b)", "sp:(i)", "cl:(A)", "cl:(B)", "cl:(C)", "sp:(ii)", "p:c)"] }, { ctx := "body", label := "47", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)"] }, { ctx := "body", label := "48", subs := ["ss:(1)", "ss:(2)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "ss:(3)", "ss:(4)"] }, { ctx := "body", label := "49", subs := [] }, { ctx := "body", label := "50", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "51", subs := ["p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "52", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "53", subs := [] }, { ctx := "body", label := "54", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)", "ss:(3)", "ss:(4)"] }, { ctx := "body", label := "55", subs := ["ss:(1)", "ss:(2)", "p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "56", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "57", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "58", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "59", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "p:d)", "ss:(2)"] }, { ctx := "body", label := "60", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "61", subs := [] }, { ctx := "body", label := "62", subs := [] }, { ctx := "body", label := "63", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "64", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "65", subs := ["p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "66", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "67", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "p:e)"] }, { ctx := "body", label := "68", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "69", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "p:d)", "ss:(2)", "p:a)", "p:b)", "p:c)", "ss:(3)"] }, { ctx := "body", label := "70", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "71", subs := [] }, { ctx := "body", label := "72", subs := [] }, { ctx := "body", label := "73", subs := ["ss:(1)", "ss:(2)", "p:a)", "p:b)", "ss:(3)"] }, { ctx := "body", label := "74", subs := ["p:a)", "p:b)", "p:c)", "p:d)"] }, { ctx := "body", label := "75", subs := [] }, { ctx := "body", label := "76", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "77", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "78", subs := [] }, { ctx := "body", label := "79", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "80", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "81", subs := [] }, { ctx := "body", label := "82", subs := [] }, { ctx := "body", label := "83", subs := [] }, { ctx := "body", label := "84", subs := [] }, { ctx := "body", label := "85", subs := ["ss:(1)", "ss:(2)", "p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "86", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "p:g)", "p:h)"] }, { ctx := "body", label := "87", subs := ["p:a)", "p:b)", "p:c)", "p:d)"] }, { ctx := "body", label := "88", subs := [] }, { ctx := "body", label := "89", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)"] }, { ctx := "body", label := "90", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "91", subs := [] }, { ctx := "body", label := "92", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "93", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "94", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "95", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "p:a)", "p:b)", "ss:(4)", "ss:(5)", "ss:(6)"] }, { ctx := "body", label := "96", subs := [] }, { ctx := "body", label := "97", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "98", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)"] }, { ctx := "body", label := "99", subs := [] }, { ctx := "body", label := "100", subs := [] }, { ctx := "body", label := "101", subs := [] }, { ctx := "body", label := "102", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "103", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)"] }, { ctx := "body", label := "104", subs := [] }, { ctx := "body", label := "105", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "106", subs := [] }, { ctx := "body", label := "107", subs := [] }, { ctx := "body", label := "108", subs := ["def:appeal", "def:appellant", "p:a)", "p:b)", "p:c)", "def:appeal court", "def:adjudication", "p:a)", "p:b)", "p:c)", "p:d)", "def:trial court"] }, { ctx := "body", label := "109", subs := [] }, { ctx := "body", label := "110", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "111", subs := ["ss:(1)", "ss:(2)", "p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "ss:(3)", "ss:(4)", "ss:(5)"] }, { ctx := "body", label := "112", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "113", subs := [] }, { ctx := "body", label := "114", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "115", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "116", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)"] }, { ctx := "body", label := "117", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)", "ss:(6)"] }, { ctx := "body", label := "118", subs := ["p:a)", "p:b)", "p:c)", "p:d)"] }, { ctx := "body", label := "119", subs := [] }, { ctx := "body", label := "120", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "121", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)"] }, { ctx := "body", label := "122", subs := ["ss:(1)", "p:a)", "p:b)", "sp:(i)", "sp:(ii)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "123", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "124", subs := [] }, { ctx := "body", label := "125", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)"] }, { ctx := "body", label := "126", subs := [] }, { ctx := "body", label := "127", subs := [] }, { ctx := "body", label := "128", subs := ["ss:(1)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)"] }, { ctx := "body", label := "129", subs := [] }, { ctx := "body", label := "130", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "131", subs := [] }, { ctx := "body", label := "132", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "133", subs := ["ss:(1)", "ss:(2)", "p:a)", "p:b)", "ss:(3)"] }, { ctx := "body", label := "134", subs := [] }, { ctx := "body", label := "135", subs := [] }, { ctx := "body", label := "136", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "137", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)", "ss:(3)", "ss:(4)", "ss:(5)"] }, { ctx := "body", label := "138", subs := [] }, { ctx := "body", label := "139", subs := [] }, { ctx := "body", label := "140", subs := ["p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "141", subs := [] }], defs := ["originating process", "counsel", "Charter", "Code", "application", "Clerk", "proceeding", "respondent", "judge", "Chief Justice", "prosecutor", "solicitor", "Attorney General", "solicitor of record", "Court", "appeal", "appellant", "appeal court", "adjudication", "trial court"], internalRefs := [], externalRefs := [("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "", 5874), ("body:1", "", 5874), ("body:1", "const", 5874), ("body:1", "C-46", 244), ("body:1", "", 5874), ("body:48", "C-46", 244), ("body:65", "const", 5874), ("body:68", "", 5874), ("body:131", "I-21", 504), ("body:140", "", 5874), ("body:140", "", 5874), ("body:140", "", 5874), ("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244), ("frontmatter", "C-46", 244)], defRefs := [] }
theorem instr_11715_internal : internalFaults instr_11715 = [] := by decide
theorem instr_11715_external : externalFaults chaptersFR instr_11715 = [("frontmatter", ""), ("body:1", ""), ("body:1", "const"), ("body:1", ""), ("body:65", "const"), ("body:68", ""), ("body:140", ""), ("body:140", ""), ("body:140", "")] := by decide
theorem instr_11715_defrefs : defRefFaults instr_11715 = [] := by decide

def instr_11716 : Instr := { chapter := "TR/98-8", title := "Décret de remise relatif à des articles de charité", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/98-8", 5841), ("body:1", "E-15", 335), ("body:1", "C-54.011", 262)], defRefs := [] }
theorem instr_11716_internal : internalFaults instr_11716 = [] := by decide
theorem instr_11716_external : externalFaults chaptersFR instr_11716 = [] := by decide
theorem instr_11716_defrefs : defRefFaults instr_11716 = [] := by decide

def instr_11717 : Instr := { chapter := "TR/98-81", title := "Normes applicables aux appareils de pesage à fonctionnement non automatique (1998)", sections := [{ ctx := "body", label := "1", subs := ["ss:(1)", "def:multi-interval device", "p:a)", "p:b)", "def:multiple range device", "p:a)", "sp:(i)", "sp:(ii)", "p:b)", "def:weight classifier", "def:automatic indicating device", "def:non-automatic indicating device", "def:non-automatic weighing device", "def:initial zero-setting mechanism", "def:auxiliary indicating element", "def:verification scale interval", "def:actual scale interval", "p:a)", "p:b)", "def:metrological function", "p:a)", "p:b)", "p:c)", "def:module", "p:a)", "p:b)", "p:c)", "def:number of verification scale intervals", "def:maximum capacity", "def:on-board weighing system", "ss:(2)"] }, { ctx := "body", label := "2", subs := ["ss:(1)", "ss:(2)", "p:a)", "p:b)"] }, { ctx := "body", label := "3", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := [] }, { ctx := "body", label := "6", subs := [] }, { ctx := "body", label := "7", subs := [] }, { ctx := "body", label := "8", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "9", subs := [] }, { ctx := "body", label := "10", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "11", subs := [] }, { ctx := "body", label := "12", subs := [] }, { ctx := "body", label := "13", subs := [] }, { ctx := "body", label := "14", subs := ["p:a)", "sp:(i)", "sp:(ii)", "p:b)", "sp:(i)", "sp:(ii)", "sp:(iii)"] }, { ctx := "body", label := "15", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "16", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "ss:(2)"] }, { ctx := "body", label := "17", subs := [] }, { ctx := "body", label := "18", subs := ["p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "19", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "20", subs := [] }, { ctx := "body", label := "21", subs := ["ss:(1)", "ss:(2)", "p:a)", "p:b)"] }, { ctx := "body", label := "22", subs := [] }, { ctx := "body", label := "23", subs := ["p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "24", subs := ["ss:(1)", "p:a)", "p:b)", "ss:(2)", "p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "25", subs := [] }, { ctx := "body", label := "26", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "27", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "28", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "29", subs := ["p:a)", "p:b)", "p:c)", "p:d)"] }, { ctx := "body", label := "30", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "31", subs := ["p:a)", "p:b)", "p:c)", "p:d)"] }, { ctx := "body", label := "31.1", subs := [] }, { ctx := "body", label := "32", subs := [] }, { ctx := "body", label := "33", subs := [] }, { ctx := "body", label := "34", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "35", subs := [] }, { ctx := "body", label := "36", subs := [] }, { ctx := "body", label := "37", subs := [] }, { ctx := "body", label := "38", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "39", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "40", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "41", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "42", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "43", subs := [] }, { ctx := "body", label := "44", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "45", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "46", subs := [] }, { ctx := "body", label := "47", subs := [] }, { ctx := "body", label := "48", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "49", subs := ["ss:(1)", "ss:(2)", "p:a)", "sp:(i)", "sp:(ii)", "p:b)", "p:c)", "p:d)", "ss:(3)"] }, { ctx := "body", label := "50", subs := [] }, { ctx := "body", label := "51", subs := ["p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "52", subs := ["p:a)", "p:b)", "sp:(i)", "sp:(ii)", "sp:(iii)"] }, { ctx := "body", label := "53", subs := [] }, { ctx := "body", label := "54", subs := [] }, { ctx := "body", label := "55", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "p:d)", "ss:(2)"] }, { ctx := "body", label := "56", subs := [] }, { ctx := "body", label := "57", subs := [] }, { ctx := "body", label := "58", subs := ["ss:(1)", "ss:(2)"] }, { ctx := "body", label := "59", subs := [] }, { ctx := "body", label := "60", subs := [] }, { ctx := "body", label := "61", subs := [] }, { ctx := "body", label := "62", subs := ["ss:(1)", "ss:(2)", "ss:(3)"] }, { ctx := "body", label := "63", subs := ["ss:(1)", "p:a)", "p:b)", "p:c)", "p:d)", "sp:(i)", "sp:(ii)", "sp:(iii)", "ss:(2)"] }, { ctx := "body", label := "64", subs := [] }, { ctx := "body", label := "65", subs := ["p:a)", "p:b)", "p:c)", "sp:(i)", "sp:(ii)"] }, { ctx := "body", label := "66", subs := [] }, { ctx := "body", label := "67", subs := ["p:a)", "p:b)", "p:c)", "p:d)"] }, { ctx := "body", label := "67.1", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)"] }, { ctx := "body", label := "68", subs := [] }, { ctx := "body", label := "69", subs := [] }], defs := ["multi-interval device", "multiple range device", "weight classifier", "automatic indicating device", "non-automatic indicating device", "non-automatic weighing device", "initial zero-setting mechanism", "auxiliary indicating element", "verification scale interval", "actual scale interval", "metrological function", "module", "number of verification scale intervals", "maximum capacity", "on-board weighing system"], internalRefs := [], externalRefs := [("frontmatter", "W-6", 950), ("frontmatter", "W-6", 950), ("frontmatter", "C.R.C., ch. 1605", 1228), ("frontmatter", "TR/98-81", 5842), ("body:2", "W-6", 950), ("body:10", "W-6", 950), ("body:50", "C.R.C., ch. 1605", 1228), ("body:55", "W-6", 950), ("body:62", "G-10", 434)], defRefs := [] }
theorem instr_11717_internal : internalFaults instr_11717 = [] := by decide
theorem instr_11717_external : externalFaults chaptersFR instr_11717 = [] := by decide
theorem instr_11717_defrefs : defRefFaults instr_11717 = [] := by decide

def instr_11718 : Instr := { chapter := "TR/98-89", title := "Décret autorisant le ministre de l’Environnement à fixer des prix", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "C-15.2", 138), ("frontmatter", "F-11", 383)], defRefs := [] }
theorem instr_11718_internal : internalFaults instr_11718 = [] := by decide
theorem instr_11718_external : externalFaults chaptersFR instr_11718 = [] := by decide
theorem instr_11718_defrefs : defRefFaults instr_11718 = [] := by decide

def instr_11719 : Instr := { chapter := "TR/98-90", title := "Décret de remise concernant la délivrance de certificats rectifiés", sections := [{ ctx := "body", label := "1", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "C-44", 237), ("frontmatter", "TR/98-90", 5844), ("body:1", "", 5874), ("body:1", "C-44", 237)], defRefs := [] }
theorem instr_11719_internal : internalFaults instr_11719 = [] := by decide
theorem instr_11719_external : externalFaults chaptersFR instr_11719 = [("body:1", "")] := by decide
theorem instr_11719_defrefs : defRefFaults instr_11719 = [] := by decide

def instr_11720 : Instr := { chapter := "TR/98-91", title := "Décret sur la renonciation aux terres réservées à la Couronne (baie de Yellowknife, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11720_internal : internalFaults instr_11720 = [] := by decide
theorem instr_11720_external : externalFaults chaptersFR instr_11720 = [] := by decide
theorem instr_11720_defrefs : defRefFaults instr_11720 = [] := by decide

def instr_11721 : Instr := { chapter := "TR/98-92", title := "Décret sur la renonciation aux terres réservées à la Couronne (lac Seepage, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11721_internal : internalFaults instr_11721 = [] := by decide
theorem instr_11721_external : externalFaults chaptersFR instr_11721 = [] := by decide
theorem instr_11721_defrefs : defRefFaults instr_11721 = [] := by decide

def instr_11722 : Instr := { chapter := "TR/98-94", title := "Proclamation donnant avis que la Convention entre le gouvernement du Canada et le Conseil fédéral suisse en vue d’éviter les doubles impositions en matière d’impôts sur le revenu et sur la fortune est entrée en vigueur le 21 avril 1998", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "", 5874), ("frontmatter", "Z-02", 970), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11722_internal : internalFaults instr_11722 = [] := by decide
theorem instr_11722_external : externalFaults chaptersFR instr_11722 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11722_defrefs : defRefFaults instr_11722 = [] := by decide

def instr_11723 : Instr := { chapter := "TR/98-97", title := "Proclamation désignant le dernier dimanche de septembre comme « Jour commémoratif national des policiers et des agents de la paix »", sections := [], defs := [], internalRefs := [], externalRefs := [], defRefs := [] }
theorem instr_11723_internal : internalFaults instr_11723 = [] := by decide
theorem instr_11723_external : externalFaults chaptersFR instr_11723 = [] := by decide
theorem instr_11723_defrefs : defRefFaults instr_11723 = [] := by decide

def instr_11724 : Instr := { chapter := "TR/99-10", title := "Règles de procédure de la Cour d’appel du Québec en matière criminelle", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "C-46", 244)], defRefs := [] }
theorem instr_11724_internal : internalFaults instr_11724 = [] := by decide
theorem instr_11724_external : externalFaults chaptersFR instr_11724 = [] := by decide
theorem instr_11724_defrefs : defRefFaults instr_11724 = [] := by decide

def instr_11725 : Instr := { chapter := "TR/99-104", title := "Règles concernant la gestion des dossiers judiciaires de la Cour provinciale de la Colombie-Britannique en matière criminelle", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "C-46", 244), ("frontmatter", "Y-1.5", 956), ("frontmatter", "C-46", 244), ("frontmatter", "Y-1", 957), ("frontmatter", "", 5874), ("frontmatter", "Y-1", 957)], defRefs := [] }
theorem instr_11725_internal : internalFaults instr_11725 = [] := by decide
theorem instr_11725_external : externalFaults chaptersFR instr_11725 = [("frontmatter", "")] := by decide
theorem instr_11725_defrefs : defRefFaults instr_11725 = [] := by decide

def instr_11726 : Instr := { chapter := "TR/99-11", title := "Proclamation donnant avis que l’Accord sur la sécurité sociale entre le Canada et la Grenade entre en vigueur le 1er février 1999", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11726_internal : internalFaults instr_11726 = [] := by decide
theorem instr_11726_external : externalFaults chaptersFR instr_11726 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11726_defrefs : defRefFaults instr_11726 = [] := by decide

def instr_11727 : Instr := { chapter := "TR/99-128", title := "Décret chargeant la ministre du Patrimoine canadien de l’application de la Loi", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-29.6", 403), ("frontmatter", "F-29.6", 403)], defRefs := [] }
theorem instr_11727_internal : internalFaults instr_11727 = [] := by decide
theorem instr_11727_external : externalFaults chaptersFR instr_11727 = [] := by decide
theorem instr_11727_defrefs : defRefFaults instr_11727 = [] := by decide

def instr_11728 : Instr := { chapter := "TR/99-130", title := "Décret ordonnant que certains documents ne soient plus préparés", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "S-23", 853), ("frontmatter", "S-23", 853), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "G-3.8", 445), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "F-3", 406), ("frontmatter", "", 5874), ("frontmatter", "F-4", 418), ("frontmatter", "G-10", 434), ("frontmatter", "F-3.3", 405), ("frontmatter", "F-3.3", 405), ("frontmatter", "A-3.7", 31), ("frontmatter", "A-3.7", 31), ("frontmatter", "", 5874), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11728_internal : internalFaults instr_11728 = [] := by decide
theorem instr_11728_external : externalFaults chaptersFR instr_11728 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11728_defrefs : defRefFaults instr_11728 = [] := by decide

def instr_11729 : Instr := { chapter := "TR/99-139", title := "Décret sur la renonciation aux terres réservées à la Couronne (Hay River, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11729_internal : internalFaults instr_11729 = [] := by decide
theorem instr_11729_external : externalFaults chaptersFR instr_11729 = [] := by decide
theorem instr_11729_defrefs : defRefFaults instr_11729 = [] := by decide

def instr_11730 : Instr := { chapter := "TR/99-140", title := "Décret de remise concernant des droits de certains permis de pêche commerciale du saumon", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "DORS/93-54", 4112), ("frontmatter", "DORS/93-54", 4112), ("frontmatter", "DORS/93-53", 4110), ("frontmatter", "DORS/82-215", 3399)], defRefs := [] }
theorem instr_11730_internal : internalFaults instr_11730 = [] := by decide
theorem instr_11730_external : externalFaults chaptersFR instr_11730 = [] := by decide
theorem instr_11730_defrefs : defRefFaults instr_11730 = [] := by decide

def instr_11731 : Instr := { chapter := "TR/99-19", title := "Proclamation donnant avis que l’accord complémentaire du 30 novembre 1995 ci-après, intitulé Avenant à la convention fiscale entre le gouvernement du Canada et le gouvernement de la République française signée le 2 mai 1975 et modifiée par l’avenant du 16 janvier 1987, est entré en vigueur le 1er septembre 1998", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "", 5874), ("frontmatter", "Z-02", 970), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "I-3.3", 505), ("frontmatter", "I-3.3", 505)], defRefs := [] }
theorem instr_11731_internal : internalFaults instr_11731 = [] := by decide
theorem instr_11731_external : externalFaults chaptersFR instr_11731 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11731_defrefs : defRefFaults instr_11731 = [] := by decide

def instr_11732 : Instr := { chapter := "TR/99-21", title := "Décret de remise sur les appareils automatiques", sections := [{ ctx := "body", label := "1", subs := ["def:eligible supply", "def:registrant", "def:Act", "def:eligible period", "def:reporting period", "def:person", "def:net tax"] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := ["p:a)", "p:b)", "p:c)"] }, { ctx := "body", label := "4", subs := [] }, { ctx := "body", label := "5", subs := [] }], defs := ["eligible supply", "registrant", "Act", "eligible period", "reporting period", "person", "net tax"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/99-21", 5857), ("body:1", "E-15", 335), ("body:5", "F-11", 383)], defRefs := [] }
theorem instr_11732_internal : internalFaults instr_11732 = [] := by decide
theorem instr_11732_external : externalFaults chaptersFR instr_11732 = [] := by decide
theorem instr_11732_defrefs : defRefFaults instr_11732 = [] := by decide

def instr_11733 : Instr := { chapter := "TR/99-32", title := "Décret chargeant le ministre de l’Industrie de l’application de la Loi, notamment en ce qui a trait aux petites entreprises au Québec, le ministre chargé de l’application de la Loi sur l’Agence de promotion économique du Canada atlantique en ce qui a trait aux petites entreprises dans les quatre provinces de l’Atlantique et le ministre de la Diversification de l’économie de l’Ouest canadien en ce qui a trait aux petites entreprises dans les quatre provinces de l’Ouest canadien", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "C-10.2", 111)], defRefs := [] }
theorem instr_11733_internal : internalFaults instr_11733 = [] := by decide
theorem instr_11733_external : externalFaults chaptersFR instr_11733 = [] := by decide
theorem instr_11733_defrefs : defRefFaults instr_11733 = [] := by decide

def instr_11734 : Instr := { chapter := "TR/99-42", title := "Proclamation ordonnant que le mercredi de la Semaine canadienne de l’environnement, qui se tient tous les ans au mois de juin, soit proclamé la Journée de l’air pur Canada", sections := [], defs := [], internalRefs := [], externalRefs := [], defRefs := [] }
theorem instr_11734_internal : internalFaults instr_11734 = [] := by decide
theorem instr_11734_external : externalFaults chaptersFR instr_11734 = [] := by decide
theorem instr_11734_defrefs : defRefFaults instr_11734 = [] := by decide

def instr_11735 : Instr := { chapter := "TR/99-47", title := "Décret de 1997 sur la remise des droits pour le recouvrement des coûts de la CCEA", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := ["p:a)", "p:b)", "p:c)", "p:d)"] }, { ctx := "body", label := "3", subs := ["p:a)", "p:b)", "sp:(i)", "cl:(A)", "cl:(B)", "sp:(ii)", "cl:(A)", "cl:(B)", "sp:(iii)", "cl:(A)", "cl:(B)"] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/99-47", 5860), ("body:1", "", 5874), ("body:2", "", 5874), ("body:2", "", 5874), ("body:2", "", 5874), ("body:2", "", 5874), ("body:3", "", 5874)], defRefs := [] }
theorem instr_11735_internal : internalFaults instr_11735 = [] := by decide
theorem instr_11735_external : externalFaults chaptersFR instr_11735 = [("body:1", ""), ("body:2", ""), ("body:2", ""), ("body:2", ""), ("body:2", ""), ("body:3", "")] := by decide
theorem instr_11735_defrefs : defRefFaults instr_11735 = [] := by decide

def instr_11736 : Instr := { chapter := "TR/99-49", title := "Proclamation donnant avis que l’Accord sur la sécurité sociale entre le gouvernement du Canada et le gouvernement de la République de Croatie entre en vigueur le 1er mai 1999", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11736_internal : internalFaults instr_11736 = [] := by decide
theorem instr_11736_external : externalFaults chaptersFR instr_11736 = [] := by decide
theorem instr_11736_defrefs : defRefFaults instr_11736 = [] := by decide

def instr_11737 : Instr := { chapter := "TR/99-50", title := "Proclamation donnant avis que l’Accord sur la sécurité sociale entre le gouvernement du Canada et le gouvernement de la République de Corée entre en vigueur le 1er mai 1999", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298)], defRefs := [] }
theorem instr_11737_internal : internalFaults instr_11737 = [] := by decide
theorem instr_11737_external : externalFaults chaptersFR instr_11737 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11737_defrefs : defRefFaults instr_11737 = [] := by decide

def instr_11738 : Instr := { chapter := "TR/99-53", title := "Décret déclarant inaliénable le parc national Aulavik (Banks Island) dans les Territoires du Nord-Ouest", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }, { ctx := "body", label := "3", subs := [] }, { ctx := "body", label := "4", subs := ["p:a)", "p:b)", "p:c)", "p:d)", "p:e)", "p:f)", "p:g)", "p:h)"] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("body:1", "TR/99-53", 5863), ("body:4", "", 5874), ("body:4", "T-7", 908), ("body:4", "C.R.C., ch. 1525", 1181), ("body:4", "T-7", 908), ("body:4", "C.R.C., ch. 1525", 1181), ("body:4", "C.R.C., ch. 1518", 1174), ("body:4", "C.R.C., ch. 1527", 1183), ("body:4", "C-8.5", 296), ("body:4", "C.R.C., ch. 1522", 1178), ("body:4", "C.R.C., ch. 1523", 1179), ("body:4", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11738_internal : internalFaults instr_11738 = [] := by decide
theorem instr_11738_external : externalFaults chaptersFR instr_11738 = [("frontmatter", ""), ("frontmatter", ""), ("body:4", ""), ("body:4", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11738_defrefs : defRefFaults instr_11738 = [] := by decide

def instr_11739 : Instr := { chapter := "TR/99-58", title := "Décret chargeant le ministre des Affaires étrangères, le ministre de la Défense nationale et le ministre des Travaux publics et des Services gouvernementaux à titre de ministres chargés de l’application de certains articles de la Loi", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "A-11.5", 14), ("frontmatter", "A-11.5", 14)], defRefs := [] }
theorem instr_11739_internal : internalFaults instr_11739 = [] := by decide
theorem instr_11739_external : externalFaults chaptersFR instr_11739 = [] := by decide
theorem instr_11739_defrefs : defRefFaults instr_11739 = [] := by decide

def instr_11740 : Instr := { chapter := "TR/99-60", title := "Décret sur la renonciation aux terres réservées à la Couronne (Port Radium, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11740_internal : internalFaults instr_11740 = [] := by decide
theorem instr_11740_external : externalFaults chaptersFR instr_11740 = [] := by decide
theorem instr_11740_defrefs : defRefFaults instr_11740 = [] := by decide

def instr_11741 : Instr := { chapter := "TR/99-76", title := "Proclamation donnant avis que l’Accord sur la sécurité sociale entre le Canada et la République de Trinité et Tobago entre en vigueur le 1er juillet 1999", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "O-9", 688), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "C-8", 298), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11741_internal : internalFaults instr_11741 = [] := by decide
theorem instr_11741_external : externalFaults chaptersFR instr_11741 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11741_defrefs : defRefFaults instr_11741 = [] := by decide

def instr_11742 : Instr := { chapter := "TR/99-77", title := "Proclamation donnant avis que le Protocole modifiant la Convention entre le Canada et la République d’Indonésie tendant à éviter les doubles impositions et à prévenir l’évasion fiscale en matière d’impôts sur le revenu et sur la fortune est entré en vigueur le 31 décembre 1998", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "", 5874), ("frontmatter", "Z-02", 970), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874), ("frontmatter", "", 5874)], defRefs := [] }
theorem instr_11742_internal : internalFaults instr_11742 = [] := by decide
theorem instr_11742_external : externalFaults chaptersFR instr_11742 = [("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", ""), ("frontmatter", "")] := by decide
theorem instr_11742_defrefs : defRefFaults instr_11742 = [] := by decide

def instr_11743 : Instr := { chapter := "TR/99-79", title := "Décret de remise visant la Commission de coopération environnementale (partie IX de la Loi sur la taxe d’accise)", sections := [{ ctx := "body", label := "1", subs := ["def:Commission", "def:tax"] }, { ctx := "body", label := "2", subs := ["p:a)", "p:b)"] }], defs := ["Commission", "tax"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/99-79", 5868), ("body:1", "E-15", 335)], defRefs := [] }
theorem instr_11743_internal : internalFaults instr_11743 = [] := by decide
theorem instr_11743_external : externalFaults chaptersFR instr_11743 = [] := by decide
theorem instr_11743_defrefs : defRefFaults instr_11743 = [] := by decide

def instr_11744 : Instr := { chapter := "TR/99-80", title := "Décret de remise visant le directeur exécutif de la Commission de coopération environnementale (partie IX de la Loi sur la taxe d’accise)", sections := [{ ctx := "body", label := "1", subs := ["def:Commission", "def:tax"] }, { ctx := "body", label := "2", subs := ["p:a)", "p:b)"] }], defs := ["Commission", "tax"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/99-80", 5869), ("body:1", "E-15", 335)], defRefs := [] }
theorem instr_11744_internal : internalFaults instr_11744 = [] := by decide
theorem instr_11744_external : externalFaults chaptersFR instr_11744 = [] := by decide
theorem instr_11744_defrefs : defRefFaults instr_11744 = [] := by decide

def instr_11745 : Instr := { chapter := "TR/99-81", title := "Décret de remise visant le directeur de la Commission de coopération environnementale (partie IX de la Loi sur la taxe d’accise)", sections := [{ ctx := "body", label := "1", subs := ["def:Commission", "def:tax"] }, { ctx := "body", label := "2", subs := ["p:a)", "p:b)"] }], defs := ["Commission", "tax"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("body:1", "E-15", 335)], defRefs := [] }
theorem instr_11745_internal : internalFaults instr_11745 = [] := by decide
theorem instr_11745_external : externalFaults chaptersFR instr_11745 = [("frontmatter", "")] := by decide
theorem instr_11745_defrefs : defRefFaults instr_11745 = [] := by decide

def instr_11746 : Instr := { chapter := "TR/99-82", title := "Décret de remise visant Télésat Canada", sections := [{ ctx := "body", label := "1", subs := ["def:former property", "def:replacement property", "def:Act"] }, { ctx := "body", label := "2", subs := ["p:a)", "p:b)"] }, { ctx := "body", label := "3", subs := ["p:a)", "p:b)"] }], defs := ["former property", "replacement property", "Act"], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "TR/99-82", 5871), ("body:1", "I-3.3", 505)], defRefs := [] }
theorem instr_11746_internal : internalFaults instr_11746 = [] := by decide
theorem instr_11746_external : externalFaults chaptersFR instr_11746 = [] := by decide
theorem instr_11746_defrefs : defRefFaults instr_11746 = [] := by decide

def instr_11747 : Instr := { chapter := "TR/99-9", title := "Décret sur la renonciation aux terres réservées à la Couronne (lac Contwoyto, T.N.-O.)", sections := [], defs := [], internalRefs := [], externalRefs := [("frontmatter", "T-7", 908), ("frontmatter", "T-7", 908)], defRefs := [] }
theorem instr_11747_internal : internalFaults instr_11747 = [] := by decide
theorem instr_11747_external : externalFaults chaptersFR instr_11747 = [] := by decide
theorem instr_11747_defrefs : defRefFaults instr_11747 = [] := by decide

def instr_11748 : Instr := { chapter := "TR/99-99", title := "Décret de remise de trop-payés versés à l’égard de membres des Forces canadiennes", sections := [{ ctx := "body", label := "1", subs := [] }, { ctx := "body", label := "2", subs := [] }], defs := [], internalRefs := [], externalRefs := [("frontmatter", "F-11", 383), ("frontmatter", "F-11", 383), ("frontmatter", "", 5874), ("body:1", "C-17", 150), ("body:2", "C-17", 150)], defRefs := [] }
theorem instr_11748_internal : internalFaults instr_11748 = [] := by decide
theorem instr_11748_external : externalFaults chaptersFR instr_11748 = [("frontmatter", "")] := by decide
theorem instr_11748_defrefs : defRefFaults instr_11748 = [] := by decide

end CaLaw.Gen
