CLASS zwtax_code_tmg_update DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES IF_OO_ADT_CLASSRUN .
 CLASS-METHODS UPLOADDATA .
 CLASS-METHODS deleteDATA .

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZWTAX_CODE_TMG_UPDATE IMPLEMENTATION.


  METHOD deletedata.
  deLETE frOM zwt_ty_a_wta_tab  .
  endMETHOD.


  METHOD if_oo_adt_classrun~main .

  ME->deletedata(  ) .
  ME->uploaddata(  ) .

  ENDMETHOD.


  METHOD UPLOADDATA .

  DATA : LTTABLE TYPE TABLE OF zwt_ty_a_wta_tab.
         LTTABLE = VALUE #(
         ( withholding_tax_type = '1H' wtax_type_name = '194H- Brokerage and commission(INV)'       withholding_tax_code = 'H1' wtax_code_name = '194H-Brokerage and commission(inv)-3.75%' )
         ( withholding_tax_type = '1H' wtax_type_name = '194H- Brokerage and commission(INV)'       withholding_tax_code = 'H2' wtax_code_name = '194H-Brokerage and commission(INV)-5%des' )
         ( withholding_tax_type = '1H' wtax_type_name = '194H- Brokerage and commission(INV)'       withholding_tax_code = 'H3' wtax_code_name = '194H-Brokerage and commission(INV)-20%de' )
         ( withholding_tax_type = '1H' wtax_type_name = '194H- Brokerage and commission(INV)'       withholding_tax_code = 'H4' wtax_code_name = '194H-Brokerage and commission(inv)-2 %de' )
         ( withholding_tax_type = '1H' wtax_type_name = '194H- Brokerage and commission(INV)'       withholding_tax_code = 'IM' wtax_code_name = '194H- IT notFiled Brok and Comm(inv)7.5%' )
         ( withholding_tax_type = '1H' wtax_type_name = '194H- Brokerage and commission(INV)'       withholding_tax_code = 'IN' wtax_code_name = 'TDS on Brokerage 194H 2%(inv)' )
         ( withholding_tax_type = '1Z' wtax_type_name = '206 C(1H)-Sale of Goods > 50 Lacs (PMT)'   withholding_tax_code = '1Z' wtax_code_name = '206C(1H)-TCS on sale of goods-(PMT)0.1%' )
         ( withholding_tax_type = '1Z' wtax_type_name = '206 C(1H)-Sale of Goods > 50 Lacs (PMT)'   withholding_tax_code = '2Z' wtax_code_name = '206C(1H)-TCS on sale of goods-(PMT)20%' )
         ( withholding_tax_type = '3H' wtax_type_name = '194H- Brokerage and commission(PMT)'       withholding_tax_code = '3H' wtax_code_name = '194H-Brokerage and commission(pmt)-3.75%' )
         ( withholding_tax_type = '3H' wtax_type_name = '194H- Brokerage and commission(PMT)'       withholding_tax_code = 'H4' wtax_code_name = '194H-Brokerage and commission(PMT)-5%' )
         ( withholding_tax_type = '3H' wtax_type_name = '194H- Brokerage and commission(PMT)'       withholding_tax_code = 'H5' wtax_code_name = '194H-Brokerage and commission(PMT)-20%' )
         ( withholding_tax_type = '3H' wtax_type_name = '194H- Brokerage and commission(PMT)'       withholding_tax_code = 'IM' wtax_code_name = 'TDS on Brokerage 194H 2% (pmt)' )
         ( withholding_tax_type = '3H' wtax_type_name = '194H- Brokerage and commission(PMT)'       withholding_tax_code = 'IN' wtax_code_name = '194H- IT notFiled Brok and comm(pmt)7.5%' )
         ( withholding_tax_type = '3I' wtax_type_name = 'Not in Use'                                withholding_tax_code = 'I3' wtax_code_name = '194I - Rent - Plant & Mach. (inv)-1.5%' )
         ( withholding_tax_type = '3I' wtax_type_name = 'Not in Use'                                withholding_tax_code = 'I4' wtax_code_name = '194I - Rent - P&M / L & B (inv)-7.5%' )
         ( withholding_tax_type = '4H' wtax_type_name = 'Not in Use'                                withholding_tax_code = '75' wtax_code_name = 'Timber coll frm forest leased' )
         ( withholding_tax_type = '4H' wtax_type_name = 'Not in Use'                                withholding_tax_code = '76' wtax_code_name = 'Tendu Leaves' )
         ( withholding_tax_type = '4H' wtax_type_name = 'Not in Use'                                withholding_tax_code = '77' wtax_code_name = 'Timber not coll frm forest but other' )
         ( withholding_tax_type = '4H' wtax_type_name = 'Not in Use'                                withholding_tax_code = '78' wtax_code_name = 'Forest produce Othr than Tendu/Timber' )
         ( withholding_tax_type = '4H' wtax_type_name = 'Not in Use'                                withholding_tax_code = '79' wtax_code_name = 'Scrap' )
         ( withholding_tax_type = '4H' wtax_type_name = 'Not in Use'                                withholding_tax_code = '80' wtax_code_name = 'Toll/Parking/Quarrying/Mining' )
         ( withholding_tax_type = '4H' wtax_type_name = 'Not in Use'                                withholding_tax_code = '81' wtax_code_name = 'Mineral incl ignite, coal, iron ore' )
         ( withholding_tax_type = '4I' wtax_type_name = '194I - Not in Use (pmt)'                   withholding_tax_code = 'I8' wtax_code_name = '194I - Rent - Plant & Mach. (pmt)-1.5%' )
         ( withholding_tax_type = '4I' wtax_type_name = '194I - Not in Use (pmt)'                   withholding_tax_code = 'I9' wtax_code_name = '194I - Rent - P&M / L & B (pmt)-7.5%' )
         ( withholding_tax_type = '4Q' wtax_type_name = '194Q- Purchase of Goods>50 lacs (INV)'     withholding_tax_code = '4N' wtax_code_name = '194Q- Purchase of Goods-INV-(NoPAN)5%' )
         ( withholding_tax_type = '4Q' wtax_type_name = '194Q- Purchase of Goods>50 lacs (INV)'     withholding_tax_code = '4Q' wtax_code_name = '194Q- Purchase of Goods(INV)-0.1%' )
         ( withholding_tax_type = '4Q' wtax_type_name = '194Q- Purchase of Goods>50 lacs (INV)'     withholding_tax_code = 'IW' wtax_code_name = '194Q-IT not field(Inv)20%' )
         ( withholding_tax_type = '5Q' wtax_type_name = '194Q- Purchase of Goods(PMT)'              withholding_tax_code = '5N' wtax_code_name = '194Q- Purchase of Goods(PMT)-NoPAN-5%' )
         ( withholding_tax_type = '5Q' wtax_type_name = '194Q- Purchase of Goods(PMT)'              withholding_tax_code = '5Q' wtax_code_name = '194Q- Purchase of Goods(PMT)-0.1%' )
         ( withholding_tax_type = '5Q' wtax_type_name = '194Q- Purchase of Goods(PMT)'              withholding_tax_code = 'IX' wtax_code_name = '194Q-IT not field(Pmt)20%' )
         ( withholding_tax_type = '6Y' wtax_type_name = '206 C(1I)-Sale of Scrap (PMT)'             withholding_tax_code = '76' wtax_code_name = '206C(I) TCS on Sale of Scrap (PMT)-1%' )
         ( withholding_tax_type = '6Y' wtax_type_name = '206 C(1I)-Sale of Scrap (PMT)'             withholding_tax_code = '77' wtax_code_name = '206C(I) TCS on Sale of Scrap (PMT)-20%' )
         ( withholding_tax_type = 'A1' wtax_type_name = '206 C(R)-Sale of Goods > 50 Lacs (INV)'    withholding_tax_code = 'A1' wtax_code_name = '206C(R)-TCS on sale of goods-(INV)0.1%' )
         ( withholding_tax_type = 'A5' wtax_type_name = '194 - TDS on Dividend (PMT)'               withholding_tax_code = 'A5' wtax_code_name = '194 - Other Dividend  (PMT)-10%' )
         ( withholding_tax_type = 'A5' wtax_type_name = '194 - TDS on Dividend (PMT)'               withholding_tax_code = 'IA' wtax_code_name = '194- IT not filed Othr Div(PMT) 20%' )
         ( withholding_tax_type = 'A6' wtax_type_name = '194A-Intt othr thn on securities (PMT)'    withholding_tax_code = 'A6' wtax_code_name = '194A - Intt othr thn on sec. (PMT)-10%' )
         ( withholding_tax_type = 'A6' wtax_type_name = '194A-Intt othr thn on securities (PMT)'    withholding_tax_code = 'IB' wtax_code_name = '194A-IT notFiled othr thn on sec(PMT)20%' )
         ( withholding_tax_type = 'A6' wtax_type_name = '194A-Intt othr thn on securities (PMT)'    withholding_tax_code = 'ID' wtax_code_name = '194A-IT notFiled othr thn on sec' )
         ( withholding_tax_type = 'AA' wtax_type_name = '206 C(R)-Sale of Goods > 50 Lacs'          withholding_tax_code = 'AA' wtax_code_name = '206C(R)-TCS on sale of goods-(PMT)0.1%' )
         ( withholding_tax_type = 'AB' wtax_type_name = '194-TDS on Dividend (INV)'                 withholding_tax_code = 'A0' wtax_code_name = '194 - Other Dividend  (INV)-10%' )
         ( withholding_tax_type = 'AB' wtax_type_name = '194-TDS on Dividend (INV)'                 withholding_tax_code = 'AB' wtax_code_name = '194 - Other Dividend  (INV)-20%' )
         ( withholding_tax_type = 'AC' wtax_type_name = '194A - Intt othr thn on securities (INV)'  withholding_tax_code = 'A1' wtax_code_name = '194A - Intt othr thn on sec. (INV)-10%' )
         ( withholding_tax_type = 'AC' wtax_type_name = '194A - Intt othr thn on securities (INV)'  withholding_tax_code = 'AC' wtax_code_name = '194A - Intt othr thn on sec. (INV)-20%' )
         ( withholding_tax_type = 'AP' wtax_type_name = '194 - Not in Use  (pmt)'                   withholding_tax_code = 'A4' wtax_code_name = '194 - Other Dividend  (Pymnt)-7.5%' )
         ( withholding_tax_type = 'AQ' wtax_type_name = '194A - Not in Use (pmt)'                   withholding_tax_code = 'A7' wtax_code_name = '194A-Int othr thn securities(Pmt)7.5%' )
         ( withholding_tax_type = 'AS' wtax_type_name = 'Not in Use'                                withholding_tax_code = 'A2' wtax_code_name = '194 - Other Dividend  (inv)-7.5%' )
         ( withholding_tax_type = 'AS' wtax_type_name = 'Not in Use'                                withholding_tax_code = 'IC' wtax_code_name = '194- IT not filed Othr Div(inv) 20%' )
         ( withholding_tax_type = 'AT' wtax_type_name = 'Not in Use'                                withholding_tax_code = 'A3' wtax_code_name = '194A-Int othr thn securities(inv)7.5%' )
         ( withholding_tax_type = 'C0' wtax_type_name = '194C-On Contractor (INV)'                  withholding_tax_code = '0C' wtax_code_name = '194C - contractors -w/o PAN (INV)-20%' )
         ( withholding_tax_type = 'C0' wtax_type_name = '194C-On Contractor (INV)'                  withholding_tax_code = 'C0' wtax_code_name = '194C - contractors - Others (INV)-2%' )
         ( withholding_tax_type = 'C0' wtax_type_name = '194C-On Contractor (INV)'                  withholding_tax_code = 'C1' wtax_code_name = '194C - contractors -Indivi/HUF (INV)-1%' )
         ( withholding_tax_type = 'C0' wtax_type_name = '194C-On Contractor (INV)'                  withholding_tax_code = 'C8' wtax_code_name = '194C - contractors -w/o PAN' )
         ( withholding_tax_type = 'C0' wtax_type_name = '194C-On Contractor (INV)'                  withholding_tax_code = 'IE' wtax_code_name = '194C- IT not filed contractors(inv)-5%' )
         ( withholding_tax_type = 'C0' wtax_type_name = '194C-On Contractor (INV)'                  withholding_tax_code = 'IF' wtax_code_name = '194C- IT notFiled contractors-HUF(inv)5%' )
         ( withholding_tax_type = 'C5' wtax_type_name = '194C - contractors -Indivi/HUF(PMT)'       withholding_tax_code = 'C5' wtax_code_name = '194C - contractors - Others (PMT)-2%' )
         ( withholding_tax_type = 'C5' wtax_type_name = '194C - contractors -Indivi/HUF(PMT)'       withholding_tax_code = 'C6' wtax_code_name = '194C - contractors -Indivi/HUF (PMT)-1%' )
         ( withholding_tax_type = 'C5' wtax_type_name = '194C - contractors -Indivi/HUF(PMT)'       withholding_tax_code = 'C9' wtax_code_name = '194C - contractors -w/o PAN (PMT)-20%' )
         ( withholding_tax_type = 'C5' wtax_type_name = '194C - contractors -Indivi/HUF(PMT)'       withholding_tax_code = 'IG' wtax_code_name = '194C- IT not filed contractors(Pmt)-5%' )
         ( withholding_tax_type = 'C5' wtax_type_name = '194C - contractors -Indivi/HUF(PMT)'       withholding_tax_code = 'IH' wtax_code_name = '194C- IT notFiled contractors-HUF(Pmt)5%' )
         ( withholding_tax_type = 'C7' wtax_type_name = '194C - Not in Use (pmt)'                   withholding_tax_code = 'C4' wtax_code_name = '194C - contractors - Others (Pmnt)-1.5%' )
         ( withholding_tax_type = 'C7' wtax_type_name = '194C - Not in Use (pmt)'                   withholding_tax_code = 'C7' wtax_code_name = '194C-contractors Indiv/HUF(Pmt)0.75%' )
         ( withholding_tax_type = 'CB' wtax_type_name = 'Not in Use'                                withholding_tax_code = 'C2' wtax_code_name = '194C - contractors - Others (inv)1.5%' )
         ( withholding_tax_type = 'CB' wtax_type_name = 'Not in Use'                                withholding_tax_code = 'C3' wtax_code_name = '194C-contractors Indiv/HUF(inv)0.75%' )
         ( withholding_tax_type = 'D0' wtax_type_name = '194D'                                      withholding_tax_code = 'D0' wtax_code_name = '194D - Insurance Comm. (Inv)' )
         ( withholding_tax_type = 'D0' wtax_type_name = '194D'                                      withholding_tax_code = 'II' wtax_code_name = '194D- IT not filed Ins Comm(inv)-10%' )
         ( withholding_tax_type = 'D3' wtax_type_name = '194D - Insurance Comm. (inv)'              withholding_tax_code = 'D1' wtax_code_name = '194D - Insurance Comm. (Inv)-3.75%' )
         ( withholding_tax_type = 'D5' wtax_type_name = '194D'                                      withholding_tax_code = 'D5' wtax_code_name = '194D - Insurance Comm. (Pmnt)' )
         ( withholding_tax_type = 'D5' wtax_type_name = '194D'                                      withholding_tax_code = 'IJ' wtax_code_name = '194D- IT not filed Ins Comm(pmt)-10%' )
         ( withholding_tax_type = 'D7' wtax_type_name = '194D - Insurance Comm. (pmt)'              withholding_tax_code = 'D2' wtax_code_name = '194D - Insurance Comm. (Pmnt)-3.75%' )
         ( withholding_tax_type = 'G0' wtax_type_name = '194G'                                      withholding_tax_code = 'G0' wtax_code_name = '194G- Comm etc - Lottery sale (Inv)' )
         ( withholding_tax_type = 'G0' wtax_type_name = '194G'                                      withholding_tax_code = 'IK' wtax_code_name = '194G- ITNotFiledCommLottery sale(inv)10%' )
         ( withholding_tax_type = 'G5' wtax_type_name = '194G'                                      withholding_tax_code = 'G5' wtax_code_name = '194G- Comm etc - Lottery sale (Pmnt)' )
         ( withholding_tax_type = 'G5' wtax_type_name = '194G'                                      withholding_tax_code = 'IL' wtax_code_name = '194G- ITNotFiledCommLottery sale(pmt)10%' )
         ( withholding_tax_type = 'G6' wtax_type_name = '194G- Comm etc - Lottery sale (inv)'       withholding_tax_code = 'G1' wtax_code_name = '194G-Comm- Lottery sale(Inv)3.75%' )
         ( withholding_tax_type = 'G7' wtax_type_name = '194G- Comm etc - Lottery sale (pmt)'       withholding_tax_code = 'G2' wtax_code_name = '194G-Comm Lottery sale(Pmt)3.75%' )
         ( withholding_tax_type = 'H1' wtax_type_name = '195 - payment to nonresident HEC (inv)'    withholding_tax_code = 'H1' wtax_code_name = '195 - payment to nonresident HEC (inv)' )
         ( withholding_tax_type = 'H2' wtax_type_name = '195 - payment to nonresident HEC (pay)'    withholding_tax_code = 'H2' wtax_code_name = '195 - payment to nonresident HEC (pay)' )
         ( withholding_tax_type = 'I0' wtax_type_name = '194I - Rent - P&M and L&B (INV)'           withholding_tax_code = 'I0' wtax_code_name = '194I - Rent - Plant & Mach. (INV)-2%' )
         ( withholding_tax_type = 'I0' wtax_type_name = '194I - Rent - P&M and L&B (INV)'           withholding_tax_code = 'I2' wtax_code_name = '194I - Rent - P&M / L & B (INV)-10%' )
         ( withholding_tax_type = 'I0' wtax_type_name = '194I - Rent - P&M and L&B (INV)'           withholding_tax_code = 'IB' wtax_code_name = '194I – IT not filed Rent L&M(INV)-20%' )
         ( withholding_tax_type = 'I0' wtax_type_name = '194I - Rent - P&M and L&B (INV)'           withholding_tax_code = 'IO' wtax_code_name = '194I-IT Not filed Plant & Mach(inv)5%' )
         ( withholding_tax_type = 'I0' wtax_type_name = '194I - Rent - P&M and L&B (INV)'           withholding_tax_code = 'IP' wtax_code_name = '194I – IT not filed Rent P&M(INV)-20%' )
         ( withholding_tax_type = 'I1' wtax_type_name = '194IA-Trf of Imvb prop othr thn Ag (INV)'  withholding_tax_code = '1I' wtax_code_name = '19IA-trf of Imvb prop othr -INV-20%' )
         ( withholding_tax_type = 'I1' wtax_type_name = '194IA-Trf of Imvb prop othr thn Ag (INV)'  withholding_tax_code = 'I1' wtax_code_name = '19IA-trf of Imvb prop othr thn Ag-INV-1%' )
         ( withholding_tax_type = 'I5' wtax_type_name = '194I-Rent L&B / P&M (PMT)'                 withholding_tax_code = 'I5' wtax_code_name = '194I - Rent - Plant & Mach. (PMT)-2%' )
         ( withholding_tax_type = 'I5' wtax_type_name = '194I-Rent L&B / P&M (PMT)'                 withholding_tax_code = 'I7' wtax_code_name = '194I - Rent - L & B (PMT)-10%' )
         ( withholding_tax_type = 'I5' wtax_type_name = '194I-Rent L&B / P&M (PMT)'                 withholding_tax_code = 'IQ' wtax_code_name = '194I-IT Not filed Plant & Mach(pmt)5%' )
         ( withholding_tax_type = 'I5' wtax_type_name = '194I-Rent L&B / P&M (PMT)'                 withholding_tax_code = 'IR' wtax_code_name = '194I – IT not filed Rent L&B(PMT)-20%' )
         ( withholding_tax_type = 'I5' wtax_type_name = '194I-Rent L&B / P&M (PMT)'                 withholding_tax_code = 'RI' wtax_code_name = '194I – IT not filed Rent P&M(PMT)-20%' )
         ( withholding_tax_type = 'I6' wtax_type_name = '194IA-Pymnt on transfer of Immov.(PMT)'    withholding_tax_code = '6I' wtax_code_name = '19IA-trf of Imvb prop othr thn -PMT-20%' )
         ( withholding_tax_type = 'I6' wtax_type_name = '194IA-Pymnt on transfer of Immov.(PMT)'    withholding_tax_code = 'I6' wtax_code_name = '19IA-trf of Imvb prop othr thn Ag-PMT-1%' )
         ( withholding_tax_type = 'J0' wtax_type_name = '194J - Prof/Technical services (INV)'      withholding_tax_code = 'IS' wtax_code_name = '194J-ITnotFiled Professional(INV)20%' )
         ( withholding_tax_type = 'J0' wtax_type_name = '194J - Prof/Technical services (INV)'      withholding_tax_code = 'IT' wtax_code_name = '194J-IT not FiledProf/Tech serv(inv)5%' )
         ( withholding_tax_type = 'J0' wtax_type_name = '194J - Prof/Technical services (INV)'      withholding_tax_code = 'J0' wtax_code_name = '194J - Prof/Technical services (INV)-10%' )
         ( withholding_tax_type = 'J0' wtax_type_name = '194J - Prof/Technical services (INV)'      withholding_tax_code = 'J2' wtax_code_name = '194J - Prof/Technical services (INV)-2%' )
         ( withholding_tax_type = 'J0' wtax_type_name = '194J - Prof/Technical services (INV)'      withholding_tax_code = 'SI' wtax_code_name = '194J-ITnotFiled Techn.(INV)20%' )
         ( withholding_tax_type = 'J3' wtax_type_name = 'Not in Use'                                withholding_tax_code = 'J3' wtax_code_name = '194J -2% other than Professional service' )
         ( withholding_tax_type = 'J4' wtax_type_name = '194J -Technical Service (PMT)'             withholding_tax_code = 'J4' wtax_code_name = '194J -2% other than Professional service' )
         ( withholding_tax_type = 'J5' wtax_type_name = '194J - Prof.services (PMT)'                withholding_tax_code = 'IU' wtax_code_name = '194J–ITnotFiledProf/Tech services(Pmt)5%' )
         ( withholding_tax_type = 'J5' wtax_type_name = '194J - Prof.services (PMT)'                withholding_tax_code = 'IV' wtax_code_name = '194J–ITnotFiled ProfServ(PMT)-20%' )
         ( withholding_tax_type = 'J5' wtax_type_name = '194J - Prof.services (PMT)'                withholding_tax_code = 'J5' wtax_code_name = '194J - Professional services (PMT)-10%' )
         ( withholding_tax_type = 'J5' wtax_type_name = '194J - Prof.services (PMT)'                withholding_tax_code = 'J6' wtax_code_name = '194J - Technical services (PMT)-2%' )
         ( withholding_tax_type = 'J5' wtax_type_name = '194J - Prof.services (PMT)'                withholding_tax_code = 'VI' wtax_code_name = '194J–ITnotFiled TechnServ(PMT)-20%' )
         ( withholding_tax_type = 'J7' wtax_type_name = 'Not in Use'                                withholding_tax_code = 'J6' wtax_code_name = '194J-Prof/Tech service(inv)7.5%' )
         ( withholding_tax_type = 'J8' wtax_type_name = 'Not in Use'                                withholding_tax_code = 'J7' wtax_code_name = '194J-2% oth than Prof service(Inv)1.5%' )
         ( withholding_tax_type = 'J9' wtax_type_name = '194J -2% other than Professional service'  withholding_tax_code = 'J8' wtax_code_name = '194J-2% oth than Prof service(Pmt)1.5%' )
         ( withholding_tax_type = 'JA' wtax_type_name = '194J - Prof/Technical services (Pmt)'      withholding_tax_code = 'J9' wtax_code_name = '194J-Prof/Technical services(Pmt)7.5%' )
         ( withholding_tax_type = 'K3' wtax_type_name = '194K -Income from MFund(Inv)'              withholding_tax_code = 'K3' wtax_code_name = '194K-10% Income from MFunds(inv)' )
         ( withholding_tax_type = 'K4' wtax_type_name = '194K -Income from MFund(Pmt)'              withholding_tax_code = 'K4' wtax_code_name = '194K-10% Income from MFunds(pmt)' )
         ( withholding_tax_type = 'L0' wtax_type_name = '194LC'                                     withholding_tax_code = 'L0' wtax_code_name = '194LC - Int _ forein borowings (inv)' )
         ( withholding_tax_type = 'L1' wtax_type_name = '194LD'                                     withholding_tax_code = 'L1' wtax_code_name = '194LD - Int FII forein borowings (inv)' )
         ( withholding_tax_type = 'L5' wtax_type_name = '194LC'                                     withholding_tax_code = 'L5' wtax_code_name = '194LC - Int _ forein borowings (Pmnt)' )
         ( withholding_tax_type = 'L6' wtax_type_name = '194LD'                                     withholding_tax_code = 'L6' wtax_code_name = '194LD - Int FII forein borowings (iPmnt)' )
         ( withholding_tax_type = 'M0' wtax_type_name = '195 - Pymnt to Non Resident (INV)'         withholding_tax_code = 'M0' wtax_code_name = '195-Pymt to Non Residnt-Royaty (INV)-10%' )
         ( withholding_tax_type = 'M0' wtax_type_name = '195 - Pymnt to Non Resident (INV)'         withholding_tax_code = 'MQ' wtax_code_name = '195 - Pymt to non resident 10% (Inv)' )
         ( withholding_tax_type = 'M0' wtax_type_name = '195 - Pymnt to Non Resident (INV)'         withholding_tax_code = 'MR' wtax_code_name = '195 - Pymt to non resident 10% (Inv)' )
         ( withholding_tax_type = 'M0' wtax_type_name = '195 - Pymnt to Non Resident (INV)'         withholding_tax_code = 'MS' wtax_code_name = '195 - Pymt to non resident 10% (Inv)' )
         ( withholding_tax_type = 'M0' wtax_type_name = '195 - Pymnt to Non Resident (INV)'         withholding_tax_code = 'MT' wtax_code_name = '195 - Pymt to non resident 10% (Inv)' )
         ( withholding_tax_type = 'M0' wtax_type_name = '195 - Pymnt to Non Resident (INV)'         withholding_tax_code = 'MU' wtax_code_name = '195 - Pymt to non resident 10% (Inv)' )
         ( withholding_tax_type = 'M0' wtax_type_name = '195 - Pymnt to Non Resident (INV)'         withholding_tax_code = 'MV' wtax_code_name = '195 - Pymt to non resident 10% (Inv)' )
         ( withholding_tax_type = 'M0' wtax_type_name = '195 - Pymnt to Non Resident (INV)'         withholding_tax_code = 'MW' wtax_code_name = '195 - Pymt to non resident 10% (Inv)' )
         ( withholding_tax_type = 'M0' wtax_type_name = '195 - Pymnt to Non Resident (INV)'         withholding_tax_code = 'MX' wtax_code_name = '195 - Pymt to non resident 10% (Inv)' )
         ( withholding_tax_type = 'M1' wtax_type_name = '195 - Pymnt to Non Resident - ECS (INV)'   withholding_tax_code = '01' wtax_code_name = '195 - Pymt to non resident 20% (Inv)' )
         ( withholding_tax_type = 'M1' wtax_type_name = '195 - Pymnt to Non Resident - ECS (INV)'   withholding_tax_code = '02' wtax_code_name = '195 - Pymt to non resident 20% (Inv)' )
         ( withholding_tax_type = 'M1' wtax_type_name = '195 - Pymnt to Non Resident - ECS (INV)'   withholding_tax_code = '03' wtax_code_name = '195 - Pymt to non resident 20% (Inv)' )
         ( withholding_tax_type = 'M1' wtax_type_name = '195 - Pymnt to Non Resident - ECS (INV)'   withholding_tax_code = '04' wtax_code_name = '195 - Pymt to non resident 20% (Inv)' )
         ( withholding_tax_type = 'M1' wtax_type_name = '195 - Pymnt to Non Resident - ECS (INV)'   withholding_tax_code = '05' wtax_code_name = '195 - Pymt to non resident 20% (Inv)' )
         ( withholding_tax_type = 'M1' wtax_type_name = '195 - Pymnt to Non Resident - ECS (INV)'   withholding_tax_code = '06' wtax_code_name = '195 - Pymt to non resident 20% (Inv)' )
         ( withholding_tax_type = 'M1' wtax_type_name = '195 - Pymnt to Non Resident - ECS (INV)'   withholding_tax_code = 'M1' wtax_code_name = '195-Pymnt to Non Resident-ECS (INV)-20%' )
         ( withholding_tax_type = 'M1' wtax_type_name = '195 - Pymnt to Non Resident - ECS (INV)'   withholding_tax_code = 'MY' wtax_code_name = '195 - Pymt to non resident 20% (Inv)' )
         ( withholding_tax_type = 'M1' wtax_type_name = '195 - Pymnt to Non Resident - ECS (INV)'   withholding_tax_code = 'MZ' wtax_code_name = '195 - Pymt to non resident 20% (Inv)' )
         ( withholding_tax_type = 'M2' wtax_type_name = '195 - Pymnt to Non Resident - SEC (inv)'   withholding_tax_code = 'M2' wtax_code_name = '195 - Pymnt to Non Resident - SEC (inv)' )
         ( withholding_tax_type = 'M5' wtax_type_name = '195 - Pymnt to Non Resident'               withholding_tax_code = 'M5' wtax_code_name = '195-Pymt to Non Residnt-Royaty (PMT)-10%' )
         ( withholding_tax_type = 'M5' wtax_type_name = '195 - Pymnt to Non Resident'               withholding_tax_code = 'MA' wtax_code_name = '195 - Pymt to Non Residnt - 10% (pmt)' )
         ( withholding_tax_type = 'M5' wtax_type_name = '195 - Pymnt to Non Resident'               withholding_tax_code = 'MB' wtax_code_name = '195 - Pymt to Non Residnt - 10% (pmt)' )
         ( withholding_tax_type = 'M5' wtax_type_name = '195 - Pymnt to Non Resident'               withholding_tax_code = 'MC' wtax_code_name = '195 - Pymt to Non Residnt - 10% (pmt)' )
         ( withholding_tax_type = 'M5' wtax_type_name = '195 - Pymnt to Non Resident'               withholding_tax_code = 'MD' wtax_code_name = '195 - Pymt to Non Residnt - 10% (pmt)' )
         ( withholding_tax_type = 'M5' wtax_type_name = '195 - Pymnt to Non Resident'               withholding_tax_code = 'ME' wtax_code_name = '195 - Pymt to Non Residnt - 10% (pmt)' )
         ( withholding_tax_type = 'M5' wtax_type_name = '195 - Pymnt to Non Resident'               withholding_tax_code = 'MF' wtax_code_name = '195 - Pymt to Non Residnt - 10% (pmt)' )
         ( withholding_tax_type = 'M5' wtax_type_name = '195 - Pymnt to Non Resident'               withholding_tax_code = 'MG' wtax_code_name = '195 - Pymt to Non Residnt - 10% (pmt)' )
         ( withholding_tax_type = 'M5' wtax_type_name = '195 - Pymnt to Non Resident'               withholding_tax_code = 'MH' wtax_code_name = '195 - Pymt to Non Residnt - 10% (pmt)' )
         ( withholding_tax_type = 'M6' wtax_type_name = '195 - Pymnt to Non Resident - ECS'         withholding_tax_code = 'M6' wtax_code_name = '195-Pymnt to Non Resident-ECS (PMT)-20%' )
         ( withholding_tax_type = 'M6' wtax_type_name = '195 - Pymnt to Non Resident - ECS'         withholding_tax_code = 'MI' wtax_code_name = '195 - Pymt to non resident 20% (pmt)' )
         ( withholding_tax_type = 'M6' wtax_type_name = '195 - Pymnt to Non Resident - ECS'         withholding_tax_code = 'MJ' wtax_code_name = '195 - Pymt to non resident 20% (pmt)' )
         ( withholding_tax_type = 'M6' wtax_type_name = '195 - Pymnt to Non Resident - ECS'         withholding_tax_code = 'MK' wtax_code_name = '195 - Pymt to non resident 20% (pmt)' )
         ( withholding_tax_type = 'M6' wtax_type_name = '195 - Pymnt to Non Resident - ECS'         withholding_tax_code = 'ML' wtax_code_name = '195 - Pymt to non resident 20% (pmt)' )
         ( withholding_tax_type = 'M6' wtax_type_name = '195 - Pymnt to Non Resident - ECS'         withholding_tax_code = 'MM' wtax_code_name = '195 - Pymt to non resident 20% (pmt)' )
         ( withholding_tax_type = 'M6' wtax_type_name = '195 - Pymnt to Non Resident - ECS'         withholding_tax_code = 'MN' wtax_code_name = '195 - Pymt to non resident 20% (pmt)' )
         ( withholding_tax_type = 'M6' wtax_type_name = '195 - Pymnt to Non Resident - ECS'         withholding_tax_code = 'MO' wtax_code_name = '195 - Pymt to non resident 20% (pmt)' )
         ( withholding_tax_type = 'M6' wtax_type_name = '195 - Pymnt to Non Resident - ECS'         withholding_tax_code = 'MP' wtax_code_name = '195 - Pymt to non resident 20% (pmt)' )
         ( withholding_tax_type = 'M7' wtax_type_name = '195 - Pymnt to Non Resident - SEC'         withholding_tax_code = 'M7' wtax_code_name = '195 - Pymnt to Non Resident - SEC (Pmt)' )
         ( withholding_tax_type = 'N0' wtax_type_name = '196B'                                      withholding_tax_code = 'N1' wtax_code_name = '196B Long term Capital gain (INV)' )
         ( withholding_tax_type = 'N1' wtax_type_name = '196B'                                      withholding_tax_code = 'N2' wtax_code_name = '196B Long term Capital gain (PMT)' )
         ( withholding_tax_type = 'P0' wtax_type_name = '196C'                                      withholding_tax_code = 'N3' wtax_code_name = '196C Income from foreign currency (INV)' )
         ( withholding_tax_type = 'P1' wtax_type_name = '196C'                                      withholding_tax_code = 'N4' wtax_code_name = '196C Income from foreign currency (PMT)' )
         ( withholding_tax_type = 'RZ' wtax_type_name = '194R-TDS on Prerequisites/Benefits (PMT)'  withholding_tax_code = 'Z3' wtax_code_name = '194R:TDS-Prerequisites/Benefit-(PMT)-10%' )
         ( withholding_tax_type = 'RZ' wtax_type_name = '194R-TDS on Prerequisites/Benefits (PMT)'  withholding_tax_code = 'Z4' wtax_code_name = '194R:TDS-Prerequisites/Benefit-(PMT)-20%' )
         ( withholding_tax_type = 'SA' wtax_type_name = '195 - Pymnt to Non Resident - SC'          withholding_tax_code = 'SB' wtax_code_name = '195 - Pymnt to Non Resident - SC (pmt)' )
         ( withholding_tax_type = 'SA' wtax_type_name = '195 - Pymnt to Non Resident - SC'          withholding_tax_code = 'ST' wtax_code_name = '195 - Pymnt to Non Resident - SC (pmt)' )
         ( withholding_tax_type = 'SC' wtax_type_name = '195 - Pymnt to Non Resident - SC (inv)'    withholding_tax_code = 'SC' wtax_code_name = '195 - Pymnt to Non Resident - SC (inv)' )
         ( withholding_tax_type = 'SC' wtax_type_name = '195 - Pymnt to Non Resident - SC (inv)'    withholding_tax_code = 'SO' wtax_code_name = '195 - Pymnt to Non Resident - SC (inv)' )
         ( withholding_tax_type = 'Y6' wtax_type_name = '206C – Tax Collected at Source (INV)'      withholding_tax_code = '66' wtax_code_name = 'Liquor/alcohol human consumption' )
         ( withholding_tax_type = 'Y6' wtax_type_name = '206C – Tax Collected at Source (INV)'      withholding_tax_code = '67' wtax_code_name = 'Timber coll frm forest leased' )
         ( withholding_tax_type = 'Y6' wtax_type_name = '206C – Tax Collected at Source (INV)'      withholding_tax_code = '68' wtax_code_name = 'Tendu Leaves' )
         ( withholding_tax_type = 'Y6' wtax_type_name = '206C – Tax Collected at Source (INV)'      withholding_tax_code = '69' wtax_code_name = 'Timber not coll frm forest but other' )
         ( withholding_tax_type = 'Y6' wtax_type_name = '206C – Tax Collected at Source (INV)'      withholding_tax_code = '70' wtax_code_name = 'Forest produce Othr than Tendu/Timber' )
         ( withholding_tax_type = 'Y6' wtax_type_name = '206C – Tax Collected at Source (INV)'      withholding_tax_code = '71' wtax_code_name = '206C(I)-Scrap-(INV)-1%' )
         ( withholding_tax_type = 'Y6' wtax_type_name = '206C – Tax Collected at Source (INV)'      withholding_tax_code = '72' wtax_code_name = 'Toll/Parking/Quarrying/Mining' )
         ( withholding_tax_type = 'Y6' wtax_type_name = '206C – Tax Collected at Source (INV)'      withholding_tax_code = '73' wtax_code_name = 'Mineral incl lignite, coal, iron ore' )
         ( withholding_tax_type = 'Y6' wtax_type_name = '206C – Tax Collected at Source (INV)'      withholding_tax_code = '74' wtax_code_name = 'Bullion over 2L,jewellery over 5L' )
         ( withholding_tax_type = 'Y6' wtax_type_name = '206C – Tax Collected at Source (INV)'      withholding_tax_code = '75' wtax_code_name = '206C(I)-Scrap-(INV)-20%' )
         ( withholding_tax_type = 'Z1' wtax_type_name = '206 C(1H)-Sale of Goods > 50 Lacs (INV)'   withholding_tax_code = 'Z1' wtax_code_name = '206C(1H)-TCS on sale of goods-(INV)0.1%' )
         ( withholding_tax_type = 'Z1' wtax_type_name = '206 C(1H)-Sale of Goods > 50 Lacs (INV)'   withholding_tax_code = 'Z2' wtax_code_name = '206C(1H)-TCS on sale of goods-(INV)0.1%' )
         ( withholding_tax_type = 'ZR' wtax_type_name = '194R-TDS on Prerequisites/Benefits (INV)'  withholding_tax_code = 'Z1' wtax_code_name = '194R:TDS-Prerequisites/Benefit-(INV)-10%' )
         ( withholding_tax_type = 'ZR' wtax_type_name = '194R-TDS on Prerequisites/Benefits (INV)'  withholding_tax_code = 'Z2' wtax_code_name = '194R:TDS-Prerequisites/Benefit-(INV)-20%'  ) ).


         MODIFY zwt_ty_a_wta_tab FROM TABLE @LTTABLE .
         COMMIT WORK AND WAIT .
  ENDMETHOD.
ENDCLASS.
