module uart_ip_core (PCLK,
    PENABLE,
    PREADY,
    PRESETn,
    PSEL,
    PSLVERR,
    PWRITE,
    framing_error,
    rx_overflow,
    uart_txd,
    uart_rxd,
    PADDR,
    PRDATA,
    PWDATA);
 input PCLK;
 input PENABLE;
 output PREADY;
 input PRESETn;
 input PSEL;
 output PSLVERR;
 input PWRITE;
 output framing_error;
 output rx_overflow;
 output uart_txd;
 input uart_rxd;
 input [7:0] PADDR;
 output [31:0] PRDATA;
 input [31:0] PWDATA;

 wire _0000_;
 wire _0001_;
 wire _0002_;
 wire _0003_;
 wire _0004_;
 wire _0005_;
 wire _0006_;
 wire _0007_;
 wire _0008_;
 wire _0009_;
 wire _0010_;
 wire _0011_;
 wire _0012_;
 wire _0013_;
 wire _0014_;
 wire _0015_;
 wire _0016_;
 wire _0017_;
 wire _0018_;
 wire _0019_;
 wire _0020_;
 wire _0021_;
 wire _0022_;
 wire _0023_;
 wire _0024_;
 wire _0025_;
 wire _0026_;
 wire _0027_;
 wire _0028_;
 wire _0029_;
 wire _0030_;
 wire _0031_;
 wire _0032_;
 wire _0033_;
 wire _0034_;
 wire _0035_;
 wire _0036_;
 wire _0037_;
 wire _0038_;
 wire _0039_;
 wire _0040_;
 wire _0041_;
 wire _0042_;
 wire _0043_;
 wire _0044_;
 wire _0045_;
 wire _0046_;
 wire _0047_;
 wire _0048_;
 wire _0049_;
 wire _0050_;
 wire _0051_;
 wire _0052_;
 wire _0053_;
 wire _0054_;
 wire _0055_;
 wire _0056_;
 wire _0057_;
 wire _0058_;
 wire _0059_;
 wire _0060_;
 wire _0061_;
 wire _0062_;
 wire _0063_;
 wire _0064_;
 wire _0065_;
 wire _0066_;
 wire _0067_;
 wire _0068_;
 wire _0069_;
 wire _0070_;
 wire _0071_;
 wire _0072_;
 wire _0073_;
 wire _0074_;
 wire _0075_;
 wire _0076_;
 wire _0077_;
 wire _0078_;
 wire _0079_;
 wire _0080_;
 wire _0081_;
 wire _0082_;
 wire _0083_;
 wire _0084_;
 wire _0085_;
 wire _0086_;
 wire _0087_;
 wire _0088_;
 wire _0089_;
 wire _0090_;
 wire _0091_;
 wire _0092_;
 wire _0093_;
 wire _0094_;
 wire _0095_;
 wire _0096_;
 wire _0097_;
 wire _0098_;
 wire _0099_;
 wire _0100_;
 wire _0101_;
 wire _0102_;
 wire _0103_;
 wire _0104_;
 wire _0105_;
 wire _0106_;
 wire _0107_;
 wire _0108_;
 wire _0109_;
 wire _0110_;
 wire _0111_;
 wire _0112_;
 wire _0113_;
 wire _0114_;
 wire _0115_;
 wire _0116_;
 wire _0117_;
 wire _0118_;
 wire _0119_;
 wire _0120_;
 wire _0121_;
 wire _0122_;
 wire _0123_;
 wire _0124_;
 wire _0125_;
 wire _0126_;
 wire _0127_;
 wire _0128_;
 wire _0129_;
 wire _0130_;
 wire _0131_;
 wire _0132_;
 wire _0133_;
 wire _0134_;
 wire _0135_;
 wire _0136_;
 wire _0137_;
 wire _0138_;
 wire _0139_;
 wire _0140_;
 wire _0141_;
 wire _0142_;
 wire _0143_;
 wire _0144_;
 wire _0145_;
 wire _0146_;
 wire _0147_;
 wire _0148_;
 wire _0149_;
 wire _0150_;
 wire _0151_;
 wire _0152_;
 wire _0153_;
 wire _0154_;
 wire _0155_;
 wire _0156_;
 wire _0157_;
 wire _0158_;
 wire _0159_;
 wire _0160_;
 wire _0161_;
 wire _0162_;
 wire _0163_;
 wire _0164_;
 wire _0165_;
 wire _0166_;
 wire _0167_;
 wire _0168_;
 wire _0169_;
 wire _0170_;
 wire _0171_;
 wire _0172_;
 wire _0173_;
 wire _0174_;
 wire _0175_;
 wire _0176_;
 wire _0177_;
 wire _0178_;
 wire _0179_;
 wire _0180_;
 wire _0181_;
 wire _0182_;
 wire _0183_;
 wire _0184_;
 wire _0185_;
 wire _0186_;
 wire _0187_;
 wire _0188_;
 wire _0189_;
 wire _0190_;
 wire _0191_;
 wire _0192_;
 wire _0193_;
 wire _0194_;
 wire _0195_;
 wire _0196_;
 wire _0197_;
 wire _0198_;
 wire _0199_;
 wire _0200_;
 wire _0201_;
 wire _0202_;
 wire _0203_;
 wire _0204_;
 wire _0205_;
 wire _0206_;
 wire _0207_;
 wire _0208_;
 wire _0209_;
 wire _0210_;
 wire _0211_;
 wire _0212_;
 wire _0213_;
 wire _0214_;
 wire _0215_;
 wire _0216_;
 wire _0217_;
 wire _0218_;
 wire _0219_;
 wire _0220_;
 wire _0221_;
 wire _0222_;
 wire _0223_;
 wire _0224_;
 wire _0225_;
 wire _0226_;
 wire _0227_;
 wire _0228_;
 wire _0229_;
 wire _0230_;
 wire _0231_;
 wire _0232_;
 wire _0233_;
 wire _0234_;
 wire _0235_;
 wire _0236_;
 wire _0237_;
 wire _0238_;
 wire _0239_;
 wire _0240_;
 wire _0241_;
 wire _0242_;
 wire _0243_;
 wire _0244_;
 wire _0245_;
 wire _0246_;
 wire _0247_;
 wire _0248_;
 wire _0249_;
 wire _0250_;
 wire _0251_;
 wire _0252_;
 wire _0253_;
 wire _0254_;
 wire _0255_;
 wire _0256_;
 wire _0257_;
 wire _0258_;
 wire _0259_;
 wire _0260_;
 wire _0261_;
 wire _0262_;
 wire _0263_;
 wire _0264_;
 wire _0265_;
 wire _0266_;
 wire _0267_;
 wire _0268_;
 wire _0269_;
 wire _0270_;
 wire _0271_;
 wire _0272_;
 wire _0273_;
 wire _0274_;
 wire _0275_;
 wire _0276_;
 wire _0277_;
 wire _0278_;
 wire _0279_;
 wire _0280_;
 wire _0281_;
 wire _0282_;
 wire _0283_;
 wire _0284_;
 wire _0285_;
 wire _0286_;
 wire _0287_;
 wire _0288_;
 wire _0289_;
 wire _0290_;
 wire _0291_;
 wire _0292_;
 wire _0293_;
 wire _0294_;
 wire _0295_;
 wire _0296_;
 wire _0297_;
 wire _0298_;
 wire _0299_;
 wire _0300_;
 wire _0301_;
 wire _0302_;
 wire _0303_;
 wire _0304_;
 wire _0305_;
 wire _0306_;
 wire _0307_;
 wire _0308_;
 wire _0309_;
 wire _0310_;
 wire _0311_;
 wire _0312_;
 wire _0313_;
 wire _0314_;
 wire _0315_;
 wire _0316_;
 wire _0317_;
 wire _0318_;
 wire _0319_;
 wire _0320_;
 wire _0321_;
 wire _0322_;
 wire _0323_;
 wire _0324_;
 wire _0325_;
 wire _0326_;
 wire _0327_;
 wire _0328_;
 wire _0329_;
 wire _0330_;
 wire _0331_;
 wire _0332_;
 wire _0333_;
 wire _0334_;
 wire _0335_;
 wire _0336_;
 wire _0337_;
 wire _0338_;
 wire _0339_;
 wire _0340_;
 wire _0341_;
 wire _0342_;
 wire _0343_;
 wire _0344_;
 wire _0345_;
 wire _0346_;
 wire _0347_;
 wire _0348_;
 wire _0349_;
 wire _0350_;
 wire _0351_;
 wire _0352_;
 wire _0353_;
 wire _0354_;
 wire _0355_;
 wire _0356_;
 wire _0357_;
 wire _0358_;
 wire _0359_;
 wire _0360_;
 wire _0361_;
 wire _0362_;
 wire _0363_;
 wire _0364_;
 wire _0365_;
 wire _0366_;
 wire _0367_;
 wire _0368_;
 wire _0369_;
 wire _0370_;
 wire _0371_;
 wire _0372_;
 wire _0373_;
 wire _0374_;
 wire _0375_;
 wire _0376_;
 wire _0377_;
 wire _0378_;
 wire _0379_;
 wire _0380_;
 wire _0381_;
 wire _0382_;
 wire _0383_;
 wire _0384_;
 wire _0385_;
 wire _0386_;
 wire _0387_;
 wire _0388_;
 wire _0389_;
 wire _0390_;
 wire _0391_;
 wire _0392_;
 wire _0393_;
 wire _0394_;
 wire _0395_;
 wire _0396_;
 wire _0397_;
 wire _0398_;
 wire _0399_;
 wire _0400_;
 wire _0401_;
 wire _0402_;
 wire _0403_;
 wire _0404_;
 wire _0405_;
 wire _0406_;
 wire _0407_;
 wire _0408_;
 wire _0409_;
 wire _0410_;
 wire _0411_;
 wire _0412_;
 wire _0413_;
 wire _0414_;
 wire _0415_;
 wire _0416_;
 wire _0417_;
 wire _0418_;
 wire _0419_;
 wire _0420_;
 wire _0421_;
 wire _0422_;
 wire _0423_;
 wire _0424_;
 wire _0425_;
 wire _0426_;
 wire _0427_;
 wire _0428_;
 wire _0429_;
 wire _0430_;
 wire _0431_;
 wire _0432_;
 wire _0433_;
 wire _0434_;
 wire _0435_;
 wire _0436_;
 wire _0437_;
 wire _0438_;
 wire _0439_;
 wire _0440_;
 wire _0441_;
 wire _0442_;
 wire _0443_;
 wire _0444_;
 wire _0445_;
 wire _0446_;
 wire _0447_;
 wire _0448_;
 wire _0449_;
 wire _0450_;
 wire _0451_;
 wire _0452_;
 wire _0453_;
 wire _0454_;
 wire _0455_;
 wire _0456_;
 wire _0457_;
 wire _0458_;
 wire _0459_;
 wire _0460_;
 wire _0461_;
 wire _0462_;
 wire _0463_;
 wire _0464_;
 wire _0465_;
 wire _0466_;
 wire _0467_;
 wire _0468_;
 wire _0469_;
 wire _0470_;
 wire _0471_;
 wire _0472_;
 wire _0473_;
 wire _0474_;
 wire _0475_;
 wire _0476_;
 wire _0477_;
 wire _0478_;
 wire _0479_;
 wire _0480_;
 wire _0481_;
 wire _0482_;
 wire _0483_;
 wire _0484_;
 wire _0485_;
 wire _0486_;
 wire _0487_;
 wire _0488_;
 wire _0489_;
 wire _0490_;
 wire _0491_;
 wire _0492_;
 wire _0493_;
 wire _0494_;
 wire _0495_;
 wire _0496_;
 wire _0497_;
 wire _0498_;
 wire _0499_;
 wire _0500_;
 wire _0501_;
 wire _0502_;
 wire _0503_;
 wire _0504_;
 wire _0505_;
 wire _0506_;
 wire _0507_;
 wire _0508_;
 wire _0509_;
 wire _0510_;
 wire _0511_;
 wire _0512_;
 wire _0513_;
 wire _0514_;
 wire _0515_;
 wire _0516_;
 wire _0517_;
 wire _0518_;
 wire _0519_;
 wire _0520_;
 wire _0521_;
 wire _0522_;
 wire _0523_;
 wire _0524_;
 wire _0525_;
 wire _0526_;
 wire _0527_;
 wire _0528_;
 wire _0529_;
 wire _0530_;
 wire _0531_;
 wire _0532_;
 wire _0533_;
 wire _0534_;
 wire _0535_;
 wire _0536_;
 wire _0537_;
 wire _0538_;
 wire _0539_;
 wire _0540_;
 wire _0541_;
 wire _0542_;
 wire _0543_;
 wire _0544_;
 wire _0545_;
 wire _0546_;
 wire _0547_;
 wire _0548_;
 wire _0549_;
 wire _0550_;
 wire _0551_;
 wire _0552_;
 wire _0553_;
 wire _0554_;
 wire _0555_;
 wire _0556_;
 wire _0557_;
 wire _0558_;
 wire _0559_;
 wire _0560_;
 wire _0561_;
 wire _0562_;
 wire _0563_;
 wire _0564_;
 wire _0565_;
 wire _0566_;
 wire _0567_;
 wire _0568_;
 wire _0569_;
 wire _0570_;
 wire _0571_;
 wire _0572_;
 wire _0573_;
 wire _0574_;
 wire _0575_;
 wire _0576_;
 wire _0577_;
 wire _0578_;
 wire _0579_;
 wire _0580_;
 wire _0581_;
 wire _0582_;
 wire _0583_;
 wire _0584_;
 wire _0585_;
 wire _0586_;
 wire _0587_;
 wire _0588_;
 wire _0589_;
 wire _0590_;
 wire _0591_;
 wire _0592_;
 wire _0593_;
 wire _0594_;
 wire _0595_;
 wire _0596_;
 wire _0597_;
 wire _0598_;
 wire _0599_;
 wire _0600_;
 wire _0601_;
 wire _0602_;
 wire _0603_;
 wire _0604_;
 wire _0605_;
 wire _0606_;
 wire _0607_;
 wire _0608_;
 wire _0609_;
 wire _0610_;
 wire _0611_;
 wire _0612_;
 wire _0613_;
 wire _0614_;
 wire _0615_;
 wire _0616_;
 wire _0617_;
 wire _0618_;
 wire _0619_;
 wire _0620_;
 wire _0621_;
 wire _0622_;
 wire _0623_;
 wire _0624_;
 wire _0625_;
 wire _0626_;
 wire _0627_;
 wire _0628_;
 wire _0629_;
 wire _0630_;
 wire _0631_;
 wire _0632_;
 wire _0633_;
 wire _0634_;
 wire _0635_;
 wire _0636_;
 wire _0637_;
 wire _0638_;
 wire _0639_;
 wire _0640_;
 wire _0641_;
 wire _0642_;
 wire _0643_;
 wire _0644_;
 wire _0645_;
 wire _0646_;
 wire _0647_;
 wire _0648_;
 wire _0649_;
 wire _0650_;
 wire _0651_;
 wire _0652_;
 wire _0653_;
 wire _0654_;
 wire _0655_;
 wire _0656_;
 wire _0657_;
 wire _0658_;
 wire _0659_;
 wire _0660_;
 wire _0661_;
 wire _0662_;
 wire _0663_;
 wire _0664_;
 wire _0665_;
 wire _0666_;
 wire _0667_;
 wire _0668_;
 wire _0669_;
 wire _0670_;
 wire _0671_;
 wire _0672_;
 wire _0673_;
 wire _0674_;
 wire _0675_;
 wire _0676_;
 wire _0677_;
 wire _0678_;
 wire _0679_;
 wire _0680_;
 wire _0681_;
 wire _0682_;
 wire _0683_;
 wire _0684_;
 wire _0685_;
 wire _0686_;
 wire _0687_;
 wire _0688_;
 wire _0689_;
 wire _0690_;
 wire _0691_;
 wire _0692_;
 wire _0693_;
 wire _0694_;
 wire _0695_;
 wire _0696_;
 wire _0697_;
 wire _0698_;
 wire _0699_;
 wire _0700_;
 wire _0701_;
 wire _0702_;
 wire _0703_;
 wire _0704_;
 wire _0705_;
 wire _0706_;
 wire _0707_;
 wire _0708_;
 wire _0709_;
 wire _0710_;
 wire _0711_;
 wire _0712_;
 wire _0713_;
 wire _0714_;
 wire _0715_;
 wire _0716_;
 wire _0717_;
 wire _0718_;
 wire _0719_;
 wire _0720_;
 wire _0721_;
 wire _0722_;
 wire _0723_;
 wire _0724_;
 wire _0725_;
 wire _0726_;
 wire _0727_;
 wire _0728_;
 wire _0729_;
 wire _0730_;
 wire _0731_;
 wire _0732_;
 wire _0733_;
 wire _0734_;
 wire _0735_;
 wire _0736_;
 wire _0737_;
 wire _0738_;
 wire _0739_;
 wire _0740_;
 wire _0741_;
 wire _0742_;
 wire _0743_;
 wire _0744_;
 wire _0745_;
 wire _0746_;
 wire _0747_;
 wire _0748_;
 wire _0749_;
 wire _0750_;
 wire _0751_;
 wire _0752_;
 wire _0753_;
 wire _0754_;
 wire _0755_;
 wire _0756_;
 wire _0757_;
 wire _0758_;
 wire _0759_;
 wire _0760_;
 wire _0761_;
 wire _0762_;
 wire _0763_;
 wire _0764_;
 wire _0765_;
 wire _0766_;
 wire _0767_;
 wire _0768_;
 wire _0769_;
 wire _0770_;
 wire _0771_;
 wire _0772_;
 wire _0773_;
 wire _0774_;
 wire _0775_;
 wire _0776_;
 wire _0777_;
 wire _0778_;
 wire _0779_;
 wire _0780_;
 wire _0781_;
 wire _0782_;
 wire _0783_;
 wire _0784_;
 wire _0785_;
 wire _0786_;
 wire _0787_;
 wire _0788_;
 wire _0789_;
 wire _0790_;
 wire _0791_;
 wire _0792_;
 wire _0793_;
 wire _0794_;
 wire _0795_;
 wire _0796_;
 wire _0797_;
 wire _0798_;
 wire _0799_;
 wire _0800_;
 wire _0801_;
 wire _0802_;
 wire _0803_;
 wire _0804_;
 wire _0805_;
 wire _0806_;
 wire _0807_;
 wire _0808_;
 wire _0809_;
 wire _0810_;
 wire _0811_;
 wire _0812_;
 wire _0813_;
 wire _0814_;
 wire _0815_;
 wire _0816_;
 wire _0817_;
 wire \apb_interface.rx_pending ;
 wire \receiver.framing_error ;
 wire \receiver.rx_busy ;
 wire \receiver.rx_sync1 ;
 wire \receiver.rx_sync2 ;
 wire \receiver.rx_valid ;
 wire \rx_fifo.overflow ;
 wire \transmitter.tx ;
 wire \transmitter.tx_busy ;
 wire \transmitter.tx_done ;
 wire tx_start;
 wire zero_;
 wire clknet_leaf_0_PCLK;
 wire clknet_leaf_1_PCLK;
 wire clknet_leaf_2_PCLK;
 wire clknet_leaf_3_PCLK;
 wire clknet_leaf_4_PCLK;
 wire clknet_leaf_5_PCLK;
 wire clknet_leaf_6_PCLK;
 wire clknet_leaf_7_PCLK;
 wire clknet_leaf_8_PCLK;
 wire clknet_leaf_9_PCLK;
 wire clknet_leaf_10_PCLK;
 wire clknet_leaf_11_PCLK;
 wire clknet_leaf_12_PCLK;
 wire clknet_leaf_13_PCLK;
 wire clknet_leaf_14_PCLK;
 wire clknet_leaf_15_PCLK;
 wire clknet_leaf_16_PCLK;
 wire clknet_leaf_17_PCLK;
 wire clknet_leaf_18_PCLK;
 wire clknet_leaf_19_PCLK;
 wire clknet_leaf_20_PCLK;
 wire clknet_leaf_21_PCLK;
 wire clknet_leaf_22_PCLK;
 wire clknet_leaf_23_PCLK;
 wire clknet_leaf_24_PCLK;
 wire clknet_leaf_25_PCLK;
 wire clknet_leaf_26_PCLK;
 wire clknet_leaf_27_PCLK;
 wire clknet_leaf_28_PCLK;
 wire clknet_leaf_29_PCLK;
 wire clknet_leaf_30_PCLK;
 wire clknet_leaf_31_PCLK;
 wire clknet_leaf_32_PCLK;
 wire clknet_leaf_33_PCLK;
 wire clknet_leaf_34_PCLK;
 wire clknet_leaf_35_PCLK;
 wire clknet_leaf_36_PCLK;
 wire clknet_leaf_37_PCLK;
 wire clknet_leaf_38_PCLK;
 wire clknet_leaf_39_PCLK;
 wire clknet_leaf_40_PCLK;
 wire clknet_leaf_41_PCLK;
 wire clknet_leaf_42_PCLK;
 wire clknet_leaf_43_PCLK;
 wire clknet_leaf_44_PCLK;
 wire clknet_leaf_45_PCLK;
 wire clknet_leaf_46_PCLK;
 wire clknet_leaf_47_PCLK;
 wire clknet_leaf_48_PCLK;
 wire clknet_leaf_49_PCLK;
 wire clknet_leaf_50_PCLK;
 wire clknet_leaf_51_PCLK;
 wire clknet_leaf_52_PCLK;
 wire clknet_leaf_53_PCLK;
 wire clknet_leaf_54_PCLK;
 wire clknet_leaf_55_PCLK;
 wire clknet_leaf_56_PCLK;
 wire clknet_leaf_57_PCLK;
 wire clknet_leaf_58_PCLK;
 wire clknet_leaf_59_PCLK;
 wire clknet_leaf_60_PCLK;
 wire clknet_leaf_61_PCLK;
 wire clknet_leaf_62_PCLK;
 wire clknet_leaf_63_PCLK;
 wire clknet_leaf_64_PCLK;
 wire clknet_leaf_65_PCLK;
 wire clknet_leaf_66_PCLK;
 wire clknet_leaf_67_PCLK;
 wire clknet_leaf_68_PCLK;
 wire clknet_leaf_69_PCLK;
 wire clknet_leaf_70_PCLK;
 wire clknet_leaf_71_PCLK;
 wire clknet_leaf_72_PCLK;
 wire clknet_leaf_73_PCLK;
 wire clknet_leaf_74_PCLK;
 wire clknet_leaf_75_PCLK;
 wire clknet_leaf_76_PCLK;
 wire clknet_leaf_77_PCLK;
 wire clknet_leaf_78_PCLK;
 wire clknet_leaf_79_PCLK;
 wire clknet_leaf_80_PCLK;
 wire clknet_leaf_81_PCLK;
 wire clknet_leaf_82_PCLK;
 wire clknet_leaf_83_PCLK;
 wire clknet_leaf_84_PCLK;
 wire clknet_leaf_85_PCLK;
 wire clknet_leaf_86_PCLK;
 wire clknet_leaf_87_PCLK;
 wire clknet_leaf_88_PCLK;
 wire clknet_0_PCLK;
 wire clknet_3_0__leaf_PCLK;
 wire clknet_3_1__leaf_PCLK;
 wire clknet_3_2__leaf_PCLK;
 wire clknet_3_3__leaf_PCLK;
 wire clknet_3_4__leaf_PCLK;
 wire clknet_3_5__leaf_PCLK;
 wire clknet_3_6__leaf_PCLK;
 wire clknet_3_7__leaf_PCLK;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net20;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire [1:0] \apb_interface.control_reg ;
 wire [2:0] \receiver.bit_index ;
 wire [12:0] \receiver.clk_count ;
 wire [7:0] \receiver.rx_data ;
 wire [7:0] \receiver.shift_reg ;
 wire [3:0] \receiver.state ;
 wire [4:0] \rx_fifo.count ;
 wire [7:0] \rx_fifo.data_out ;
 wire [7:0] \rx_fifo.mem[0] ;
 wire [7:0] \rx_fifo.mem[10] ;
 wire [7:0] \rx_fifo.mem[11] ;
 wire [7:0] \rx_fifo.mem[12] ;
 wire [7:0] \rx_fifo.mem[13] ;
 wire [7:0] \rx_fifo.mem[14] ;
 wire [7:0] \rx_fifo.mem[15] ;
 wire [7:0] \rx_fifo.mem[1] ;
 wire [7:0] \rx_fifo.mem[2] ;
 wire [7:0] \rx_fifo.mem[3] ;
 wire [7:0] \rx_fifo.mem[4] ;
 wire [7:0] \rx_fifo.mem[5] ;
 wire [7:0] \rx_fifo.mem[6] ;
 wire [7:0] \rx_fifo.mem[7] ;
 wire [7:0] \rx_fifo.mem[8] ;
 wire [7:0] \rx_fifo.mem[9] ;
 wire [3:0] \rx_fifo.rd_ptr ;
 wire [3:0] \rx_fifo.wr_ptr ;
 wire [2:0] \transmitter.bit_index ;
 wire [12:0] \transmitter.clk_count ;
 wire [7:0] \transmitter.shift_reg ;
 wire [3:0] \transmitter.state ;
 wire [4:0] \tx_fifo.count ;
 wire [7:0] \tx_fifo.data_out ;
 wire [7:0] \tx_fifo.mem[0] ;
 wire [7:0] \tx_fifo.mem[10] ;
 wire [7:0] \tx_fifo.mem[11] ;
 wire [7:0] \tx_fifo.mem[12] ;
 wire [7:0] \tx_fifo.mem[13] ;
 wire [7:0] \tx_fifo.mem[14] ;
 wire [7:0] \tx_fifo.mem[15] ;
 wire [7:0] \tx_fifo.mem[1] ;
 wire [7:0] \tx_fifo.mem[2] ;
 wire [7:0] \tx_fifo.mem[3] ;
 wire [7:0] \tx_fifo.mem[4] ;
 wire [7:0] \tx_fifo.mem[5] ;
 wire [7:0] \tx_fifo.mem[6] ;
 wire [7:0] \tx_fifo.mem[7] ;
 wire [7:0] \tx_fifo.mem[8] ;
 wire [7:0] \tx_fifo.mem[9] ;
 wire [3:0] \tx_fifo.rd_ptr ;
 wire [3:0] \tx_fifo.wr_ptr ;
 wire [2:0] tx_state;

 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_0 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_1 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_10 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_11 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_12 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_13 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_2 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_3 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_4 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_5 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_6 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_7 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_8 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_9 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_77 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_78 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_79 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_80 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_81 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_82 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_83 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_84 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_85 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_86 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_87 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_88 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_89 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_90 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_91 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_92 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_93 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_94 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_95 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_96 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_97 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_100 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_101 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_102 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_103 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_104 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_98 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_99 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_105 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_106 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_107 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_108 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_109 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_110 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_111 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_112 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_113 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_114 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_115 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_116 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_117 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_118 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_119 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_120 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_121 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_122 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_123 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_124 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_125 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_126 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_127 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_128 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_129 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_130 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_131 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_132 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_133 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_134 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_135 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_136 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_137 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_138 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_139 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_140 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_141 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_142 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_143 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_144 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_145 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_146 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_14 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_15 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_16 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_17 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_18 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_19 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_20 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_147 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_148 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_149 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_150 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_151 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_152 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_153 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_154 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_155 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_156 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_157 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_158 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_159 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_160 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_161 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_162 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_163 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_164 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_165 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_166 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_167 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_168 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_169 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_170 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_171 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_172 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_173 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_174 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_175 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_176 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_177 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_178 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_179 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_180 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_181 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_182 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_183 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_184 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_185 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_186 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_187 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_188 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_189 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_190 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_191 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_192 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_193 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_194 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_195 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_196 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_197 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_198 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_199 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_200 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_201 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_202 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_203 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_204 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_205 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_206 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_207 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_208 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_209 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_210 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_211 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_212 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_213 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_214 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_215 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_216 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_21 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_22 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_23 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_24 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_25 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_26 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_27 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_217 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_218 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_219 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_220 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_221 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_222 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_223 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_224 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_225 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_226 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_227 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_228 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_229 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_230 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_231 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_232 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_233 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_234 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_235 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_236 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_237 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_238 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_239 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_240 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_241 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_242 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_243 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_244 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_245 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_246 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_247 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_248 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_249 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_250 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_251 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_252 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_253 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_254 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_255 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_256 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_257 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_258 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_259 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_260 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_261 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_262 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_263 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_264 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_265 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_266 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_267 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_268 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_269 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_270 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_271 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_272 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_273 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_274 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_275 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_276 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_277 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_278 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_279 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_280 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_281 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_282 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_283 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_284 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_285 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_286 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_28 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_29 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_30 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_31 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_32 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_33 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_34 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_287 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_288 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_289 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_290 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_291 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_292 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_293 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_294 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_295 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_296 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_297 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_298 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_299 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_300 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_301 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_302 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_303 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_304 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_305 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_306 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_307 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_308 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_309 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_310 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_311 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_312 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_313 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_314 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_315 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_316 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_317 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_318 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_319 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_320 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_321 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_322 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_323 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_324 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_325 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_326 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_327 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_328 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_329 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_330 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_331 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_332 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_333 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_334 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_335 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_336 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_337 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_338 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_339 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_340 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_341 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_342 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_343 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_344 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_345 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_346 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_347 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_348 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_349 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_350 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_351 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_352 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_353 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_354 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_355 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_356 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_35 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_36 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_37 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_38 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_39 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_40 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_41 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_357 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_358 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_359 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_360 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_361 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_362 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_363 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_364 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_365 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_366 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_367 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_368 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_369 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_370 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_371 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_372 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_373 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_374 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_375 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_376 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_377 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_378 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_379 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_380 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_381 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_382 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_383 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_384 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_385 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_386 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_387 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_388 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_389 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_390 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_391 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_392 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_393 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_394 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_395 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_396 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_397 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_398 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_399 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_400 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_401 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_402 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_403 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_404 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_405 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_406 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_407 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_408 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_409 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_410 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_411 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_412 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_413 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_414 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_415 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_416 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_417 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_418 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_419 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_420 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_421 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_422 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_423 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_424 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_425 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_426 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_42 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_43 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_44 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_45 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_46 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_47 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_48 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_427 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_428 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_429 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_430 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_431 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_432 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_433 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_434 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_435 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_436 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_437 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_438 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_439 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_440 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_441 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_442 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_443 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_444 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_445 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_446 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_447 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_448 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_449 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_450 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_451 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_452 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_453 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_454 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_455 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_456 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_457 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_458 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_459 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_460 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_461 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_462 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_463 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_464 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_465 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_466 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_467 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_468 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_469 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_470 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_471 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_472 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_473 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_474 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_475 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_476 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_477 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_478 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_479 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_480 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_481 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_482 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_483 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_484 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_485 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_486 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_487 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_488 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_489 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_490 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_491 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_492 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_493 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_494 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_495 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_496 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_49 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_50 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_51 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_52 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_53 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_54 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_55 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_497 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_498 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_499 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_500 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_501 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_502 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_503 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_504 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_505 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_506 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_507 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_508 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_509 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_510 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_511 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_512 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_513 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_514 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_515 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_516 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_517 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_518 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_519 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_520 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_521 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_522 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_523 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_524 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_56 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_57 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_58 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_59 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_60 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_61 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_62 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_63 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_64 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_65 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_66 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_67 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_68 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_69 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_70 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_71 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_72 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_73 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_74 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_75 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_76 ();
 sky130_fd_sc_hd__clkinv_1 _0818_ (.A(\receiver.bit_index [0]),
    .Y(_0704_));
 sky130_fd_sc_hd__clkinv_1 _0819_ (.A(\tx_fifo.count [3]),
    .Y(_0705_));
 sky130_fd_sc_hd__clkinv_1 _0820_ (.A(PRESETn),
    .Y(_0706_));
 sky130_fd_sc_hd__clkinv_1 _0821_ (.A(net9),
    .Y(_0707_));
 sky130_fd_sc_hd__clkinv_1 _0822_ (.A(net11),
    .Y(_0708_));
 sky130_fd_sc_hd__clkinv_1 _0823_ (.A(\receiver.rx_sync2 ),
    .Y(_0709_));
 sky130_fd_sc_hd__clkinv_1 _0824_ (.A(\receiver.state [2]),
    .Y(_0710_));
 sky130_fd_sc_hd__clkinv_1 _0825_ (.A(\receiver.state [0]),
    .Y(_0711_));
 sky130_fd_sc_hd__clkinv_1 _0826_ (.A(\transmitter.tx_done ),
    .Y(_0712_));
 sky130_fd_sc_hd__nand2_1 _0827_ (.A(net20),
    .B(net23),
    .Y(_0713_));
 sky130_fd_sc_hd__lpflow_inputiso1p_1 _0828_ (.A(PADDR[1]),
    .SLEEP(PADDR[0]),
    .X(_0714_));
 sky130_fd_sc_hd__or4_1 _0829_ (.A(PADDR[5]),
    .B(PADDR[4]),
    .C(PADDR[7]),
    .D(net27),
    .X(_0715_));
 sky130_fd_sc_hd__nor2_1 _0830_ (.A(_0714_),
    .B(net28),
    .Y(_0716_));
 sky130_fd_sc_hd__lpflow_inputiso1p_1 _0831_ (.A(_0714_),
    .SLEEP(_0715_),
    .X(_0717_));
 sky130_fd_sc_hd__nor4_1 _0832_ (.A(PADDR[3]),
    .B(_0708_),
    .C(_0714_),
    .D(_0715_),
    .Y(_0718_));
 sky130_fd_sc_hd__or4_1 _0833_ (.A(net26),
    .B(_0708_),
    .C(_0714_),
    .D(_0715_),
    .X(_0719_));
 sky130_fd_sc_hd__nor4_1 _0834_ (.A(\rx_fifo.count [3]),
    .B(\rx_fifo.count [2]),
    .C(\rx_fifo.count [1]),
    .D(\rx_fifo.count [0]),
    .Y(_0720_));
 sky130_fd_sc_hd__or4_1 _0835_ (.A(\rx_fifo.count [3]),
    .B(\rx_fifo.count [2]),
    .C(\rx_fifo.count [1]),
    .D(\rx_fifo.count [0]),
    .X(_0721_));
 sky130_fd_sc_hd__nor2_1 _0836_ (.A(\rx_fifo.count [4]),
    .B(_0721_),
    .Y(_0722_));
 sky130_fd_sc_hd__nor3_1 _0837_ (.A(\rx_fifo.count [4]),
    .B(\apb_interface.rx_pending ),
    .C(_0721_),
    .Y(_0723_));
 sky130_fd_sc_hd__o21ai_0 _0838_ (.A1(net9),
    .A2(_0723_),
    .B1(_0718_),
    .Y(_0724_));
 sky130_fd_sc_hd__nor4_1 _0839_ (.A(\tx_fifo.count [3]),
    .B(\tx_fifo.count [2]),
    .C(\tx_fifo.count [1]),
    .D(\tx_fifo.count [0]),
    .Y(_0725_));
 sky130_fd_sc_hd__nand2_1 _0840_ (.A(\tx_fifo.count [4]),
    .B(_0725_),
    .Y(_0726_));
 sky130_fd_sc_hd__clkinv_1 _0841_ (.A(_0726_),
    .Y(_0727_));
 sky130_fd_sc_hd__a2111o_1 _0842_ (.A1(net9),
    .A2(_0726_),
    .B1(_0717_),
    .C1(net11),
    .D1(PADDR[3]),
    .X(_0728_));
 sky130_fd_sc_hd__nor4b_1 _0843_ (.A(PADDR[2]),
    .B(_0714_),
    .C(_0715_),
    .D_N(PADDR[3]),
    .Y(_0729_));
 sky130_fd_sc_hd__nand2_1 _0844_ (.A(net9),
    .B(_0729_),
    .Y(_0730_));
 sky130_fd_sc_hd__a41o_1 _0845_ (.A1(_0716_),
    .A2(_0724_),
    .A3(_0728_),
    .A4(_0730_),
    .B1(net21),
    .X(_0731_));
 sky130_fd_sc_hd__clkinv_1 _0846_ (.A(net22),
    .Y(PSLVERR));
 sky130_fd_sc_hd__and3_1 _0847_ (.A(\transmitter.clk_count [1]),
    .B(\transmitter.clk_count [0]),
    .C(\transmitter.clk_count [2]),
    .X(_0732_));
 sky130_fd_sc_hd__nand3_1 _0848_ (.A(\transmitter.clk_count [1]),
    .B(\transmitter.clk_count [0]),
    .C(\transmitter.clk_count [2]),
    .Y(_0733_));
 sky130_fd_sc_hd__nand3b_1 _0849_ (.A_N(\transmitter.clk_count [11]),
    .B(\transmitter.clk_count [10]),
    .C(\transmitter.clk_count [12]),
    .Y(_0734_));
 sky130_fd_sc_hd__nor4b_1 _0850_ (.A(\transmitter.clk_count [7]),
    .B(\transmitter.clk_count [9]),
    .C(\transmitter.clk_count [8]),
    .D_N(\transmitter.clk_count [6]),
    .Y(_0735_));
 sky130_fd_sc_hd__nand3b_1 _0851_ (.A_N(\transmitter.clk_count [5]),
    .B(\transmitter.clk_count [4]),
    .C(_0735_),
    .Y(_0736_));
 sky130_fd_sc_hd__nor4_1 _0852_ (.A(\transmitter.clk_count [3]),
    .B(_0733_),
    .C(_0734_),
    .D(_0736_),
    .Y(_0737_));
 sky130_fd_sc_hd__or4_1 _0853_ (.A(\transmitter.clk_count [3]),
    .B(_0733_),
    .C(_0734_),
    .D(_0736_),
    .X(_0738_));
 sky130_fd_sc_hd__and3_1 _0854_ (.A(net4),
    .B(\transmitter.state [3]),
    .C(_0737_),
    .X(_0221_));
 sky130_fd_sc_hd__nand2b_1 _0855_ (.A_N(tx_start),
    .B(\transmitter.state [0]),
    .Y(_0739_));
 sky130_fd_sc_hd__nand3b_1 _0856_ (.A_N(_0221_),
    .B(_0739_),
    .C(net4),
    .Y(_0005_));
 sky130_fd_sc_hd__nand2_1 _0857_ (.A(\transmitter.state [3]),
    .B(_0738_),
    .Y(_0740_));
 sky130_fd_sc_hd__nand2_1 _0858_ (.A(\transmitter.bit_index [1]),
    .B(\transmitter.bit_index [0]),
    .Y(_0741_));
 sky130_fd_sc_hd__nand3_1 _0859_ (.A(\transmitter.bit_index [2]),
    .B(\transmitter.bit_index [1]),
    .C(\transmitter.bit_index [0]),
    .Y(_0742_));
 sky130_fd_sc_hd__and2_0 _0860_ (.A(\transmitter.state [1]),
    .B(_0737_),
    .X(_0743_));
 sky130_fd_sc_hd__nand2b_1 _0861_ (.A_N(_0742_),
    .B(_0743_),
    .Y(_0744_));
 sky130_fd_sc_hd__a21oi_1 _0862_ (.A1(_0740_),
    .A2(_0744_),
    .B1(_0706_),
    .Y(_0008_));
 sky130_fd_sc_hd__nand2_1 _0863_ (.A(\transmitter.state [2]),
    .B(_0738_),
    .Y(_0745_));
 sky130_fd_sc_hd__nand2_1 _0864_ (.A(tx_start),
    .B(\transmitter.state [0]),
    .Y(_0746_));
 sky130_fd_sc_hd__a21oi_1 _0865_ (.A1(_0745_),
    .A2(_0746_),
    .B1(_0706_),
    .Y(_0007_));
 sky130_fd_sc_hd__nor2_1 _0866_ (.A(_0706_),
    .B(_0737_),
    .Y(_0747_));
 sky130_fd_sc_hd__nand2_1 _0867_ (.A(\transmitter.state [1]),
    .B(_0747_),
    .Y(_0748_));
 sky130_fd_sc_hd__a21oi_1 _0868_ (.A1(\transmitter.state [1]),
    .A2(_0742_),
    .B1(\transmitter.state [2]),
    .Y(_0749_));
 sky130_fd_sc_hd__o31ai_1 _0869_ (.A1(_0706_),
    .A2(_0738_),
    .A3(_0749_),
    .B1(_0748_),
    .Y(_0006_));
 sky130_fd_sc_hd__nand4b_1 _0870_ (.A_N(\receiver.clk_count [7]),
    .B(\receiver.clk_count [6]),
    .C(\receiver.clk_count [12]),
    .D(\receiver.clk_count [4]),
    .Y(_0750_));
 sky130_fd_sc_hd__nor3_1 _0871_ (.A(\receiver.clk_count [3]),
    .B(\receiver.clk_count [5]),
    .C(_0750_),
    .Y(_0751_));
 sky130_fd_sc_hd__and2_0 _0872_ (.A(\receiver.clk_count [1]),
    .B(\receiver.clk_count [0]),
    .X(_0752_));
 sky130_fd_sc_hd__and3_1 _0873_ (.A(\receiver.clk_count [1]),
    .B(\receiver.clk_count [0]),
    .C(\receiver.clk_count [2]),
    .X(_0753_));
 sky130_fd_sc_hd__nor4b_1 _0874_ (.A(\receiver.clk_count [9]),
    .B(\receiver.clk_count [8]),
    .C(\receiver.clk_count [11]),
    .D_N(\receiver.clk_count [10]),
    .Y(_0754_));
 sky130_fd_sc_hd__nand3_1 _0875_ (.A(_0751_),
    .B(_0753_),
    .C(_0754_),
    .Y(_0755_));
 sky130_fd_sc_hd__clkinv_1 _0876_ (.A(_0755_),
    .Y(_0756_));
 sky130_fd_sc_hd__nand2_1 _0877_ (.A(\receiver.bit_index [1]),
    .B(\receiver.bit_index [0]),
    .Y(_0757_));
 sky130_fd_sc_hd__nand3_1 _0878_ (.A(\receiver.bit_index [2]),
    .B(\receiver.bit_index [1]),
    .C(\receiver.bit_index [0]),
    .Y(_0758_));
 sky130_fd_sc_hd__o211ai_1 _0879_ (.A1(_0755_),
    .A2(_0758_),
    .B1(net4),
    .C1(\receiver.state [1]),
    .Y(_0759_));
 sky130_fd_sc_hd__nand2_1 _0880_ (.A(net4),
    .B(_0709_),
    .Y(_0760_));
 sky130_fd_sc_hd__nor4bb_1 _0881_ (.A(\receiver.clk_count [2]),
    .B(\receiver.clk_count [4]),
    .C_N(\receiver.clk_count [5]),
    .D_N(\receiver.clk_count [3]),
    .Y(_0761_));
 sky130_fd_sc_hd__or4b_1 _0882_ (.A(\receiver.clk_count [7]),
    .B(\receiver.clk_count [6]),
    .C(\receiver.clk_count [12]),
    .D_N(\receiver.clk_count [9]),
    .X(_0762_));
 sky130_fd_sc_hd__nor4b_1 _0883_ (.A(\receiver.clk_count [8]),
    .B(\receiver.clk_count [10]),
    .C(_0762_),
    .D_N(\receiver.clk_count [11]),
    .Y(_0763_));
 sky130_fd_sc_hd__nand4_1 _0884_ (.A(\receiver.state [2]),
    .B(_0752_),
    .C(_0761_),
    .D(_0763_),
    .Y(_0764_));
 sky130_fd_sc_hd__o21ai_0 _0885_ (.A1(_0760_),
    .A2(_0764_),
    .B1(_0759_),
    .Y(_0002_));
 sky130_fd_sc_hd__nand3_1 _0886_ (.A(net4),
    .B(\receiver.state [3]),
    .C(_0755_),
    .Y(_0765_));
 sky130_fd_sc_hd__nand4_1 _0887_ (.A(\receiver.bit_index [2]),
    .B(\receiver.bit_index [1]),
    .C(\receiver.bit_index [0]),
    .D(\receiver.state [1]),
    .Y(_0766_));
 sky130_fd_sc_hd__o31ai_1 _0888_ (.A1(_0706_),
    .A2(_0755_),
    .A3(_0766_),
    .B1(_0765_),
    .Y(_0004_));
 sky130_fd_sc_hd__a21oi_1 _0889_ (.A1(_0711_),
    .A2(_0764_),
    .B1(_0709_),
    .Y(_0767_));
 sky130_fd_sc_hd__nand3_1 _0890_ (.A(net4),
    .B(\receiver.state [3]),
    .C(_0756_),
    .Y(_0768_));
 sky130_fd_sc_hd__nand3b_1 _0891_ (.A_N(_0767_),
    .B(_0768_),
    .C(net4),
    .Y(_0001_));
 sky130_fd_sc_hd__and2_0 _0892_ (.A(net4),
    .B(tx_state[2]),
    .X(_0043_));
 sky130_fd_sc_hd__a31o_1 _0893_ (.A1(net4),
    .A2(_0712_),
    .A3(tx_state[1]),
    .B1(_0043_),
    .X(_0010_));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _0894_ (.A(_0725_),
    .SLEEP(\tx_fifo.count [4]),
    .X(_0769_));
 sky130_fd_sc_hd__nand3_1 _0895_ (.A(\apb_interface.control_reg [0]),
    .B(net1),
    .C(tx_state[0]),
    .Y(_0770_));
 sky130_fd_sc_hd__or3_1 _0896_ (.A(\transmitter.tx_busy ),
    .B(_0769_),
    .C(_0770_),
    .X(_0771_));
 sky130_fd_sc_hd__clkinv_1 _0897_ (.A(_0771_),
    .Y(_0000_));
 sky130_fd_sc_hd__a221o_1 _0898_ (.A1(\transmitter.tx_done ),
    .A2(tx_state[1]),
    .B1(_0771_),
    .B2(tx_state[0]),
    .C1(_0706_),
    .X(_0009_));
 sky130_fd_sc_hd__a31oi_1 _0899_ (.A1(_0752_),
    .A2(_0761_),
    .A3(_0763_),
    .B1(_0710_),
    .Y(_0772_));
 sky130_fd_sc_hd__nand2_1 _0900_ (.A(net4),
    .B(_0772_),
    .Y(_0773_));
 sky130_fd_sc_hd__o21ai_0 _0901_ (.A1(_0711_),
    .A2(_0760_),
    .B1(_0773_),
    .Y(_0003_));
 sky130_fd_sc_hd__nor4_1 _0902_ (.A(\apb_interface.rx_pending ),
    .B(net9),
    .C(_0719_),
    .D(_0722_),
    .Y(_0774_));
 sky130_fd_sc_hd__nand3_1 _0903_ (.A(net20),
    .B(net23),
    .C(_0774_),
    .Y(PREADY));
 sky130_fd_sc_hd__nor2_1 _0904_ (.A(PWRITE),
    .B(_0713_),
    .Y(_0775_));
 sky130_fd_sc_hd__nand3_1 _0905_ (.A(PENABLE),
    .B(PSEL),
    .C(_0707_),
    .Y(_0776_));
 sky130_fd_sc_hd__and2_0 _0906_ (.A(\apb_interface.rx_pending ),
    .B(_0718_),
    .X(_0777_));
 sky130_fd_sc_hd__and3_1 _0907_ (.A(net26),
    .B(net11),
    .C(net29),
    .X(_0778_));
 sky130_fd_sc_hd__a222oi_1 _0908_ (.A1(\rx_fifo.data_out [0]),
    .A2(_0777_),
    .B1(_0778_),
    .B2(\apb_interface.control_reg [0]),
    .C1(_0727_),
    .C2(_0729_),
    .Y(_0779_));
 sky130_fd_sc_hd__nor2_1 _0909_ (.A(_0776_),
    .B(_0779_),
    .Y(PRDATA[0]));
 sky130_fd_sc_hd__a222oi_1 _0910_ (.A1(\rx_fifo.data_out [1]),
    .A2(_0777_),
    .B1(_0778_),
    .B2(\apb_interface.control_reg [1]),
    .C1(_0729_),
    .C2(_0769_),
    .Y(_0780_));
 sky130_fd_sc_hd__nor2_1 _0911_ (.A(_0776_),
    .B(_0780_),
    .Y(PRDATA[1]));
 sky130_fd_sc_hd__nand2_1 _0912_ (.A(\rx_fifo.count [4]),
    .B(_0720_),
    .Y(_0781_));
 sky130_fd_sc_hd__a32oi_1 _0913_ (.A1(\rx_fifo.count [4]),
    .A2(_0720_),
    .A3(_0729_),
    .B1(_0777_),
    .B2(\rx_fifo.data_out [2]),
    .Y(_0782_));
 sky130_fd_sc_hd__nor2_1 _0914_ (.A(_0776_),
    .B(_0782_),
    .Y(PRDATA[2]));
 sky130_fd_sc_hd__a22oi_1 _0915_ (.A1(_0722_),
    .A2(_0729_),
    .B1(_0777_),
    .B2(\rx_fifo.data_out [3]),
    .Y(_0783_));
 sky130_fd_sc_hd__nor2_1 _0916_ (.A(_0776_),
    .B(_0783_),
    .Y(PRDATA[3]));
 sky130_fd_sc_hd__a22oi_1 _0917_ (.A1(\transmitter.tx_busy ),
    .A2(_0729_),
    .B1(_0777_),
    .B2(\rx_fifo.data_out [4]),
    .Y(_0784_));
 sky130_fd_sc_hd__nor2_1 _0918_ (.A(_0776_),
    .B(_0784_),
    .Y(PRDATA[4]));
 sky130_fd_sc_hd__a22oi_1 _0919_ (.A1(\receiver.rx_busy ),
    .A2(_0729_),
    .B1(_0777_),
    .B2(\rx_fifo.data_out [5]),
    .Y(_0785_));
 sky130_fd_sc_hd__nor2_1 _0920_ (.A(_0776_),
    .B(_0785_),
    .Y(PRDATA[5]));
 sky130_fd_sc_hd__and3_1 _0921_ (.A(\rx_fifo.data_out [6]),
    .B(_0775_),
    .C(_0777_),
    .X(PRDATA[6]));
 sky130_fd_sc_hd__and3_1 _0922_ (.A(\rx_fifo.data_out [7]),
    .B(_0775_),
    .C(_0777_),
    .X(PRDATA[7]));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _0923_ (.A(\rx_fifo.wr_ptr [3]),
    .SLEEP(\rx_fifo.wr_ptr [2]),
    .X(_0786_));
 sky130_fd_sc_hd__nand3_1 _0924_ (.A(\apb_interface.control_reg [1]),
    .B(net1),
    .C(\receiver.rx_valid ),
    .Y(_0787_));
 sky130_fd_sc_hd__nand3_1 _0925_ (.A(net1),
    .B(PENABLE),
    .C(PSEL),
    .Y(_0788_));
 sky130_fd_sc_hd__nand4_1 _0926_ (.A(net1),
    .B(net20),
    .C(net23),
    .D(_0774_),
    .Y(_0789_));
 sky130_fd_sc_hd__clkinv_1 _0927_ (.A(_0789_),
    .Y(_0052_));
 sky130_fd_sc_hd__a31oi_1 _0928_ (.A1(\rx_fifo.count [4]),
    .A2(_0720_),
    .A3(_0789_),
    .B1(_0787_),
    .Y(_0790_));
 sky130_fd_sc_hd__nand3_1 _0929_ (.A(\rx_fifo.wr_ptr [1]),
    .B(\rx_fifo.wr_ptr [0]),
    .C(_0790_),
    .Y(_0791_));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _0930_ (.A(_0786_),
    .SLEEP(_0791_),
    .X(_0792_));
 sky130_fd_sc_hd__mux2_1 _0931_ (.A0(\rx_fifo.mem[11] [0]),
    .A1(\receiver.rx_data [0]),
    .S(_0792_),
    .X(_0011_));
 sky130_fd_sc_hd__mux2_1 _0932_ (.A0(\rx_fifo.mem[11] [1]),
    .A1(\receiver.rx_data [1]),
    .S(_0792_),
    .X(_0012_));
 sky130_fd_sc_hd__mux2_1 _0933_ (.A0(\rx_fifo.mem[11] [2]),
    .A1(\receiver.rx_data [2]),
    .S(_0792_),
    .X(_0013_));
 sky130_fd_sc_hd__mux2_1 _0934_ (.A0(\rx_fifo.mem[11] [3]),
    .A1(\receiver.rx_data [3]),
    .S(_0792_),
    .X(_0014_));
 sky130_fd_sc_hd__mux2_1 _0935_ (.A0(\rx_fifo.mem[11] [4]),
    .A1(\receiver.rx_data [4]),
    .S(_0792_),
    .X(_0015_));
 sky130_fd_sc_hd__mux2_1 _0936_ (.A0(\rx_fifo.mem[11] [5]),
    .A1(\receiver.rx_data [5]),
    .S(_0792_),
    .X(_0016_));
 sky130_fd_sc_hd__mux2_1 _0937_ (.A0(\rx_fifo.mem[11] [6]),
    .A1(\receiver.rx_data [6]),
    .S(_0792_),
    .X(_0017_));
 sky130_fd_sc_hd__mux2_1 _0938_ (.A0(\rx_fifo.mem[11] [7]),
    .A1(\receiver.rx_data [7]),
    .S(_0792_),
    .X(_0018_));
 sky130_fd_sc_hd__nor4_1 _0939_ (.A(PADDR[3]),
    .B(net11),
    .C(_0717_),
    .D(_0788_),
    .Y(_0793_));
 sky130_fd_sc_hd__and3_1 _0940_ (.A(net9),
    .B(_0731_),
    .C(net12),
    .X(_0794_));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _0941_ (.A(\tx_fifo.wr_ptr [3]),
    .SLEEP(\tx_fifo.wr_ptr [2]),
    .X(_0795_));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _0942_ (.A(\tx_fifo.wr_ptr [1]),
    .SLEEP(\tx_fifo.wr_ptr [0]),
    .X(_0796_));
 sky130_fd_sc_hd__nand3_1 _0943_ (.A(_0794_),
    .B(_0795_),
    .C(_0796_),
    .Y(_0797_));
 sky130_fd_sc_hd__mux2_1 _0944_ (.A0(net17),
    .A1(\tx_fifo.mem[10] [0]),
    .S(_0797_),
    .X(_0019_));
 sky130_fd_sc_hd__mux2_1 _0945_ (.A0(net16),
    .A1(\tx_fifo.mem[10] [1]),
    .S(_0797_),
    .X(_0020_));
 sky130_fd_sc_hd__mux2_1 _0946_ (.A0(net13),
    .A1(\tx_fifo.mem[10] [2]),
    .S(_0797_),
    .X(_0021_));
 sky130_fd_sc_hd__mux2_1 _0947_ (.A0(net5),
    .A1(\tx_fifo.mem[10] [3]),
    .S(_0797_),
    .X(_0022_));
 sky130_fd_sc_hd__mux2_1 _0948_ (.A0(net15),
    .A1(\tx_fifo.mem[10] [4]),
    .S(_0797_),
    .X(_0023_));
 sky130_fd_sc_hd__mux2_1 _0949_ (.A0(net7),
    .A1(\tx_fifo.mem[10] [5]),
    .S(_0797_),
    .X(_0024_));
 sky130_fd_sc_hd__mux2_1 _0950_ (.A0(net18),
    .A1(\tx_fifo.mem[10] [6]),
    .S(_0797_),
    .X(_0025_));
 sky130_fd_sc_hd__mux2_1 _0951_ (.A0(net14),
    .A1(\tx_fifo.mem[10] [7]),
    .S(_0797_),
    .X(_0026_));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _0952_ (.A(\rx_fifo.wr_ptr [0]),
    .SLEEP(\rx_fifo.wr_ptr [1]),
    .X(_0798_));
 sky130_fd_sc_hd__nor2_1 _0953_ (.A(\rx_fifo.wr_ptr [3]),
    .B(\rx_fifo.wr_ptr [2]),
    .Y(_0799_));
 sky130_fd_sc_hd__nand3_1 _0954_ (.A(_0790_),
    .B(_0798_),
    .C(_0799_),
    .Y(_0800_));
 sky130_fd_sc_hd__mux2_1 _0955_ (.A0(\receiver.rx_data [0]),
    .A1(\rx_fifo.mem[1] [0]),
    .S(_0800_),
    .X(_0027_));
 sky130_fd_sc_hd__mux2_1 _0956_ (.A0(\receiver.rx_data [1]),
    .A1(\rx_fifo.mem[1] [1]),
    .S(_0800_),
    .X(_0028_));
 sky130_fd_sc_hd__mux2_1 _0957_ (.A0(\receiver.rx_data [2]),
    .A1(\rx_fifo.mem[1] [2]),
    .S(_0800_),
    .X(_0029_));
 sky130_fd_sc_hd__mux2_1 _0958_ (.A0(\receiver.rx_data [3]),
    .A1(\rx_fifo.mem[1] [3]),
    .S(_0800_),
    .X(_0030_));
 sky130_fd_sc_hd__mux2_1 _0959_ (.A0(\receiver.rx_data [4]),
    .A1(\rx_fifo.mem[1] [4]),
    .S(_0800_),
    .X(_0031_));
 sky130_fd_sc_hd__mux2_1 _0960_ (.A0(\receiver.rx_data [5]),
    .A1(\rx_fifo.mem[1] [5]),
    .S(_0800_),
    .X(_0032_));
 sky130_fd_sc_hd__mux2_1 _0961_ (.A0(\receiver.rx_data [6]),
    .A1(\rx_fifo.mem[1] [6]),
    .S(_0800_),
    .X(_0033_));
 sky130_fd_sc_hd__mux2_1 _0962_ (.A0(\receiver.rx_data [7]),
    .A1(\rx_fifo.mem[1] [7]),
    .S(_0800_),
    .X(_0034_));
 sky130_fd_sc_hd__nand2_1 _0963_ (.A(\rx_fifo.wr_ptr [3]),
    .B(\rx_fifo.wr_ptr [2]),
    .Y(_0801_));
 sky130_fd_sc_hd__nor2_1 _0964_ (.A(\rx_fifo.wr_ptr [1]),
    .B(\rx_fifo.wr_ptr [0]),
    .Y(_0802_));
 sky130_fd_sc_hd__nand4_1 _0965_ (.A(\rx_fifo.wr_ptr [3]),
    .B(\rx_fifo.wr_ptr [2]),
    .C(_0790_),
    .D(_0802_),
    .Y(_0803_));
 sky130_fd_sc_hd__mux2_1 _0966_ (.A0(\receiver.rx_data [0]),
    .A1(\rx_fifo.mem[12] [0]),
    .S(_0803_),
    .X(_0035_));
 sky130_fd_sc_hd__mux2_1 _0967_ (.A0(\receiver.rx_data [1]),
    .A1(\rx_fifo.mem[12] [1]),
    .S(_0803_),
    .X(_0036_));
 sky130_fd_sc_hd__mux2_1 _0968_ (.A0(\receiver.rx_data [2]),
    .A1(\rx_fifo.mem[12] [2]),
    .S(_0803_),
    .X(_0037_));
 sky130_fd_sc_hd__mux2_1 _0969_ (.A0(\receiver.rx_data [3]),
    .A1(\rx_fifo.mem[12] [3]),
    .S(_0803_),
    .X(_0038_));
 sky130_fd_sc_hd__mux2_1 _0970_ (.A0(\receiver.rx_data [4]),
    .A1(\rx_fifo.mem[12] [4]),
    .S(_0803_),
    .X(_0039_));
 sky130_fd_sc_hd__mux2_1 _0971_ (.A0(\receiver.rx_data [5]),
    .A1(\rx_fifo.mem[12] [5]),
    .S(_0803_),
    .X(_0040_));
 sky130_fd_sc_hd__mux2_1 _0972_ (.A0(\receiver.rx_data [6]),
    .A1(\rx_fifo.mem[12] [6]),
    .S(_0803_),
    .X(_0041_));
 sky130_fd_sc_hd__mux2_1 _0973_ (.A0(\receiver.rx_data [7]),
    .A1(\rx_fifo.mem[12] [7]),
    .S(_0803_),
    .X(_0042_));
 sky130_fd_sc_hd__nor2_1 _0974_ (.A(_0791_),
    .B(_0801_),
    .Y(_0804_));
 sky130_fd_sc_hd__mux2_1 _0975_ (.A0(\rx_fifo.mem[15] [0]),
    .A1(\receiver.rx_data [0]),
    .S(_0804_),
    .X(_0044_));
 sky130_fd_sc_hd__mux2_1 _0976_ (.A0(\rx_fifo.mem[15] [1]),
    .A1(\receiver.rx_data [1]),
    .S(_0804_),
    .X(_0045_));
 sky130_fd_sc_hd__mux2_1 _0977_ (.A0(\rx_fifo.mem[15] [2]),
    .A1(\receiver.rx_data [2]),
    .S(_0804_),
    .X(_0046_));
 sky130_fd_sc_hd__mux2_1 _0978_ (.A0(\rx_fifo.mem[15] [3]),
    .A1(\receiver.rx_data [3]),
    .S(_0804_),
    .X(_0047_));
 sky130_fd_sc_hd__mux2_1 _0979_ (.A0(\rx_fifo.mem[15] [4]),
    .A1(\receiver.rx_data [4]),
    .S(_0804_),
    .X(_0048_));
 sky130_fd_sc_hd__mux2_1 _0980_ (.A0(\rx_fifo.mem[15] [5]),
    .A1(\receiver.rx_data [5]),
    .S(_0804_),
    .X(_0049_));
 sky130_fd_sc_hd__mux2_1 _0981_ (.A0(\rx_fifo.mem[15] [6]),
    .A1(\receiver.rx_data [6]),
    .S(_0804_),
    .X(_0050_));
 sky130_fd_sc_hd__mux2_1 _0982_ (.A0(\rx_fifo.mem[15] [7]),
    .A1(\receiver.rx_data [7]),
    .S(_0804_),
    .X(_0051_));
 sky130_fd_sc_hd__nor4b_1 _0983_ (.A(_0707_),
    .B(net21),
    .C(PSLVERR),
    .D_N(_0778_),
    .Y(_0805_));
 sky130_fd_sc_hd__mux2i_1 _0984_ (.A0(\apb_interface.control_reg [0]),
    .A1(net17),
    .S(_0805_),
    .Y(_0806_));
 sky130_fd_sc_hd__nor2_1 _0985_ (.A(_0706_),
    .B(_0806_),
    .Y(_0053_));
 sky130_fd_sc_hd__mux2i_1 _0986_ (.A0(\apb_interface.control_reg [1]),
    .A1(net16),
    .S(_0805_),
    .Y(_0807_));
 sky130_fd_sc_hd__nor2_1 _0987_ (.A(_0706_),
    .B(_0807_),
    .Y(_0054_));
 sky130_fd_sc_hd__nor2_1 _0988_ (.A(\tx_fifo.wr_ptr [3]),
    .B(\tx_fifo.wr_ptr [2]),
    .Y(_0808_));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _0989_ (.A(\tx_fifo.wr_ptr [0]),
    .SLEEP(\tx_fifo.wr_ptr [1]),
    .X(_0809_));
 sky130_fd_sc_hd__nand3_1 _0990_ (.A(_0794_),
    .B(_0808_),
    .C(_0809_),
    .Y(_0810_));
 sky130_fd_sc_hd__mux2_1 _0991_ (.A0(net17),
    .A1(\tx_fifo.mem[1] [0]),
    .S(_0810_),
    .X(_0055_));
 sky130_fd_sc_hd__mux2_1 _0992_ (.A0(net16),
    .A1(\tx_fifo.mem[1] [1]),
    .S(_0810_),
    .X(_0056_));
 sky130_fd_sc_hd__mux2_1 _0993_ (.A0(net13),
    .A1(\tx_fifo.mem[1] [2]),
    .S(_0810_),
    .X(_0057_));
 sky130_fd_sc_hd__mux2_1 _0994_ (.A0(net5),
    .A1(\tx_fifo.mem[1] [3]),
    .S(_0810_),
    .X(_0058_));
 sky130_fd_sc_hd__mux2_1 _0995_ (.A0(net15),
    .A1(\tx_fifo.mem[1] [4]),
    .S(_0810_),
    .X(_0059_));
 sky130_fd_sc_hd__mux2_1 _0996_ (.A0(net7),
    .A1(\tx_fifo.mem[1] [5]),
    .S(_0810_),
    .X(_0060_));
 sky130_fd_sc_hd__mux2_1 _0997_ (.A0(net18),
    .A1(\tx_fifo.mem[1] [6]),
    .S(_0810_),
    .X(_0061_));
 sky130_fd_sc_hd__mux2_1 _0998_ (.A0(net14),
    .A1(\tx_fifo.mem[1] [7]),
    .S(_0810_),
    .X(_0062_));
 sky130_fd_sc_hd__nand3_1 _0999_ (.A(_0794_),
    .B(_0796_),
    .C(_0808_),
    .Y(_0811_));
 sky130_fd_sc_hd__mux2_1 _1000_ (.A0(net17),
    .A1(\tx_fifo.mem[2] [0]),
    .S(_0811_),
    .X(_0063_));
 sky130_fd_sc_hd__mux2_1 _1001_ (.A0(net16),
    .A1(\tx_fifo.mem[2] [1]),
    .S(_0811_),
    .X(_0064_));
 sky130_fd_sc_hd__mux2_1 _1002_ (.A0(net13),
    .A1(\tx_fifo.mem[2] [2]),
    .S(_0811_),
    .X(_0065_));
 sky130_fd_sc_hd__mux2_1 _1003_ (.A0(net5),
    .A1(\tx_fifo.mem[2] [3]),
    .S(_0811_),
    .X(_0066_));
 sky130_fd_sc_hd__mux2_1 _1004_ (.A0(net15),
    .A1(\tx_fifo.mem[2] [4]),
    .S(_0811_),
    .X(_0067_));
 sky130_fd_sc_hd__mux2_1 _1005_ (.A0(net7),
    .A1(\tx_fifo.mem[2] [5]),
    .S(_0811_),
    .X(_0068_));
 sky130_fd_sc_hd__mux2_1 _1006_ (.A0(net18),
    .A1(\tx_fifo.mem[2] [6]),
    .S(_0811_),
    .X(_0069_));
 sky130_fd_sc_hd__mux2_1 _1007_ (.A0(net14),
    .A1(\tx_fifo.mem[2] [7]),
    .S(_0811_),
    .X(_0070_));
 sky130_fd_sc_hd__and3_1 _1008_ (.A(\tx_fifo.wr_ptr [1]),
    .B(\tx_fifo.wr_ptr [0]),
    .C(net10),
    .X(_0812_));
 sky130_fd_sc_hd__nand2_1 _1009_ (.A(_0808_),
    .B(_0812_),
    .Y(_0813_));
 sky130_fd_sc_hd__mux2_1 _1010_ (.A0(net17),
    .A1(\tx_fifo.mem[3] [0]),
    .S(_0813_),
    .X(_0071_));
 sky130_fd_sc_hd__mux2_1 _1011_ (.A0(net16),
    .A1(\tx_fifo.mem[3] [1]),
    .S(_0813_),
    .X(_0072_));
 sky130_fd_sc_hd__mux2_1 _1012_ (.A0(net13),
    .A1(\tx_fifo.mem[3] [2]),
    .S(_0813_),
    .X(_0073_));
 sky130_fd_sc_hd__mux2_1 _1013_ (.A0(net5),
    .A1(\tx_fifo.mem[3] [3]),
    .S(_0813_),
    .X(_0074_));
 sky130_fd_sc_hd__mux2_1 _1014_ (.A0(net15),
    .A1(\tx_fifo.mem[3] [4]),
    .S(_0813_),
    .X(_0075_));
 sky130_fd_sc_hd__mux2_1 _1015_ (.A0(net7),
    .A1(\tx_fifo.mem[3] [5]),
    .S(_0813_),
    .X(_0076_));
 sky130_fd_sc_hd__mux2_1 _1016_ (.A0(net18),
    .A1(\tx_fifo.mem[3] [6]),
    .S(_0813_),
    .X(_0077_));
 sky130_fd_sc_hd__mux2_1 _1017_ (.A0(net14),
    .A1(\tx_fifo.mem[3] [7]),
    .S(_0813_),
    .X(_0078_));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _1018_ (.A(\tx_fifo.wr_ptr [2]),
    .SLEEP(\tx_fifo.wr_ptr [3]),
    .X(_0814_));
 sky130_fd_sc_hd__nor2_1 _1019_ (.A(\tx_fifo.wr_ptr [1]),
    .B(\tx_fifo.wr_ptr [0]),
    .Y(_0815_));
 sky130_fd_sc_hd__nand3_1 _1020_ (.A(_0794_),
    .B(_0814_),
    .C(_0815_),
    .Y(_0816_));
 sky130_fd_sc_hd__mux2_1 _1021_ (.A0(net17),
    .A1(\tx_fifo.mem[4] [0]),
    .S(_0816_),
    .X(_0079_));
 sky130_fd_sc_hd__mux2_1 _1022_ (.A0(net16),
    .A1(\tx_fifo.mem[4] [1]),
    .S(_0816_),
    .X(_0080_));
 sky130_fd_sc_hd__mux2_1 _1023_ (.A0(net13),
    .A1(\tx_fifo.mem[4] [2]),
    .S(_0816_),
    .X(_0081_));
 sky130_fd_sc_hd__mux2_1 _1024_ (.A0(net5),
    .A1(\tx_fifo.mem[4] [3]),
    .S(_0816_),
    .X(_0082_));
 sky130_fd_sc_hd__mux2_1 _1025_ (.A0(net15),
    .A1(\tx_fifo.mem[4] [4]),
    .S(_0816_),
    .X(_0083_));
 sky130_fd_sc_hd__mux2_1 _1026_ (.A0(net7),
    .A1(\tx_fifo.mem[4] [5]),
    .S(_0816_),
    .X(_0084_));
 sky130_fd_sc_hd__mux2_1 _1027_ (.A0(net18),
    .A1(\tx_fifo.mem[4] [6]),
    .S(_0816_),
    .X(_0085_));
 sky130_fd_sc_hd__mux2_1 _1028_ (.A0(net14),
    .A1(\tx_fifo.mem[4] [7]),
    .S(_0816_),
    .X(_0086_));
 sky130_fd_sc_hd__nand3_1 _1029_ (.A(_0794_),
    .B(_0809_),
    .C(_0814_),
    .Y(_0817_));
 sky130_fd_sc_hd__mux2_1 _1030_ (.A0(net17),
    .A1(\tx_fifo.mem[5] [0]),
    .S(_0817_),
    .X(_0087_));
 sky130_fd_sc_hd__mux2_1 _1031_ (.A0(net16),
    .A1(\tx_fifo.mem[5] [1]),
    .S(_0817_),
    .X(_0088_));
 sky130_fd_sc_hd__mux2_1 _1032_ (.A0(net13),
    .A1(\tx_fifo.mem[5] [2]),
    .S(_0817_),
    .X(_0089_));
 sky130_fd_sc_hd__mux2_1 _1033_ (.A0(net5),
    .A1(\tx_fifo.mem[5] [3]),
    .S(_0817_),
    .X(_0090_));
 sky130_fd_sc_hd__mux2_1 _1034_ (.A0(net15),
    .A1(\tx_fifo.mem[5] [4]),
    .S(_0817_),
    .X(_0091_));
 sky130_fd_sc_hd__mux2_1 _1035_ (.A0(net7),
    .A1(\tx_fifo.mem[5] [5]),
    .S(_0817_),
    .X(_0092_));
 sky130_fd_sc_hd__mux2_1 _1036_ (.A0(net18),
    .A1(\tx_fifo.mem[5] [6]),
    .S(_0817_),
    .X(_0093_));
 sky130_fd_sc_hd__mux2_1 _1037_ (.A0(net14),
    .A1(\tx_fifo.mem[5] [7]),
    .S(_0817_),
    .X(_0094_));
 sky130_fd_sc_hd__nand3_1 _1038_ (.A(_0794_),
    .B(_0796_),
    .C(_0814_),
    .Y(_0378_));
 sky130_fd_sc_hd__mux2_1 _1039_ (.A0(net17),
    .A1(\tx_fifo.mem[6] [0]),
    .S(_0378_),
    .X(_0095_));
 sky130_fd_sc_hd__mux2_1 _1040_ (.A0(net16),
    .A1(\tx_fifo.mem[6] [1]),
    .S(_0378_),
    .X(_0096_));
 sky130_fd_sc_hd__mux2_1 _1041_ (.A0(net13),
    .A1(\tx_fifo.mem[6] [2]),
    .S(_0378_),
    .X(_0097_));
 sky130_fd_sc_hd__mux2_1 _1042_ (.A0(net5),
    .A1(\tx_fifo.mem[6] [3]),
    .S(_0378_),
    .X(_0098_));
 sky130_fd_sc_hd__mux2_1 _1043_ (.A0(net15),
    .A1(\tx_fifo.mem[6] [4]),
    .S(_0378_),
    .X(_0099_));
 sky130_fd_sc_hd__mux2_1 _1044_ (.A0(net7),
    .A1(\tx_fifo.mem[6] [5]),
    .S(_0378_),
    .X(_0100_));
 sky130_fd_sc_hd__mux2_1 _1045_ (.A0(net18),
    .A1(\tx_fifo.mem[6] [6]),
    .S(_0378_),
    .X(_0101_));
 sky130_fd_sc_hd__mux2_1 _1046_ (.A0(net14),
    .A1(\tx_fifo.mem[6] [7]),
    .S(_0378_),
    .X(_0102_));
 sky130_fd_sc_hd__nand2_1 _1047_ (.A(\tx_fifo.wr_ptr [2]),
    .B(_0812_),
    .Y(_0379_));
 sky130_fd_sc_hd__lpflow_inputiso1p_1 _1048_ (.A(\tx_fifo.wr_ptr [3]),
    .SLEEP(_0379_),
    .X(_0380_));
 sky130_fd_sc_hd__mux2_1 _1049_ (.A0(net17),
    .A1(\tx_fifo.mem[7] [0]),
    .S(_0380_),
    .X(_0103_));
 sky130_fd_sc_hd__mux2_1 _1050_ (.A0(net16),
    .A1(\tx_fifo.mem[7] [1]),
    .S(_0380_),
    .X(_0104_));
 sky130_fd_sc_hd__mux2_1 _1051_ (.A0(net13),
    .A1(\tx_fifo.mem[7] [2]),
    .S(_0380_),
    .X(_0105_));
 sky130_fd_sc_hd__mux2_1 _1052_ (.A0(net5),
    .A1(\tx_fifo.mem[7] [3]),
    .S(_0380_),
    .X(_0106_));
 sky130_fd_sc_hd__mux2_1 _1053_ (.A0(net15),
    .A1(\tx_fifo.mem[7] [4]),
    .S(_0380_),
    .X(_0107_));
 sky130_fd_sc_hd__mux2_1 _1054_ (.A0(net7),
    .A1(\tx_fifo.mem[7] [5]),
    .S(_0380_),
    .X(_0108_));
 sky130_fd_sc_hd__mux2_1 _1055_ (.A0(net18),
    .A1(\tx_fifo.mem[7] [6]),
    .S(_0380_),
    .X(_0109_));
 sky130_fd_sc_hd__mux2_1 _1056_ (.A0(net14),
    .A1(\tx_fifo.mem[7] [7]),
    .S(_0380_),
    .X(_0110_));
 sky130_fd_sc_hd__nand3_1 _1057_ (.A(_0794_),
    .B(_0795_),
    .C(_0815_),
    .Y(_0381_));
 sky130_fd_sc_hd__mux2_1 _1058_ (.A0(net17),
    .A1(\tx_fifo.mem[8] [0]),
    .S(_0381_),
    .X(_0111_));
 sky130_fd_sc_hd__mux2_1 _1059_ (.A0(net16),
    .A1(\tx_fifo.mem[8] [1]),
    .S(_0381_),
    .X(_0112_));
 sky130_fd_sc_hd__mux2_1 _1060_ (.A0(net13),
    .A1(\tx_fifo.mem[8] [2]),
    .S(_0381_),
    .X(_0113_));
 sky130_fd_sc_hd__mux2_1 _1061_ (.A0(net5),
    .A1(\tx_fifo.mem[8] [3]),
    .S(_0381_),
    .X(_0114_));
 sky130_fd_sc_hd__mux2_1 _1062_ (.A0(net15),
    .A1(\tx_fifo.mem[8] [4]),
    .S(_0381_),
    .X(_0115_));
 sky130_fd_sc_hd__mux2_1 _1063_ (.A0(net7),
    .A1(\tx_fifo.mem[8] [5]),
    .S(_0381_),
    .X(_0116_));
 sky130_fd_sc_hd__mux2_1 _1064_ (.A0(net18),
    .A1(\tx_fifo.mem[8] [6]),
    .S(_0381_),
    .X(_0117_));
 sky130_fd_sc_hd__mux2_1 _1065_ (.A0(net14),
    .A1(\tx_fifo.mem[8] [7]),
    .S(_0381_),
    .X(_0118_));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _1066_ (.A(\rx_fifo.wr_ptr [1]),
    .SLEEP(\rx_fifo.wr_ptr [0]),
    .X(_0382_));
 sky130_fd_sc_hd__nand3_1 _1067_ (.A(_0786_),
    .B(_0790_),
    .C(_0382_),
    .Y(_0383_));
 sky130_fd_sc_hd__mux2_1 _1068_ (.A0(\receiver.rx_data [0]),
    .A1(\rx_fifo.mem[10] [0]),
    .S(_0383_),
    .X(_0119_));
 sky130_fd_sc_hd__mux2_1 _1069_ (.A0(\receiver.rx_data [1]),
    .A1(\rx_fifo.mem[10] [1]),
    .S(_0383_),
    .X(_0120_));
 sky130_fd_sc_hd__mux2_1 _1070_ (.A0(\receiver.rx_data [2]),
    .A1(\rx_fifo.mem[10] [2]),
    .S(_0383_),
    .X(_0121_));
 sky130_fd_sc_hd__mux2_1 _1071_ (.A0(\receiver.rx_data [3]),
    .A1(\rx_fifo.mem[10] [3]),
    .S(_0383_),
    .X(_0122_));
 sky130_fd_sc_hd__mux2_1 _1072_ (.A0(\receiver.rx_data [4]),
    .A1(\rx_fifo.mem[10] [4]),
    .S(_0383_),
    .X(_0123_));
 sky130_fd_sc_hd__mux2_1 _1073_ (.A0(\receiver.rx_data [5]),
    .A1(\rx_fifo.mem[10] [5]),
    .S(_0383_),
    .X(_0124_));
 sky130_fd_sc_hd__mux2_1 _1074_ (.A0(\receiver.rx_data [6]),
    .A1(\rx_fifo.mem[10] [6]),
    .S(_0383_),
    .X(_0125_));
 sky130_fd_sc_hd__mux2_1 _1075_ (.A0(\receiver.rx_data [7]),
    .A1(\rx_fifo.mem[10] [7]),
    .S(_0383_),
    .X(_0126_));
 sky130_fd_sc_hd__o21ai_0 _1076_ (.A1(\tx_fifo.rd_ptr [0]),
    .A2(_0000_),
    .B1(net4),
    .Y(_0384_));
 sky130_fd_sc_hd__a21oi_1 _1077_ (.A1(\tx_fifo.rd_ptr [0]),
    .A2(_0000_),
    .B1(_0384_),
    .Y(_0127_));
 sky130_fd_sc_hd__and3_1 _1078_ (.A(\tx_fifo.rd_ptr [1]),
    .B(\tx_fifo.rd_ptr [0]),
    .C(_0000_),
    .X(_0385_));
 sky130_fd_sc_hd__a21oi_1 _1079_ (.A1(\tx_fifo.rd_ptr [0]),
    .A2(_0000_),
    .B1(\tx_fifo.rd_ptr [1]),
    .Y(_0386_));
 sky130_fd_sc_hd__nor3_1 _1080_ (.A(_0706_),
    .B(_0385_),
    .C(_0386_),
    .Y(_0128_));
 sky130_fd_sc_hd__nand2_1 _1081_ (.A(\tx_fifo.rd_ptr [2]),
    .B(_0385_),
    .Y(_0387_));
 sky130_fd_sc_hd__o21ai_0 _1082_ (.A1(\tx_fifo.rd_ptr [2]),
    .A2(_0385_),
    .B1(net4),
    .Y(_0388_));
 sky130_fd_sc_hd__a21oi_1 _1083_ (.A1(\tx_fifo.rd_ptr [2]),
    .A2(_0385_),
    .B1(_0388_),
    .Y(_0129_));
 sky130_fd_sc_hd__xor2_1 _1084_ (.A(\tx_fifo.rd_ptr [3]),
    .B(_0387_),
    .X(_0389_));
 sky130_fd_sc_hd__nor2_1 _1085_ (.A(_0706_),
    .B(_0389_),
    .Y(_0130_));
 sky130_fd_sc_hd__xnor2_1 _1086_ (.A(\tx_fifo.wr_ptr [0]),
    .B(net10),
    .Y(_0390_));
 sky130_fd_sc_hd__nor2_1 _1087_ (.A(_0706_),
    .B(_0390_),
    .Y(_0131_));
 sky130_fd_sc_hd__nand2b_1 _1088_ (.A_N(net10),
    .B(\tx_fifo.wr_ptr [1]),
    .Y(_0391_));
 sky130_fd_sc_hd__o21ai_0 _1089_ (.A1(_0796_),
    .A2(_0809_),
    .B1(net10),
    .Y(_0392_));
 sky130_fd_sc_hd__a21oi_1 _1090_ (.A1(_0391_),
    .A2(_0392_),
    .B1(_0706_),
    .Y(_0132_));
 sky130_fd_sc_hd__nor2_1 _1091_ (.A(\tx_fifo.wr_ptr [2]),
    .B(_0812_),
    .Y(_0393_));
 sky130_fd_sc_hd__nand2_1 _1092_ (.A(net4),
    .B(_0379_),
    .Y(_0394_));
 sky130_fd_sc_hd__nor2_1 _1093_ (.A(_0393_),
    .B(_0394_),
    .Y(_0133_));
 sky130_fd_sc_hd__nand2_1 _1094_ (.A(\tx_fifo.wr_ptr [3]),
    .B(_0379_),
    .Y(_0395_));
 sky130_fd_sc_hd__a21oi_1 _1095_ (.A1(_0380_),
    .A2(_0395_),
    .B1(_0706_),
    .Y(_0134_));
 sky130_fd_sc_hd__a31oi_1 _1096_ (.A1(net9),
    .A2(net22),
    .A3(net12),
    .B1(_0771_),
    .Y(_0396_));
 sky130_fd_sc_hd__xnor2_1 _1097_ (.A(_0771_),
    .B(net10),
    .Y(_0397_));
 sky130_fd_sc_hd__xnor2_1 _1098_ (.A(\tx_fifo.count [0]),
    .B(_0397_),
    .Y(_0398_));
 sky130_fd_sc_hd__nor2_1 _1099_ (.A(_0706_),
    .B(_0398_),
    .Y(_0135_));
 sky130_fd_sc_hd__xor2_1 _1100_ (.A(\tx_fifo.count [1]),
    .B(_0396_),
    .X(_0399_));
 sky130_fd_sc_hd__xnor2_1 _1101_ (.A(\tx_fifo.count [0]),
    .B(_0399_),
    .Y(_0400_));
 sky130_fd_sc_hd__o21ai_0 _1102_ (.A1(\tx_fifo.count [1]),
    .A2(_0397_),
    .B1(net4),
    .Y(_0401_));
 sky130_fd_sc_hd__a21oi_1 _1103_ (.A1(_0397_),
    .A2(_0400_),
    .B1(_0401_),
    .Y(_0136_));
 sky130_fd_sc_hd__maj3_1 _1104_ (.A(\tx_fifo.count [1]),
    .B(\tx_fifo.count [0]),
    .C(_0396_),
    .X(_0402_));
 sky130_fd_sc_hd__xor2_1 _1105_ (.A(\tx_fifo.count [2]),
    .B(_0396_),
    .X(_0403_));
 sky130_fd_sc_hd__xnor2_1 _1106_ (.A(_0402_),
    .B(_0403_),
    .Y(_0404_));
 sky130_fd_sc_hd__o21ai_0 _1107_ (.A1(\tx_fifo.count [2]),
    .A2(_0397_),
    .B1(net4),
    .Y(_0405_));
 sky130_fd_sc_hd__a21oi_1 _1108_ (.A1(_0397_),
    .A2(_0404_),
    .B1(_0405_),
    .Y(_0137_));
 sky130_fd_sc_hd__and4_1 _1109_ (.A(\tx_fifo.count [2]),
    .B(_0771_),
    .C(net10),
    .D(_0402_),
    .X(_0406_));
 sky130_fd_sc_hd__nor4b_1 _1110_ (.A(\tx_fifo.count [2]),
    .B(\tx_fifo.count [1]),
    .C(\tx_fifo.count [0]),
    .D_N(_0396_),
    .Y(_0407_));
 sky130_fd_sc_hd__o21a_1 _1111_ (.A1(_0406_),
    .A2(_0407_),
    .B1(\tx_fifo.count [3]),
    .X(_0408_));
 sky130_fd_sc_hd__nor3_1 _1112_ (.A(\tx_fifo.count [3]),
    .B(_0406_),
    .C(_0407_),
    .Y(_0409_));
 sky130_fd_sc_hd__nor3_1 _1113_ (.A(_0706_),
    .B(_0408_),
    .C(_0409_),
    .Y(_0138_));
 sky130_fd_sc_hd__a41oi_1 _1114_ (.A1(\tx_fifo.count [2]),
    .A2(_0771_),
    .A3(net10),
    .A4(_0402_),
    .B1(_0705_),
    .Y(_0410_));
 sky130_fd_sc_hd__nor2_1 _1115_ (.A(\tx_fifo.count [3]),
    .B(_0407_),
    .Y(_0411_));
 sky130_fd_sc_hd__o21ba_1 _1116_ (.A1(_0410_),
    .A2(_0411_),
    .B1_N(\tx_fifo.count [4]),
    .X(_0412_));
 sky130_fd_sc_hd__nor3b_1 _1117_ (.A(_0410_),
    .B(_0411_),
    .C_N(\tx_fifo.count [4]),
    .Y(_0413_));
 sky130_fd_sc_hd__nor3_1 _1118_ (.A(_0706_),
    .B(_0412_),
    .C(_0413_),
    .Y(_0139_));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _1119_ (.A(\rx_fifo.wr_ptr [2]),
    .SLEEP(\rx_fifo.wr_ptr [3]),
    .X(_0414_));
 sky130_fd_sc_hd__nand3_1 _1120_ (.A(_0790_),
    .B(_0798_),
    .C(_0414_),
    .Y(_0415_));
 sky130_fd_sc_hd__mux2_1 _1121_ (.A0(\receiver.rx_data [0]),
    .A1(\rx_fifo.mem[5] [0]),
    .S(_0415_),
    .X(_0140_));
 sky130_fd_sc_hd__mux2_1 _1122_ (.A0(\receiver.rx_data [1]),
    .A1(\rx_fifo.mem[5] [1]),
    .S(_0415_),
    .X(_0141_));
 sky130_fd_sc_hd__mux2_1 _1123_ (.A0(\receiver.rx_data [2]),
    .A1(\rx_fifo.mem[5] [2]),
    .S(_0415_),
    .X(_0142_));
 sky130_fd_sc_hd__mux2_1 _1124_ (.A0(\receiver.rx_data [3]),
    .A1(\rx_fifo.mem[5] [3]),
    .S(_0415_),
    .X(_0143_));
 sky130_fd_sc_hd__mux2_1 _1125_ (.A0(\receiver.rx_data [4]),
    .A1(\rx_fifo.mem[5] [4]),
    .S(_0415_),
    .X(_0144_));
 sky130_fd_sc_hd__mux2_1 _1126_ (.A0(\receiver.rx_data [5]),
    .A1(\rx_fifo.mem[5] [5]),
    .S(_0415_),
    .X(_0145_));
 sky130_fd_sc_hd__mux2_1 _1127_ (.A0(\receiver.rx_data [6]),
    .A1(\rx_fifo.mem[5] [6]),
    .S(_0415_),
    .X(_0146_));
 sky130_fd_sc_hd__mux2_1 _1128_ (.A0(\receiver.rx_data [7]),
    .A1(\rx_fifo.mem[5] [7]),
    .S(_0415_),
    .X(_0147_));
 sky130_fd_sc_hd__nand3_1 _1129_ (.A(_0790_),
    .B(_0802_),
    .C(_0414_),
    .Y(_0416_));
 sky130_fd_sc_hd__mux2_1 _1130_ (.A0(\receiver.rx_data [0]),
    .A1(\rx_fifo.mem[4] [0]),
    .S(_0416_),
    .X(_0148_));
 sky130_fd_sc_hd__mux2_1 _1131_ (.A0(\receiver.rx_data [1]),
    .A1(\rx_fifo.mem[4] [1]),
    .S(_0416_),
    .X(_0149_));
 sky130_fd_sc_hd__mux2_1 _1132_ (.A0(\receiver.rx_data [2]),
    .A1(\rx_fifo.mem[4] [2]),
    .S(_0416_),
    .X(_0150_));
 sky130_fd_sc_hd__mux2_1 _1133_ (.A0(\receiver.rx_data [3]),
    .A1(\rx_fifo.mem[4] [3]),
    .S(_0416_),
    .X(_0151_));
 sky130_fd_sc_hd__mux2_1 _1134_ (.A0(\receiver.rx_data [4]),
    .A1(\rx_fifo.mem[4] [4]),
    .S(_0416_),
    .X(_0152_));
 sky130_fd_sc_hd__mux2_1 _1135_ (.A0(\receiver.rx_data [5]),
    .A1(\rx_fifo.mem[4] [5]),
    .S(_0416_),
    .X(_0153_));
 sky130_fd_sc_hd__mux2_1 _1136_ (.A0(\receiver.rx_data [6]),
    .A1(\rx_fifo.mem[4] [6]),
    .S(_0416_),
    .X(_0154_));
 sky130_fd_sc_hd__mux2_1 _1137_ (.A0(\receiver.rx_data [7]),
    .A1(\rx_fifo.mem[4] [7]),
    .S(_0416_),
    .X(_0155_));
 sky130_fd_sc_hd__nand3_1 _1138_ (.A(_0790_),
    .B(_0799_),
    .C(_0802_),
    .Y(_0417_));
 sky130_fd_sc_hd__mux2_1 _1139_ (.A0(\receiver.rx_data [0]),
    .A1(\rx_fifo.mem[0] [0]),
    .S(_0417_),
    .X(_0156_));
 sky130_fd_sc_hd__mux2_1 _1140_ (.A0(\receiver.rx_data [1]),
    .A1(\rx_fifo.mem[0] [1]),
    .S(_0417_),
    .X(_0157_));
 sky130_fd_sc_hd__mux2_1 _1141_ (.A0(\receiver.rx_data [2]),
    .A1(\rx_fifo.mem[0] [2]),
    .S(_0417_),
    .X(_0158_));
 sky130_fd_sc_hd__mux2_1 _1142_ (.A0(\receiver.rx_data [3]),
    .A1(\rx_fifo.mem[0] [3]),
    .S(_0417_),
    .X(_0159_));
 sky130_fd_sc_hd__mux2_1 _1143_ (.A0(\receiver.rx_data [4]),
    .A1(\rx_fifo.mem[0] [4]),
    .S(_0417_),
    .X(_0160_));
 sky130_fd_sc_hd__mux2_1 _1144_ (.A0(\receiver.rx_data [5]),
    .A1(\rx_fifo.mem[0] [5]),
    .S(_0417_),
    .X(_0161_));
 sky130_fd_sc_hd__mux2_1 _1145_ (.A0(\receiver.rx_data [6]),
    .A1(\rx_fifo.mem[0] [6]),
    .S(_0417_),
    .X(_0162_));
 sky130_fd_sc_hd__mux2_1 _1146_ (.A0(\receiver.rx_data [7]),
    .A1(\rx_fifo.mem[0] [7]),
    .S(_0417_),
    .X(_0163_));
 sky130_fd_sc_hd__nand3_1 _1147_ (.A(_0794_),
    .B(_0808_),
    .C(_0815_),
    .Y(_0418_));
 sky130_fd_sc_hd__mux2_1 _1148_ (.A0(net17),
    .A1(\tx_fifo.mem[0] [0]),
    .S(_0418_),
    .X(_0164_));
 sky130_fd_sc_hd__mux2_1 _1149_ (.A0(net16),
    .A1(\tx_fifo.mem[0] [1]),
    .S(_0418_),
    .X(_0165_));
 sky130_fd_sc_hd__mux2_1 _1150_ (.A0(net13),
    .A1(\tx_fifo.mem[0] [2]),
    .S(_0418_),
    .X(_0166_));
 sky130_fd_sc_hd__mux2_1 _1151_ (.A0(net5),
    .A1(\tx_fifo.mem[0] [3]),
    .S(_0418_),
    .X(_0167_));
 sky130_fd_sc_hd__mux2_1 _1152_ (.A0(net15),
    .A1(\tx_fifo.mem[0] [4]),
    .S(_0418_),
    .X(_0168_));
 sky130_fd_sc_hd__mux2_1 _1153_ (.A0(net7),
    .A1(\tx_fifo.mem[0] [5]),
    .S(_0418_),
    .X(_0169_));
 sky130_fd_sc_hd__mux2_1 _1154_ (.A0(net18),
    .A1(\tx_fifo.mem[0] [6]),
    .S(_0418_),
    .X(_0170_));
 sky130_fd_sc_hd__mux2_1 _1155_ (.A0(net14),
    .A1(\tx_fifo.mem[0] [7]),
    .S(_0418_),
    .X(_0171_));
 sky130_fd_sc_hd__o21ai_0 _1156_ (.A1(\rx_fifo.rd_ptr [0]),
    .A2(_0052_),
    .B1(net4),
    .Y(_0419_));
 sky130_fd_sc_hd__a21oi_1 _1157_ (.A1(\rx_fifo.rd_ptr [0]),
    .A2(_0052_),
    .B1(_0419_),
    .Y(_0172_));
 sky130_fd_sc_hd__and3_1 _1158_ (.A(\rx_fifo.rd_ptr [1]),
    .B(\rx_fifo.rd_ptr [0]),
    .C(_0052_),
    .X(_0420_));
 sky130_fd_sc_hd__a21oi_1 _1159_ (.A1(\rx_fifo.rd_ptr [0]),
    .A2(_0052_),
    .B1(\rx_fifo.rd_ptr [1]),
    .Y(_0421_));
 sky130_fd_sc_hd__nor3_1 _1160_ (.A(_0706_),
    .B(_0420_),
    .C(_0421_),
    .Y(_0173_));
 sky130_fd_sc_hd__nand2_1 _1161_ (.A(\rx_fifo.rd_ptr [2]),
    .B(_0420_),
    .Y(_0422_));
 sky130_fd_sc_hd__o21ai_0 _1162_ (.A1(\rx_fifo.rd_ptr [2]),
    .A2(_0420_),
    .B1(net4),
    .Y(_0423_));
 sky130_fd_sc_hd__a21oi_1 _1163_ (.A1(\rx_fifo.rd_ptr [2]),
    .A2(_0420_),
    .B1(_0423_),
    .Y(_0174_));
 sky130_fd_sc_hd__xor2_1 _1164_ (.A(\rx_fifo.rd_ptr [3]),
    .B(_0422_),
    .X(_0424_));
 sky130_fd_sc_hd__nor2_1 _1165_ (.A(_0706_),
    .B(_0424_),
    .Y(_0175_));
 sky130_fd_sc_hd__xnor2_1 _1166_ (.A(\rx_fifo.wr_ptr [0]),
    .B(_0790_),
    .Y(_0425_));
 sky130_fd_sc_hd__nor2_1 _1167_ (.A(_0706_),
    .B(_0425_),
    .Y(_0176_));
 sky130_fd_sc_hd__nand2b_1 _1168_ (.A_N(_0790_),
    .B(\rx_fifo.wr_ptr [1]),
    .Y(_0426_));
 sky130_fd_sc_hd__o21ai_0 _1169_ (.A1(_0798_),
    .A2(_0382_),
    .B1(_0790_),
    .Y(_0427_));
 sky130_fd_sc_hd__a21oi_1 _1170_ (.A1(_0426_),
    .A2(_0427_),
    .B1(_0706_),
    .Y(_0177_));
 sky130_fd_sc_hd__nand4_1 _1171_ (.A(\rx_fifo.wr_ptr [2]),
    .B(\rx_fifo.wr_ptr [1]),
    .C(\rx_fifo.wr_ptr [0]),
    .D(_0790_),
    .Y(_0428_));
 sky130_fd_sc_hd__xor2_1 _1172_ (.A(\rx_fifo.wr_ptr [2]),
    .B(_0791_),
    .X(_0429_));
 sky130_fd_sc_hd__nor2_1 _1173_ (.A(_0706_),
    .B(_0429_),
    .Y(_0178_));
 sky130_fd_sc_hd__nor2_1 _1174_ (.A(\rx_fifo.wr_ptr [3]),
    .B(_0428_),
    .Y(_0430_));
 sky130_fd_sc_hd__xor2_1 _1175_ (.A(\rx_fifo.wr_ptr [3]),
    .B(_0428_),
    .X(_0431_));
 sky130_fd_sc_hd__nor2_1 _1176_ (.A(_0706_),
    .B(_0431_),
    .Y(_0179_));
 sky130_fd_sc_hd__nand2_1 _1177_ (.A(net24),
    .B(_0790_),
    .Y(_0432_));
 sky130_fd_sc_hd__and2_0 _1178_ (.A(_0787_),
    .B(_0052_),
    .X(_0433_));
 sky130_fd_sc_hd__nand2_1 _1179_ (.A(_0787_),
    .B(_0052_),
    .Y(_0434_));
 sky130_fd_sc_hd__nand2_1 _1180_ (.A(_0432_),
    .B(_0434_),
    .Y(_0435_));
 sky130_fd_sc_hd__xnor2_1 _1181_ (.A(\rx_fifo.count [0]),
    .B(_0435_),
    .Y(_0436_));
 sky130_fd_sc_hd__nor2_1 _1182_ (.A(_0706_),
    .B(_0436_),
    .Y(_0180_));
 sky130_fd_sc_hd__xnor2_1 _1183_ (.A(\rx_fifo.count [1]),
    .B(_0434_),
    .Y(_0437_));
 sky130_fd_sc_hd__xnor2_1 _1184_ (.A(\rx_fifo.count [0]),
    .B(_0437_),
    .Y(_0438_));
 sky130_fd_sc_hd__o21ai_0 _1185_ (.A1(\rx_fifo.count [1]),
    .A2(_0435_),
    .B1(net4),
    .Y(_0439_));
 sky130_fd_sc_hd__a21oi_1 _1186_ (.A1(_0435_),
    .A2(_0438_),
    .B1(_0439_),
    .Y(_0181_));
 sky130_fd_sc_hd__maj3_1 _1187_ (.A(\rx_fifo.count [1]),
    .B(\rx_fifo.count [0]),
    .C(_0433_),
    .X(_0440_));
 sky130_fd_sc_hd__xnor2_1 _1188_ (.A(\rx_fifo.count [2]),
    .B(_0433_),
    .Y(_0441_));
 sky130_fd_sc_hd__xor2_1 _1189_ (.A(_0440_),
    .B(_0441_),
    .X(_0442_));
 sky130_fd_sc_hd__o21ai_0 _1190_ (.A1(\rx_fifo.count [2]),
    .A2(_0435_),
    .B1(net4),
    .Y(_0443_));
 sky130_fd_sc_hd__a21oi_1 _1191_ (.A1(_0435_),
    .A2(_0442_),
    .B1(_0443_),
    .Y(_0182_));
 sky130_fd_sc_hd__nand3_1 _1192_ (.A(\rx_fifo.count [3]),
    .B(_0432_),
    .C(_0434_),
    .Y(_0444_));
 sky130_fd_sc_hd__maj3_1 _1193_ (.A(\rx_fifo.count [2]),
    .B(_0433_),
    .C(_0440_),
    .X(_0445_));
 sky130_fd_sc_hd__xnor2_1 _1194_ (.A(\rx_fifo.count [3]),
    .B(_0433_),
    .Y(_0446_));
 sky130_fd_sc_hd__xnor2_1 _1195_ (.A(_0445_),
    .B(_0446_),
    .Y(_0447_));
 sky130_fd_sc_hd__nand2_1 _1196_ (.A(_0435_),
    .B(_0447_),
    .Y(_0448_));
 sky130_fd_sc_hd__a21oi_1 _1197_ (.A1(_0444_),
    .A2(_0448_),
    .B1(_0706_),
    .Y(_0183_));
 sky130_fd_sc_hd__nor3b_1 _1198_ (.A(_0441_),
    .B(_0446_),
    .C_N(_0440_),
    .Y(_0449_));
 sky130_fd_sc_hd__or3_1 _1199_ (.A(\rx_fifo.count [3]),
    .B(\rx_fifo.count [2]),
    .C(_0434_),
    .X(_0450_));
 sky130_fd_sc_hd__mux2i_1 _1200_ (.A0(_0450_),
    .A1(_0432_),
    .S(_0449_),
    .Y(_0451_));
 sky130_fd_sc_hd__o21ai_0 _1201_ (.A1(\rx_fifo.count [4]),
    .A2(_0451_),
    .B1(net4),
    .Y(_0452_));
 sky130_fd_sc_hd__a21oi_1 _1202_ (.A1(\rx_fifo.count [4]),
    .A2(_0451_),
    .B1(_0452_),
    .Y(_0184_));
 sky130_fd_sc_hd__nand2b_1 _1203_ (.A_N(\receiver.rx_sync1 ),
    .B(net4),
    .Y(_0185_));
 sky130_fd_sc_hd__nand3_1 _1204_ (.A(_0794_),
    .B(_0795_),
    .C(_0809_),
    .Y(_0453_));
 sky130_fd_sc_hd__mux2_1 _1205_ (.A0(net17),
    .A1(\tx_fifo.mem[9] [0]),
    .S(_0453_),
    .X(_0186_));
 sky130_fd_sc_hd__mux2_1 _1206_ (.A0(net16),
    .A1(\tx_fifo.mem[9] [1]),
    .S(_0453_),
    .X(_0187_));
 sky130_fd_sc_hd__mux2_1 _1207_ (.A0(net13),
    .A1(\tx_fifo.mem[9] [2]),
    .S(_0453_),
    .X(_0188_));
 sky130_fd_sc_hd__mux2_1 _1208_ (.A0(net5),
    .A1(\tx_fifo.mem[9] [3]),
    .S(_0453_),
    .X(_0189_));
 sky130_fd_sc_hd__mux2_1 _1209_ (.A0(net15),
    .A1(\tx_fifo.mem[9] [4]),
    .S(_0453_),
    .X(_0190_));
 sky130_fd_sc_hd__mux2_1 _1210_ (.A0(net7),
    .A1(\tx_fifo.mem[9] [5]),
    .S(_0453_),
    .X(_0191_));
 sky130_fd_sc_hd__mux2_1 _1211_ (.A0(net18),
    .A1(\tx_fifo.mem[9] [6]),
    .S(_0453_),
    .X(_0192_));
 sky130_fd_sc_hd__mux2_1 _1212_ (.A0(net14),
    .A1(\tx_fifo.mem[9] [7]),
    .S(_0453_),
    .X(_0193_));
 sky130_fd_sc_hd__nand3_1 _1213_ (.A(_0786_),
    .B(_0790_),
    .C(_0802_),
    .Y(_0454_));
 sky130_fd_sc_hd__mux2_1 _1214_ (.A0(\receiver.rx_data [0]),
    .A1(\rx_fifo.mem[8] [0]),
    .S(_0454_),
    .X(_0194_));
 sky130_fd_sc_hd__mux2_1 _1215_ (.A0(\receiver.rx_data [1]),
    .A1(\rx_fifo.mem[8] [1]),
    .S(_0454_),
    .X(_0195_));
 sky130_fd_sc_hd__mux2_1 _1216_ (.A0(\receiver.rx_data [2]),
    .A1(\rx_fifo.mem[8] [2]),
    .S(_0454_),
    .X(_0196_));
 sky130_fd_sc_hd__mux2_1 _1217_ (.A0(\receiver.rx_data [3]),
    .A1(\rx_fifo.mem[8] [3]),
    .S(_0454_),
    .X(_0197_));
 sky130_fd_sc_hd__mux2_1 _1218_ (.A0(\receiver.rx_data [4]),
    .A1(\rx_fifo.mem[8] [4]),
    .S(_0454_),
    .X(_0198_));
 sky130_fd_sc_hd__mux2_1 _1219_ (.A0(\receiver.rx_data [5]),
    .A1(\rx_fifo.mem[8] [5]),
    .S(_0454_),
    .X(_0199_));
 sky130_fd_sc_hd__mux2_1 _1220_ (.A0(\receiver.rx_data [6]),
    .A1(\rx_fifo.mem[8] [6]),
    .S(_0454_),
    .X(_0200_));
 sky130_fd_sc_hd__mux2_1 _1221_ (.A0(\receiver.rx_data [7]),
    .A1(\rx_fifo.mem[8] [7]),
    .S(_0454_),
    .X(_0201_));
 sky130_fd_sc_hd__mux2_1 _1222_ (.A0(\rx_fifo.mem[7] [0]),
    .A1(\receiver.rx_data [0]),
    .S(_0430_),
    .X(_0202_));
 sky130_fd_sc_hd__mux2_1 _1223_ (.A0(\rx_fifo.mem[7] [1]),
    .A1(\receiver.rx_data [1]),
    .S(_0430_),
    .X(_0203_));
 sky130_fd_sc_hd__mux2_1 _1224_ (.A0(\rx_fifo.mem[7] [2]),
    .A1(\receiver.rx_data [2]),
    .S(_0430_),
    .X(_0204_));
 sky130_fd_sc_hd__mux2_1 _1225_ (.A0(\rx_fifo.mem[7] [3]),
    .A1(\receiver.rx_data [3]),
    .S(_0430_),
    .X(_0205_));
 sky130_fd_sc_hd__mux2_1 _1226_ (.A0(\rx_fifo.mem[7] [4]),
    .A1(\receiver.rx_data [4]),
    .S(_0430_),
    .X(_0206_));
 sky130_fd_sc_hd__mux2_1 _1227_ (.A0(\rx_fifo.mem[7] [5]),
    .A1(\receiver.rx_data [5]),
    .S(_0430_),
    .X(_0207_));
 sky130_fd_sc_hd__mux2_1 _1228_ (.A0(\rx_fifo.mem[7] [6]),
    .A1(\receiver.rx_data [6]),
    .S(_0430_),
    .X(_0208_));
 sky130_fd_sc_hd__mux2_1 _1229_ (.A0(\rx_fifo.mem[7] [7]),
    .A1(\receiver.rx_data [7]),
    .S(_0430_),
    .X(_0209_));
 sky130_fd_sc_hd__nand3_1 _1230_ (.A(_0790_),
    .B(_0382_),
    .C(_0414_),
    .Y(_0455_));
 sky130_fd_sc_hd__mux2_1 _1231_ (.A0(\receiver.rx_data [0]),
    .A1(\rx_fifo.mem[6] [0]),
    .S(_0455_),
    .X(_0210_));
 sky130_fd_sc_hd__mux2_1 _1232_ (.A0(\receiver.rx_data [1]),
    .A1(\rx_fifo.mem[6] [1]),
    .S(_0455_),
    .X(_0211_));
 sky130_fd_sc_hd__mux2_1 _1233_ (.A0(\receiver.rx_data [2]),
    .A1(\rx_fifo.mem[6] [2]),
    .S(_0455_),
    .X(_0212_));
 sky130_fd_sc_hd__mux2_1 _1234_ (.A0(\receiver.rx_data [3]),
    .A1(\rx_fifo.mem[6] [3]),
    .S(_0455_),
    .X(_0213_));
 sky130_fd_sc_hd__mux2_1 _1235_ (.A0(\receiver.rx_data [4]),
    .A1(\rx_fifo.mem[6] [4]),
    .S(_0455_),
    .X(_0214_));
 sky130_fd_sc_hd__mux2_1 _1236_ (.A0(\receiver.rx_data [5]),
    .A1(\rx_fifo.mem[6] [5]),
    .S(_0455_),
    .X(_0215_));
 sky130_fd_sc_hd__mux2_1 _1237_ (.A0(\receiver.rx_data [6]),
    .A1(\rx_fifo.mem[6] [6]),
    .S(_0455_),
    .X(_0216_));
 sky130_fd_sc_hd__mux2_1 _1238_ (.A0(\receiver.rx_data [7]),
    .A1(\rx_fifo.mem[6] [7]),
    .S(_0455_),
    .X(_0217_));
 sky130_fd_sc_hd__nand2_1 _1239_ (.A(\transmitter.state [1]),
    .B(_0738_),
    .Y(_0456_));
 sky130_fd_sc_hd__o21a_1 _1240_ (.A1(\transmitter.state [0]),
    .A2(\transmitter.state [1]),
    .B1(_0456_),
    .X(_0457_));
 sky130_fd_sc_hd__o21ai_0 _1241_ (.A1(\transmitter.state [0]),
    .A2(\transmitter.state [1]),
    .B1(_0456_),
    .Y(_0458_));
 sky130_fd_sc_hd__o21ai_0 _1242_ (.A1(\transmitter.bit_index [0]),
    .A2(_0743_),
    .B1(net4),
    .Y(_0459_));
 sky130_fd_sc_hd__a21oi_1 _1243_ (.A1(\transmitter.bit_index [0]),
    .A2(_0457_),
    .B1(_0459_),
    .Y(_0218_));
 sky130_fd_sc_hd__a22oi_1 _1244_ (.A1(_0741_),
    .A2(_0743_),
    .B1(_0458_),
    .B2(\transmitter.bit_index [1]),
    .Y(_0460_));
 sky130_fd_sc_hd__o21ai_0 _1245_ (.A1(\transmitter.bit_index [1]),
    .A2(\transmitter.bit_index [0]),
    .B1(net4),
    .Y(_0461_));
 sky130_fd_sc_hd__nor2_1 _1246_ (.A(_0460_),
    .B(_0461_),
    .Y(_0219_));
 sky130_fd_sc_hd__a31oi_1 _1247_ (.A1(\transmitter.bit_index [1]),
    .A2(\transmitter.bit_index [0]),
    .A3(_0457_),
    .B1(\transmitter.bit_index [2]),
    .Y(_0462_));
 sky130_fd_sc_hd__a21oi_1 _1248_ (.A1(\transmitter.state [1]),
    .A2(_0742_),
    .B1(_0458_),
    .Y(_0463_));
 sky130_fd_sc_hd__nor3_1 _1249_ (.A(_0706_),
    .B(_0462_),
    .C(_0463_),
    .Y(_0220_));
 sky130_fd_sc_hd__nor3_1 _1250_ (.A(_0781_),
    .B(_0787_),
    .C(_0052_),
    .Y(_0222_));
 sky130_fd_sc_hd__o21ai_0 _1251_ (.A1(\transmitter.state [3]),
    .A2(\transmitter.state [0]),
    .B1(_0740_),
    .Y(_0464_));
 sky130_fd_sc_hd__nor2_1 _1252_ (.A(\transmitter.state [3]),
    .B(_0746_),
    .Y(_0465_));
 sky130_fd_sc_hd__a21oi_1 _1253_ (.A1(\transmitter.tx_busy ),
    .A2(_0464_),
    .B1(_0465_),
    .Y(_0466_));
 sky130_fd_sc_hd__nor2_1 _1254_ (.A(_0706_),
    .B(_0466_),
    .Y(_0223_));
 sky130_fd_sc_hd__o311ai_0 _1255_ (.A1(\transmitter.state [0]),
    .A2(\transmitter.state [1]),
    .A3(\transmitter.state [2]),
    .B1(_0745_),
    .C1(_0456_),
    .Y(_0467_));
 sky130_fd_sc_hd__nand2_1 _1256_ (.A(\transmitter.tx ),
    .B(_0467_),
    .Y(_0468_));
 sky130_fd_sc_hd__nand2b_1 _1257_ (.A_N(\transmitter.shift_reg [1]),
    .B(_0742_),
    .Y(_0469_));
 sky130_fd_sc_hd__nor3_1 _1258_ (.A(tx_start),
    .B(\transmitter.state [1]),
    .C(\transmitter.state [2]),
    .Y(_0470_));
 sky130_fd_sc_hd__a221oi_1 _1259_ (.A1(\transmitter.shift_reg [0]),
    .A2(\transmitter.state [2]),
    .B1(_0469_),
    .B2(\transmitter.state [1]),
    .C1(_0470_),
    .Y(_0471_));
 sky130_fd_sc_hd__o211ai_1 _1260_ (.A1(_0467_),
    .A2(_0471_),
    .B1(_0468_),
    .C1(net4),
    .Y(_0224_));
 sky130_fd_sc_hd__nand2_1 _1261_ (.A(\rx_fifo.data_out [0]),
    .B(net24),
    .Y(_0472_));
 sky130_fd_sc_hd__mux4_2 _1262_ (.A0(\rx_fifo.mem[4] [0]),
    .A1(\rx_fifo.mem[5] [0]),
    .A2(\rx_fifo.mem[6] [0]),
    .A3(\rx_fifo.mem[7] [0]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0473_));
 sky130_fd_sc_hd__mux4_2 _1263_ (.A0(\rx_fifo.mem[0] [0]),
    .A1(\rx_fifo.mem[1] [0]),
    .A2(\rx_fifo.mem[2] [0]),
    .A3(\rx_fifo.mem[3] [0]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0474_));
 sky130_fd_sc_hd__mux4_2 _1264_ (.A0(\rx_fifo.mem[12] [0]),
    .A1(\rx_fifo.mem[13] [0]),
    .A2(\rx_fifo.mem[14] [0]),
    .A3(\rx_fifo.mem[15] [0]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0475_));
 sky130_fd_sc_hd__mux4_2 _1265_ (.A0(\rx_fifo.mem[8] [0]),
    .A1(\rx_fifo.mem[9] [0]),
    .A2(\rx_fifo.mem[10] [0]),
    .A3(\rx_fifo.mem[11] [0]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0476_));
 sky130_fd_sc_hd__mux4_2 _1266_ (.A0(_0474_),
    .A1(_0476_),
    .A2(_0473_),
    .A3(_0475_),
    .S0(\rx_fifo.rd_ptr [3]),
    .S1(\rx_fifo.rd_ptr [2]),
    .X(_0477_));
 sky130_fd_sc_hd__nand2_1 _1267_ (.A(net25),
    .B(_0477_),
    .Y(_0478_));
 sky130_fd_sc_hd__a21oi_1 _1268_ (.A1(_0472_),
    .A2(_0478_),
    .B1(_0706_),
    .Y(_0225_));
 sky130_fd_sc_hd__nand2_1 _1269_ (.A(\rx_fifo.data_out [1]),
    .B(net24),
    .Y(_0479_));
 sky130_fd_sc_hd__mux4_2 _1270_ (.A0(\rx_fifo.mem[4] [1]),
    .A1(\rx_fifo.mem[5] [1]),
    .A2(\rx_fifo.mem[6] [1]),
    .A3(\rx_fifo.mem[7] [1]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0480_));
 sky130_fd_sc_hd__mux4_2 _1271_ (.A0(\rx_fifo.mem[0] [1]),
    .A1(\rx_fifo.mem[1] [1]),
    .A2(\rx_fifo.mem[2] [1]),
    .A3(\rx_fifo.mem[3] [1]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0481_));
 sky130_fd_sc_hd__mux4_2 _1272_ (.A0(\rx_fifo.mem[12] [1]),
    .A1(\rx_fifo.mem[13] [1]),
    .A2(\rx_fifo.mem[14] [1]),
    .A3(\rx_fifo.mem[15] [1]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0482_));
 sky130_fd_sc_hd__mux4_2 _1273_ (.A0(\rx_fifo.mem[8] [1]),
    .A1(\rx_fifo.mem[9] [1]),
    .A2(\rx_fifo.mem[10] [1]),
    .A3(\rx_fifo.mem[11] [1]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0483_));
 sky130_fd_sc_hd__mux4_2 _1274_ (.A0(_0481_),
    .A1(_0483_),
    .A2(_0480_),
    .A3(_0482_),
    .S0(\rx_fifo.rd_ptr [3]),
    .S1(\rx_fifo.rd_ptr [2]),
    .X(_0484_));
 sky130_fd_sc_hd__nand2_1 _1275_ (.A(_0052_),
    .B(_0484_),
    .Y(_0485_));
 sky130_fd_sc_hd__a21oi_1 _1276_ (.A1(_0479_),
    .A2(_0485_),
    .B1(_0706_),
    .Y(_0226_));
 sky130_fd_sc_hd__nand2_1 _1277_ (.A(\rx_fifo.data_out [2]),
    .B(net24),
    .Y(_0486_));
 sky130_fd_sc_hd__mux4_2 _1278_ (.A0(\rx_fifo.mem[4] [2]),
    .A1(\rx_fifo.mem[5] [2]),
    .A2(\rx_fifo.mem[6] [2]),
    .A3(\rx_fifo.mem[7] [2]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0487_));
 sky130_fd_sc_hd__mux4_2 _1279_ (.A0(\rx_fifo.mem[0] [2]),
    .A1(\rx_fifo.mem[1] [2]),
    .A2(\rx_fifo.mem[2] [2]),
    .A3(\rx_fifo.mem[3] [2]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0488_));
 sky130_fd_sc_hd__mux4_2 _1280_ (.A0(\rx_fifo.mem[12] [2]),
    .A1(\rx_fifo.mem[13] [2]),
    .A2(\rx_fifo.mem[14] [2]),
    .A3(\rx_fifo.mem[15] [2]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0489_));
 sky130_fd_sc_hd__mux4_2 _1281_ (.A0(\rx_fifo.mem[8] [2]),
    .A1(\rx_fifo.mem[9] [2]),
    .A2(\rx_fifo.mem[10] [2]),
    .A3(\rx_fifo.mem[11] [2]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0490_));
 sky130_fd_sc_hd__mux4_2 _1282_ (.A0(_0488_),
    .A1(_0490_),
    .A2(_0487_),
    .A3(_0489_),
    .S0(\rx_fifo.rd_ptr [3]),
    .S1(\rx_fifo.rd_ptr [2]),
    .X(_0491_));
 sky130_fd_sc_hd__nand2_1 _1283_ (.A(_0052_),
    .B(_0491_),
    .Y(_0492_));
 sky130_fd_sc_hd__a21oi_1 _1284_ (.A1(_0486_),
    .A2(_0492_),
    .B1(_0706_),
    .Y(_0227_));
 sky130_fd_sc_hd__nand2_1 _1285_ (.A(\rx_fifo.data_out [3]),
    .B(net24),
    .Y(_0493_));
 sky130_fd_sc_hd__mux4_2 _1286_ (.A0(\rx_fifo.mem[4] [3]),
    .A1(\rx_fifo.mem[5] [3]),
    .A2(\rx_fifo.mem[6] [3]),
    .A3(\rx_fifo.mem[7] [3]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0494_));
 sky130_fd_sc_hd__mux4_2 _1287_ (.A0(\rx_fifo.mem[0] [3]),
    .A1(\rx_fifo.mem[1] [3]),
    .A2(\rx_fifo.mem[2] [3]),
    .A3(\rx_fifo.mem[3] [3]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0495_));
 sky130_fd_sc_hd__mux4_2 _1288_ (.A0(\rx_fifo.mem[12] [3]),
    .A1(\rx_fifo.mem[13] [3]),
    .A2(\rx_fifo.mem[14] [3]),
    .A3(\rx_fifo.mem[15] [3]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0496_));
 sky130_fd_sc_hd__mux4_2 _1289_ (.A0(\rx_fifo.mem[8] [3]),
    .A1(\rx_fifo.mem[9] [3]),
    .A2(\rx_fifo.mem[10] [3]),
    .A3(\rx_fifo.mem[11] [3]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0497_));
 sky130_fd_sc_hd__mux4_2 _1290_ (.A0(_0495_),
    .A1(_0497_),
    .A2(_0494_),
    .A3(_0496_),
    .S0(\rx_fifo.rd_ptr [3]),
    .S1(\rx_fifo.rd_ptr [2]),
    .X(_0498_));
 sky130_fd_sc_hd__nand2_1 _1291_ (.A(_0052_),
    .B(_0498_),
    .Y(_0499_));
 sky130_fd_sc_hd__a21oi_1 _1292_ (.A1(_0493_),
    .A2(_0499_),
    .B1(_0706_),
    .Y(_0228_));
 sky130_fd_sc_hd__nand2_1 _1293_ (.A(\rx_fifo.data_out [4]),
    .B(net24),
    .Y(_0500_));
 sky130_fd_sc_hd__mux4_2 _1294_ (.A0(\rx_fifo.mem[4] [4]),
    .A1(\rx_fifo.mem[5] [4]),
    .A2(\rx_fifo.mem[6] [4]),
    .A3(\rx_fifo.mem[7] [4]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0501_));
 sky130_fd_sc_hd__mux4_2 _1295_ (.A0(\rx_fifo.mem[0] [4]),
    .A1(\rx_fifo.mem[1] [4]),
    .A2(\rx_fifo.mem[2] [4]),
    .A3(\rx_fifo.mem[3] [4]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0502_));
 sky130_fd_sc_hd__mux4_2 _1296_ (.A0(\rx_fifo.mem[12] [4]),
    .A1(\rx_fifo.mem[13] [4]),
    .A2(\rx_fifo.mem[14] [4]),
    .A3(\rx_fifo.mem[15] [4]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0503_));
 sky130_fd_sc_hd__mux4_2 _1297_ (.A0(\rx_fifo.mem[8] [4]),
    .A1(\rx_fifo.mem[9] [4]),
    .A2(\rx_fifo.mem[10] [4]),
    .A3(\rx_fifo.mem[11] [4]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0504_));
 sky130_fd_sc_hd__mux4_2 _1298_ (.A0(_0502_),
    .A1(_0504_),
    .A2(_0501_),
    .A3(_0503_),
    .S0(\rx_fifo.rd_ptr [3]),
    .S1(\rx_fifo.rd_ptr [2]),
    .X(_0505_));
 sky130_fd_sc_hd__nand2_1 _1299_ (.A(_0052_),
    .B(_0505_),
    .Y(_0506_));
 sky130_fd_sc_hd__a21oi_1 _1300_ (.A1(_0500_),
    .A2(_0506_),
    .B1(_0706_),
    .Y(_0229_));
 sky130_fd_sc_hd__nand2_1 _1301_ (.A(\rx_fifo.data_out [5]),
    .B(net24),
    .Y(_0507_));
 sky130_fd_sc_hd__mux4_2 _1302_ (.A0(\rx_fifo.mem[4] [5]),
    .A1(\rx_fifo.mem[5] [5]),
    .A2(\rx_fifo.mem[6] [5]),
    .A3(\rx_fifo.mem[7] [5]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0508_));
 sky130_fd_sc_hd__mux4_2 _1303_ (.A0(\rx_fifo.mem[0] [5]),
    .A1(\rx_fifo.mem[1] [5]),
    .A2(\rx_fifo.mem[2] [5]),
    .A3(\rx_fifo.mem[3] [5]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0509_));
 sky130_fd_sc_hd__mux4_2 _1304_ (.A0(\rx_fifo.mem[12] [5]),
    .A1(\rx_fifo.mem[13] [5]),
    .A2(\rx_fifo.mem[14] [5]),
    .A3(\rx_fifo.mem[15] [5]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0510_));
 sky130_fd_sc_hd__mux4_2 _1305_ (.A0(\rx_fifo.mem[8] [5]),
    .A1(\rx_fifo.mem[9] [5]),
    .A2(\rx_fifo.mem[10] [5]),
    .A3(\rx_fifo.mem[11] [5]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0511_));
 sky130_fd_sc_hd__mux4_2 _1306_ (.A0(_0509_),
    .A1(_0511_),
    .A2(_0508_),
    .A3(_0510_),
    .S0(\rx_fifo.rd_ptr [3]),
    .S1(\rx_fifo.rd_ptr [2]),
    .X(_0512_));
 sky130_fd_sc_hd__nand2_1 _1307_ (.A(_0052_),
    .B(_0512_),
    .Y(_0513_));
 sky130_fd_sc_hd__a21oi_1 _1308_ (.A1(_0507_),
    .A2(_0513_),
    .B1(_0706_),
    .Y(_0230_));
 sky130_fd_sc_hd__nand2_1 _1309_ (.A(\rx_fifo.data_out [6]),
    .B(net24),
    .Y(_0514_));
 sky130_fd_sc_hd__mux4_2 _1310_ (.A0(\rx_fifo.mem[4] [6]),
    .A1(\rx_fifo.mem[5] [6]),
    .A2(\rx_fifo.mem[6] [6]),
    .A3(\rx_fifo.mem[7] [6]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0515_));
 sky130_fd_sc_hd__mux4_2 _1311_ (.A0(\rx_fifo.mem[0] [6]),
    .A1(\rx_fifo.mem[1] [6]),
    .A2(\rx_fifo.mem[2] [6]),
    .A3(\rx_fifo.mem[3] [6]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0516_));
 sky130_fd_sc_hd__mux4_2 _1312_ (.A0(\rx_fifo.mem[12] [6]),
    .A1(\rx_fifo.mem[13] [6]),
    .A2(\rx_fifo.mem[14] [6]),
    .A3(\rx_fifo.mem[15] [6]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0517_));
 sky130_fd_sc_hd__mux4_2 _1313_ (.A0(\rx_fifo.mem[8] [6]),
    .A1(\rx_fifo.mem[9] [6]),
    .A2(\rx_fifo.mem[10] [6]),
    .A3(\rx_fifo.mem[11] [6]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0518_));
 sky130_fd_sc_hd__mux4_2 _1314_ (.A0(_0516_),
    .A1(_0518_),
    .A2(_0515_),
    .A3(_0517_),
    .S0(\rx_fifo.rd_ptr [3]),
    .S1(\rx_fifo.rd_ptr [2]),
    .X(_0519_));
 sky130_fd_sc_hd__nand2_1 _1315_ (.A(_0052_),
    .B(_0519_),
    .Y(_0520_));
 sky130_fd_sc_hd__a21oi_1 _1316_ (.A1(_0514_),
    .A2(_0520_),
    .B1(_0706_),
    .Y(_0231_));
 sky130_fd_sc_hd__nand2_1 _1317_ (.A(\rx_fifo.data_out [7]),
    .B(net24),
    .Y(_0521_));
 sky130_fd_sc_hd__mux4_2 _1318_ (.A0(\rx_fifo.mem[4] [7]),
    .A1(\rx_fifo.mem[5] [7]),
    .A2(\rx_fifo.mem[6] [7]),
    .A3(\rx_fifo.mem[7] [7]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0522_));
 sky130_fd_sc_hd__mux4_2 _1319_ (.A0(\rx_fifo.mem[0] [7]),
    .A1(\rx_fifo.mem[1] [7]),
    .A2(\rx_fifo.mem[2] [7]),
    .A3(\rx_fifo.mem[3] [7]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0523_));
 sky130_fd_sc_hd__mux4_2 _1320_ (.A0(\rx_fifo.mem[12] [7]),
    .A1(\rx_fifo.mem[13] [7]),
    .A2(\rx_fifo.mem[14] [7]),
    .A3(\rx_fifo.mem[15] [7]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0524_));
 sky130_fd_sc_hd__mux4_2 _1321_ (.A0(\rx_fifo.mem[8] [7]),
    .A1(\rx_fifo.mem[9] [7]),
    .A2(\rx_fifo.mem[10] [7]),
    .A3(\rx_fifo.mem[11] [7]),
    .S0(\rx_fifo.rd_ptr [0]),
    .S1(\rx_fifo.rd_ptr [1]),
    .X(_0525_));
 sky130_fd_sc_hd__mux4_2 _1322_ (.A0(_0523_),
    .A1(_0525_),
    .A2(_0522_),
    .A3(_0524_),
    .S0(\rx_fifo.rd_ptr [3]),
    .S1(\rx_fifo.rd_ptr [2]),
    .X(_0526_));
 sky130_fd_sc_hd__nand2_1 _1323_ (.A(_0052_),
    .B(_0526_),
    .Y(_0527_));
 sky130_fd_sc_hd__a21oi_1 _1324_ (.A1(_0521_),
    .A2(_0527_),
    .B1(_0706_),
    .Y(_0232_));
 sky130_fd_sc_hd__nand4_1 _1325_ (.A(\rx_fifo.wr_ptr [3]),
    .B(\rx_fifo.wr_ptr [2]),
    .C(_0790_),
    .D(_0382_),
    .Y(_0528_));
 sky130_fd_sc_hd__mux2_1 _1326_ (.A0(\receiver.rx_data [0]),
    .A1(\rx_fifo.mem[14] [0]),
    .S(_0528_),
    .X(_0233_));
 sky130_fd_sc_hd__mux2_1 _1327_ (.A0(\receiver.rx_data [1]),
    .A1(\rx_fifo.mem[14] [1]),
    .S(_0528_),
    .X(_0234_));
 sky130_fd_sc_hd__mux2_1 _1328_ (.A0(\receiver.rx_data [2]),
    .A1(\rx_fifo.mem[14] [2]),
    .S(_0528_),
    .X(_0235_));
 sky130_fd_sc_hd__mux2_1 _1329_ (.A0(\receiver.rx_data [3]),
    .A1(\rx_fifo.mem[14] [3]),
    .S(_0528_),
    .X(_0236_));
 sky130_fd_sc_hd__mux2_1 _1330_ (.A0(\receiver.rx_data [4]),
    .A1(\rx_fifo.mem[14] [4]),
    .S(_0528_),
    .X(_0237_));
 sky130_fd_sc_hd__mux2_1 _1331_ (.A0(\receiver.rx_data [5]),
    .A1(\rx_fifo.mem[14] [5]),
    .S(_0528_),
    .X(_0238_));
 sky130_fd_sc_hd__mux2_1 _1332_ (.A0(\receiver.rx_data [6]),
    .A1(\rx_fifo.mem[14] [6]),
    .S(_0528_),
    .X(_0239_));
 sky130_fd_sc_hd__mux2_1 _1333_ (.A0(\receiver.rx_data [7]),
    .A1(\rx_fifo.mem[14] [7]),
    .S(_0528_),
    .X(_0240_));
 sky130_fd_sc_hd__nand4_1 _1334_ (.A(\rx_fifo.wr_ptr [3]),
    .B(\rx_fifo.wr_ptr [2]),
    .C(_0790_),
    .D(_0798_),
    .Y(_0529_));
 sky130_fd_sc_hd__mux2_1 _1335_ (.A0(\receiver.rx_data [0]),
    .A1(\rx_fifo.mem[13] [0]),
    .S(_0529_),
    .X(_0241_));
 sky130_fd_sc_hd__mux2_1 _1336_ (.A0(\receiver.rx_data [1]),
    .A1(\rx_fifo.mem[13] [1]),
    .S(_0529_),
    .X(_0242_));
 sky130_fd_sc_hd__mux2_1 _1337_ (.A0(\receiver.rx_data [2]),
    .A1(\rx_fifo.mem[13] [2]),
    .S(_0529_),
    .X(_0243_));
 sky130_fd_sc_hd__mux2_1 _1338_ (.A0(\receiver.rx_data [3]),
    .A1(\rx_fifo.mem[13] [3]),
    .S(_0529_),
    .X(_0244_));
 sky130_fd_sc_hd__mux2_1 _1339_ (.A0(\receiver.rx_data [4]),
    .A1(\rx_fifo.mem[13] [4]),
    .S(_0529_),
    .X(_0245_));
 sky130_fd_sc_hd__mux2_1 _1340_ (.A0(\receiver.rx_data [5]),
    .A1(\rx_fifo.mem[13] [5]),
    .S(_0529_),
    .X(_0246_));
 sky130_fd_sc_hd__mux2_1 _1341_ (.A0(\receiver.rx_data [6]),
    .A1(\rx_fifo.mem[13] [6]),
    .S(_0529_),
    .X(_0247_));
 sky130_fd_sc_hd__mux2_1 _1342_ (.A0(\receiver.rx_data [7]),
    .A1(\rx_fifo.mem[13] [7]),
    .S(_0529_),
    .X(_0248_));
 sky130_fd_sc_hd__nand3_1 _1343_ (.A(_0739_),
    .B(_0744_),
    .C(_0457_),
    .Y(_0530_));
 sky130_fd_sc_hd__mux2i_1 _1344_ (.A0(\tx_fifo.data_out [0]),
    .A1(\transmitter.shift_reg [1]),
    .S(\transmitter.state [1]),
    .Y(_0531_));
 sky130_fd_sc_hd__nor2_1 _1345_ (.A(_0530_),
    .B(_0531_),
    .Y(_0532_));
 sky130_fd_sc_hd__a21oi_1 _1346_ (.A1(\transmitter.shift_reg [0]),
    .A2(_0530_),
    .B1(_0532_),
    .Y(_0533_));
 sky130_fd_sc_hd__nor2_1 _1347_ (.A(_0706_),
    .B(_0533_),
    .Y(_0249_));
 sky130_fd_sc_hd__mux2i_1 _1348_ (.A0(\tx_fifo.data_out [1]),
    .A1(\transmitter.shift_reg [2]),
    .S(\transmitter.state [1]),
    .Y(_0534_));
 sky130_fd_sc_hd__nor2_1 _1349_ (.A(_0530_),
    .B(_0534_),
    .Y(_0535_));
 sky130_fd_sc_hd__a21oi_1 _1350_ (.A1(\transmitter.shift_reg [1]),
    .A2(_0530_),
    .B1(_0535_),
    .Y(_0536_));
 sky130_fd_sc_hd__nor2_1 _1351_ (.A(_0706_),
    .B(_0536_),
    .Y(_0250_));
 sky130_fd_sc_hd__mux2i_1 _1352_ (.A0(\tx_fifo.data_out [2]),
    .A1(\transmitter.shift_reg [3]),
    .S(\transmitter.state [1]),
    .Y(_0537_));
 sky130_fd_sc_hd__nor2_1 _1353_ (.A(_0530_),
    .B(_0537_),
    .Y(_0538_));
 sky130_fd_sc_hd__a21oi_1 _1354_ (.A1(\transmitter.shift_reg [2]),
    .A2(_0530_),
    .B1(_0538_),
    .Y(_0539_));
 sky130_fd_sc_hd__nor2_1 _1355_ (.A(_0706_),
    .B(_0539_),
    .Y(_0251_));
 sky130_fd_sc_hd__mux2i_1 _1356_ (.A0(\tx_fifo.data_out [3]),
    .A1(\transmitter.shift_reg [4]),
    .S(\transmitter.state [1]),
    .Y(_0540_));
 sky130_fd_sc_hd__nor2_1 _1357_ (.A(_0530_),
    .B(_0540_),
    .Y(_0541_));
 sky130_fd_sc_hd__a21oi_1 _1358_ (.A1(\transmitter.shift_reg [3]),
    .A2(_0530_),
    .B1(_0541_),
    .Y(_0542_));
 sky130_fd_sc_hd__nor2_1 _1359_ (.A(_0706_),
    .B(_0542_),
    .Y(_0252_));
 sky130_fd_sc_hd__mux2i_1 _1360_ (.A0(\tx_fifo.data_out [4]),
    .A1(\transmitter.shift_reg [5]),
    .S(\transmitter.state [1]),
    .Y(_0543_));
 sky130_fd_sc_hd__nor2_1 _1361_ (.A(_0530_),
    .B(_0543_),
    .Y(_0544_));
 sky130_fd_sc_hd__a21oi_1 _1362_ (.A1(\transmitter.shift_reg [4]),
    .A2(_0530_),
    .B1(_0544_),
    .Y(_0545_));
 sky130_fd_sc_hd__nor2_1 _1363_ (.A(_0706_),
    .B(_0545_),
    .Y(_0253_));
 sky130_fd_sc_hd__mux2i_1 _1364_ (.A0(\tx_fifo.data_out [5]),
    .A1(\transmitter.shift_reg [6]),
    .S(\transmitter.state [1]),
    .Y(_0546_));
 sky130_fd_sc_hd__nor2_1 _1365_ (.A(_0530_),
    .B(_0546_),
    .Y(_0547_));
 sky130_fd_sc_hd__a21oi_1 _1366_ (.A1(\transmitter.shift_reg [5]),
    .A2(_0530_),
    .B1(_0547_),
    .Y(_0548_));
 sky130_fd_sc_hd__nor2_1 _1367_ (.A(_0706_),
    .B(_0548_),
    .Y(_0254_));
 sky130_fd_sc_hd__mux2i_1 _1368_ (.A0(\tx_fifo.data_out [6]),
    .A1(\transmitter.shift_reg [7]),
    .S(\transmitter.state [1]),
    .Y(_0549_));
 sky130_fd_sc_hd__nor2_1 _1369_ (.A(_0530_),
    .B(_0549_),
    .Y(_0550_));
 sky130_fd_sc_hd__a21oi_1 _1370_ (.A1(\transmitter.shift_reg [6]),
    .A2(_0530_),
    .B1(_0550_),
    .Y(_0551_));
 sky130_fd_sc_hd__nor2_1 _1371_ (.A(_0706_),
    .B(_0551_),
    .Y(_0255_));
 sky130_fd_sc_hd__nor3b_1 _1372_ (.A(\transmitter.state [1]),
    .B(_0530_),
    .C_N(\tx_fifo.data_out [7]),
    .Y(_0552_));
 sky130_fd_sc_hd__a21oi_1 _1373_ (.A1(\transmitter.shift_reg [7]),
    .A2(_0530_),
    .B1(_0552_),
    .Y(_0553_));
 sky130_fd_sc_hd__nor2_1 _1374_ (.A(_0706_),
    .B(_0553_),
    .Y(_0256_));
 sky130_fd_sc_hd__nand4_1 _1375_ (.A(\rx_fifo.wr_ptr [1]),
    .B(\rx_fifo.wr_ptr [0]),
    .C(_0790_),
    .D(_0799_),
    .Y(_0554_));
 sky130_fd_sc_hd__mux2_1 _1376_ (.A0(\receiver.rx_data [0]),
    .A1(\rx_fifo.mem[3] [0]),
    .S(_0554_),
    .X(_0257_));
 sky130_fd_sc_hd__mux2_1 _1377_ (.A0(\receiver.rx_data [1]),
    .A1(\rx_fifo.mem[3] [1]),
    .S(_0554_),
    .X(_0258_));
 sky130_fd_sc_hd__mux2_1 _1378_ (.A0(\receiver.rx_data [2]),
    .A1(\rx_fifo.mem[3] [2]),
    .S(_0554_),
    .X(_0259_));
 sky130_fd_sc_hd__mux2_1 _1379_ (.A0(\receiver.rx_data [3]),
    .A1(\rx_fifo.mem[3] [3]),
    .S(_0554_),
    .X(_0260_));
 sky130_fd_sc_hd__mux2_1 _1380_ (.A0(\receiver.rx_data [4]),
    .A1(\rx_fifo.mem[3] [4]),
    .S(_0554_),
    .X(_0261_));
 sky130_fd_sc_hd__mux2_1 _1381_ (.A0(\receiver.rx_data [5]),
    .A1(\rx_fifo.mem[3] [5]),
    .S(_0554_),
    .X(_0262_));
 sky130_fd_sc_hd__mux2_1 _1382_ (.A0(\receiver.rx_data [6]),
    .A1(\rx_fifo.mem[3] [6]),
    .S(_0554_),
    .X(_0263_));
 sky130_fd_sc_hd__mux2_1 _1383_ (.A0(\receiver.rx_data [7]),
    .A1(\rx_fifo.mem[3] [7]),
    .S(_0554_),
    .X(_0264_));
 sky130_fd_sc_hd__o31ai_1 _1384_ (.A1(\transmitter.state [3]),
    .A2(\transmitter.state [1]),
    .A3(\transmitter.state [2]),
    .B1(_0747_),
    .Y(_0555_));
 sky130_fd_sc_hd__nor2_1 _1385_ (.A(\transmitter.clk_count [0]),
    .B(_0555_),
    .Y(_0265_));
 sky130_fd_sc_hd__xnor2_1 _1386_ (.A(\transmitter.clk_count [1]),
    .B(\transmitter.clk_count [0]),
    .Y(_0556_));
 sky130_fd_sc_hd__nor2_1 _1387_ (.A(_0555_),
    .B(_0556_),
    .Y(_0266_));
 sky130_fd_sc_hd__a21oi_1 _1388_ (.A1(\transmitter.clk_count [1]),
    .A2(\transmitter.clk_count [0]),
    .B1(\transmitter.clk_count [2]),
    .Y(_0557_));
 sky130_fd_sc_hd__nor3_1 _1389_ (.A(_0732_),
    .B(_0555_),
    .C(_0557_),
    .Y(_0267_));
 sky130_fd_sc_hd__xnor2_1 _1390_ (.A(\transmitter.clk_count [3]),
    .B(_0732_),
    .Y(_0558_));
 sky130_fd_sc_hd__nor2_1 _1391_ (.A(_0555_),
    .B(_0558_),
    .Y(_0268_));
 sky130_fd_sc_hd__a21oi_1 _1392_ (.A1(\transmitter.clk_count [3]),
    .A2(_0732_),
    .B1(\transmitter.clk_count [4]),
    .Y(_0559_));
 sky130_fd_sc_hd__and3_1 _1393_ (.A(\transmitter.clk_count [3]),
    .B(\transmitter.clk_count [4]),
    .C(_0732_),
    .X(_0560_));
 sky130_fd_sc_hd__nor3_1 _1394_ (.A(_0555_),
    .B(_0559_),
    .C(_0560_),
    .Y(_0269_));
 sky130_fd_sc_hd__xnor2_1 _1395_ (.A(\transmitter.clk_count [5]),
    .B(_0560_),
    .Y(_0561_));
 sky130_fd_sc_hd__nor2_1 _1396_ (.A(_0555_),
    .B(_0561_),
    .Y(_0270_));
 sky130_fd_sc_hd__a21oi_1 _1397_ (.A1(\transmitter.clk_count [5]),
    .A2(_0560_),
    .B1(\transmitter.clk_count [6]),
    .Y(_0562_));
 sky130_fd_sc_hd__and3_1 _1398_ (.A(\transmitter.clk_count [5]),
    .B(\transmitter.clk_count [6]),
    .C(_0560_),
    .X(_0563_));
 sky130_fd_sc_hd__nor3_1 _1399_ (.A(_0555_),
    .B(_0562_),
    .C(_0563_),
    .Y(_0271_));
 sky130_fd_sc_hd__a21oi_1 _1400_ (.A1(\transmitter.clk_count [7]),
    .A2(_0563_),
    .B1(_0555_),
    .Y(_0564_));
 sky130_fd_sc_hd__o21a_1 _1401_ (.A1(\transmitter.clk_count [7]),
    .A2(_0563_),
    .B1(_0564_),
    .X(_0272_));
 sky130_fd_sc_hd__and3_1 _1402_ (.A(\transmitter.clk_count [7]),
    .B(\transmitter.clk_count [8]),
    .C(_0563_),
    .X(_0565_));
 sky130_fd_sc_hd__a21oi_1 _1403_ (.A1(\transmitter.clk_count [7]),
    .A2(_0563_),
    .B1(\transmitter.clk_count [8]),
    .Y(_0566_));
 sky130_fd_sc_hd__nor3_1 _1404_ (.A(_0555_),
    .B(_0565_),
    .C(_0566_),
    .Y(_0273_));
 sky130_fd_sc_hd__a21oi_1 _1405_ (.A1(\transmitter.clk_count [9]),
    .A2(_0565_),
    .B1(_0555_),
    .Y(_0567_));
 sky130_fd_sc_hd__o21a_1 _1406_ (.A1(\transmitter.clk_count [9]),
    .A2(_0565_),
    .B1(_0567_),
    .X(_0274_));
 sky130_fd_sc_hd__and3_1 _1407_ (.A(\transmitter.clk_count [9]),
    .B(\transmitter.clk_count [10]),
    .C(_0565_),
    .X(_0568_));
 sky130_fd_sc_hd__a21oi_1 _1408_ (.A1(\transmitter.clk_count [9]),
    .A2(_0565_),
    .B1(\transmitter.clk_count [10]),
    .Y(_0569_));
 sky130_fd_sc_hd__nor3_1 _1409_ (.A(_0555_),
    .B(_0568_),
    .C(_0569_),
    .Y(_0275_));
 sky130_fd_sc_hd__nand2_1 _1410_ (.A(\transmitter.clk_count [11]),
    .B(_0568_),
    .Y(_0570_));
 sky130_fd_sc_hd__nor2_1 _1411_ (.A(\transmitter.clk_count [11]),
    .B(_0568_),
    .Y(_0571_));
 sky130_fd_sc_hd__nor3b_1 _1412_ (.A(_0571_),
    .B(_0555_),
    .C_N(_0570_),
    .Y(_0276_));
 sky130_fd_sc_hd__xor2_1 _1413_ (.A(\transmitter.clk_count [12]),
    .B(_0570_),
    .X(_0572_));
 sky130_fd_sc_hd__nor2_1 _1414_ (.A(_0555_),
    .B(_0572_),
    .Y(_0277_));
 sky130_fd_sc_hd__nand3_1 _1415_ (.A(_0790_),
    .B(_0799_),
    .C(_0382_),
    .Y(_0573_));
 sky130_fd_sc_hd__mux2_1 _1416_ (.A0(\receiver.rx_data [0]),
    .A1(\rx_fifo.mem[2] [0]),
    .S(_0573_),
    .X(_0278_));
 sky130_fd_sc_hd__mux2_1 _1417_ (.A0(\receiver.rx_data [1]),
    .A1(\rx_fifo.mem[2] [1]),
    .S(_0573_),
    .X(_0279_));
 sky130_fd_sc_hd__mux2_1 _1418_ (.A0(\receiver.rx_data [2]),
    .A1(\rx_fifo.mem[2] [2]),
    .S(_0573_),
    .X(_0280_));
 sky130_fd_sc_hd__mux2_1 _1419_ (.A0(\receiver.rx_data [3]),
    .A1(\rx_fifo.mem[2] [3]),
    .S(_0573_),
    .X(_0281_));
 sky130_fd_sc_hd__mux2_1 _1420_ (.A0(\receiver.rx_data [4]),
    .A1(\rx_fifo.mem[2] [4]),
    .S(_0573_),
    .X(_0282_));
 sky130_fd_sc_hd__mux2_1 _1421_ (.A0(\receiver.rx_data [5]),
    .A1(\rx_fifo.mem[2] [5]),
    .S(_0573_),
    .X(_0283_));
 sky130_fd_sc_hd__mux2_1 _1422_ (.A0(\receiver.rx_data [6]),
    .A1(\rx_fifo.mem[2] [6]),
    .S(_0573_),
    .X(_0284_));
 sky130_fd_sc_hd__mux2_1 _1423_ (.A0(\receiver.rx_data [7]),
    .A1(\rx_fifo.mem[2] [7]),
    .S(_0573_),
    .X(_0285_));
 sky130_fd_sc_hd__nand2_1 _1424_ (.A(\tx_fifo.data_out [0]),
    .B(_0771_),
    .Y(_0574_));
 sky130_fd_sc_hd__mux4_2 _1425_ (.A0(\tx_fifo.mem[4] [0]),
    .A1(\tx_fifo.mem[5] [0]),
    .A2(\tx_fifo.mem[6] [0]),
    .A3(\tx_fifo.mem[7] [0]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0575_));
 sky130_fd_sc_hd__mux4_2 _1426_ (.A0(\tx_fifo.mem[0] [0]),
    .A1(\tx_fifo.mem[1] [0]),
    .A2(\tx_fifo.mem[2] [0]),
    .A3(\tx_fifo.mem[3] [0]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0576_));
 sky130_fd_sc_hd__mux4_2 _1427_ (.A0(\tx_fifo.mem[12] [0]),
    .A1(\tx_fifo.mem[13] [0]),
    .A2(\tx_fifo.mem[14] [0]),
    .A3(\tx_fifo.mem[15] [0]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0577_));
 sky130_fd_sc_hd__mux4_2 _1428_ (.A0(\tx_fifo.mem[8] [0]),
    .A1(\tx_fifo.mem[9] [0]),
    .A2(\tx_fifo.mem[10] [0]),
    .A3(\tx_fifo.mem[11] [0]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0578_));
 sky130_fd_sc_hd__mux4_2 _1429_ (.A0(_0576_),
    .A1(_0578_),
    .A2(_0575_),
    .A3(_0577_),
    .S0(\tx_fifo.rd_ptr [3]),
    .S1(\tx_fifo.rd_ptr [2]),
    .X(_0579_));
 sky130_fd_sc_hd__nand2_1 _1430_ (.A(_0000_),
    .B(_0579_),
    .Y(_0580_));
 sky130_fd_sc_hd__a21oi_1 _1431_ (.A1(_0574_),
    .A2(_0580_),
    .B1(_0706_),
    .Y(_0286_));
 sky130_fd_sc_hd__nand2_1 _1432_ (.A(\tx_fifo.data_out [1]),
    .B(_0771_),
    .Y(_0581_));
 sky130_fd_sc_hd__mux4_2 _1433_ (.A0(\tx_fifo.mem[4] [1]),
    .A1(\tx_fifo.mem[5] [1]),
    .A2(\tx_fifo.mem[6] [1]),
    .A3(\tx_fifo.mem[7] [1]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0582_));
 sky130_fd_sc_hd__mux4_2 _1434_ (.A0(\tx_fifo.mem[0] [1]),
    .A1(\tx_fifo.mem[1] [1]),
    .A2(\tx_fifo.mem[2] [1]),
    .A3(\tx_fifo.mem[3] [1]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0583_));
 sky130_fd_sc_hd__mux4_2 _1435_ (.A0(\tx_fifo.mem[12] [1]),
    .A1(\tx_fifo.mem[13] [1]),
    .A2(\tx_fifo.mem[14] [1]),
    .A3(\tx_fifo.mem[15] [1]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0584_));
 sky130_fd_sc_hd__mux4_2 _1436_ (.A0(\tx_fifo.mem[8] [1]),
    .A1(\tx_fifo.mem[9] [1]),
    .A2(\tx_fifo.mem[10] [1]),
    .A3(\tx_fifo.mem[11] [1]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0585_));
 sky130_fd_sc_hd__mux4_2 _1437_ (.A0(_0583_),
    .A1(_0585_),
    .A2(_0582_),
    .A3(_0584_),
    .S0(\tx_fifo.rd_ptr [3]),
    .S1(\tx_fifo.rd_ptr [2]),
    .X(_0586_));
 sky130_fd_sc_hd__nand2_1 _1438_ (.A(_0000_),
    .B(_0586_),
    .Y(_0587_));
 sky130_fd_sc_hd__a21oi_1 _1439_ (.A1(_0581_),
    .A2(_0587_),
    .B1(_0706_),
    .Y(_0287_));
 sky130_fd_sc_hd__nand2_1 _1440_ (.A(\tx_fifo.data_out [2]),
    .B(_0771_),
    .Y(_0588_));
 sky130_fd_sc_hd__mux4_2 _1441_ (.A0(\tx_fifo.mem[4] [2]),
    .A1(\tx_fifo.mem[5] [2]),
    .A2(\tx_fifo.mem[6] [2]),
    .A3(\tx_fifo.mem[7] [2]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0589_));
 sky130_fd_sc_hd__mux4_2 _1442_ (.A0(\tx_fifo.mem[0] [2]),
    .A1(\tx_fifo.mem[1] [2]),
    .A2(\tx_fifo.mem[2] [2]),
    .A3(\tx_fifo.mem[3] [2]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0590_));
 sky130_fd_sc_hd__mux4_2 _1443_ (.A0(\tx_fifo.mem[12] [2]),
    .A1(\tx_fifo.mem[13] [2]),
    .A2(\tx_fifo.mem[14] [2]),
    .A3(\tx_fifo.mem[15] [2]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0591_));
 sky130_fd_sc_hd__mux4_2 _1444_ (.A0(\tx_fifo.mem[8] [2]),
    .A1(\tx_fifo.mem[9] [2]),
    .A2(\tx_fifo.mem[10] [2]),
    .A3(\tx_fifo.mem[11] [2]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0592_));
 sky130_fd_sc_hd__mux4_2 _1445_ (.A0(_0590_),
    .A1(_0592_),
    .A2(_0589_),
    .A3(_0591_),
    .S0(\tx_fifo.rd_ptr [3]),
    .S1(\tx_fifo.rd_ptr [2]),
    .X(_0593_));
 sky130_fd_sc_hd__nand2_1 _1446_ (.A(_0000_),
    .B(_0593_),
    .Y(_0594_));
 sky130_fd_sc_hd__a21oi_1 _1447_ (.A1(_0588_),
    .A2(_0594_),
    .B1(_0706_),
    .Y(_0288_));
 sky130_fd_sc_hd__nand2_1 _1448_ (.A(\tx_fifo.data_out [3]),
    .B(_0771_),
    .Y(_0595_));
 sky130_fd_sc_hd__mux4_2 _1449_ (.A0(\tx_fifo.mem[4] [3]),
    .A1(\tx_fifo.mem[5] [3]),
    .A2(\tx_fifo.mem[6] [3]),
    .A3(\tx_fifo.mem[7] [3]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0596_));
 sky130_fd_sc_hd__mux4_2 _1450_ (.A0(\tx_fifo.mem[0] [3]),
    .A1(\tx_fifo.mem[1] [3]),
    .A2(\tx_fifo.mem[2] [3]),
    .A3(\tx_fifo.mem[3] [3]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0597_));
 sky130_fd_sc_hd__mux4_2 _1451_ (.A0(\tx_fifo.mem[12] [3]),
    .A1(\tx_fifo.mem[13] [3]),
    .A2(\tx_fifo.mem[14] [3]),
    .A3(\tx_fifo.mem[15] [3]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0598_));
 sky130_fd_sc_hd__mux4_2 _1452_ (.A0(\tx_fifo.mem[8] [3]),
    .A1(\tx_fifo.mem[9] [3]),
    .A2(\tx_fifo.mem[10] [3]),
    .A3(\tx_fifo.mem[11] [3]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0599_));
 sky130_fd_sc_hd__mux4_2 _1453_ (.A0(_0597_),
    .A1(_0599_),
    .A2(_0596_),
    .A3(_0598_),
    .S0(\tx_fifo.rd_ptr [3]),
    .S1(\tx_fifo.rd_ptr [2]),
    .X(_0600_));
 sky130_fd_sc_hd__nand2_1 _1454_ (.A(_0000_),
    .B(_0600_),
    .Y(_0601_));
 sky130_fd_sc_hd__a21oi_1 _1455_ (.A1(_0595_),
    .A2(_0601_),
    .B1(_0706_),
    .Y(_0289_));
 sky130_fd_sc_hd__nand2_1 _1456_ (.A(\tx_fifo.data_out [4]),
    .B(_0771_),
    .Y(_0602_));
 sky130_fd_sc_hd__mux4_2 _1457_ (.A0(\tx_fifo.mem[4] [4]),
    .A1(\tx_fifo.mem[5] [4]),
    .A2(\tx_fifo.mem[6] [4]),
    .A3(\tx_fifo.mem[7] [4]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0603_));
 sky130_fd_sc_hd__mux4_2 _1458_ (.A0(\tx_fifo.mem[0] [4]),
    .A1(\tx_fifo.mem[1] [4]),
    .A2(\tx_fifo.mem[2] [4]),
    .A3(\tx_fifo.mem[3] [4]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0604_));
 sky130_fd_sc_hd__mux4_2 _1459_ (.A0(\tx_fifo.mem[12] [4]),
    .A1(\tx_fifo.mem[13] [4]),
    .A2(\tx_fifo.mem[14] [4]),
    .A3(\tx_fifo.mem[15] [4]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0605_));
 sky130_fd_sc_hd__mux4_2 _1460_ (.A0(\tx_fifo.mem[8] [4]),
    .A1(\tx_fifo.mem[9] [4]),
    .A2(\tx_fifo.mem[10] [4]),
    .A3(\tx_fifo.mem[11] [4]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0606_));
 sky130_fd_sc_hd__mux4_2 _1461_ (.A0(_0604_),
    .A1(_0606_),
    .A2(_0603_),
    .A3(_0605_),
    .S0(\tx_fifo.rd_ptr [3]),
    .S1(\tx_fifo.rd_ptr [2]),
    .X(_0607_));
 sky130_fd_sc_hd__nand2_1 _1462_ (.A(_0000_),
    .B(_0607_),
    .Y(_0608_));
 sky130_fd_sc_hd__a21oi_1 _1463_ (.A1(_0602_),
    .A2(_0608_),
    .B1(_0706_),
    .Y(_0290_));
 sky130_fd_sc_hd__nand2_1 _1464_ (.A(\tx_fifo.data_out [5]),
    .B(_0771_),
    .Y(_0609_));
 sky130_fd_sc_hd__mux4_2 _1465_ (.A0(\tx_fifo.mem[4] [5]),
    .A1(\tx_fifo.mem[5] [5]),
    .A2(\tx_fifo.mem[6] [5]),
    .A3(\tx_fifo.mem[7] [5]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0610_));
 sky130_fd_sc_hd__mux4_2 _1466_ (.A0(\tx_fifo.mem[0] [5]),
    .A1(\tx_fifo.mem[1] [5]),
    .A2(\tx_fifo.mem[2] [5]),
    .A3(\tx_fifo.mem[3] [5]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0611_));
 sky130_fd_sc_hd__mux4_2 _1467_ (.A0(\tx_fifo.mem[12] [5]),
    .A1(\tx_fifo.mem[13] [5]),
    .A2(\tx_fifo.mem[14] [5]),
    .A3(\tx_fifo.mem[15] [5]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0612_));
 sky130_fd_sc_hd__mux4_2 _1468_ (.A0(\tx_fifo.mem[8] [5]),
    .A1(\tx_fifo.mem[9] [5]),
    .A2(\tx_fifo.mem[10] [5]),
    .A3(\tx_fifo.mem[11] [5]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0613_));
 sky130_fd_sc_hd__mux4_2 _1469_ (.A0(_0611_),
    .A1(_0613_),
    .A2(_0610_),
    .A3(_0612_),
    .S0(\tx_fifo.rd_ptr [3]),
    .S1(\tx_fifo.rd_ptr [2]),
    .X(_0614_));
 sky130_fd_sc_hd__nand2_1 _1470_ (.A(_0000_),
    .B(_0614_),
    .Y(_0615_));
 sky130_fd_sc_hd__a21oi_1 _1471_ (.A1(_0609_),
    .A2(_0615_),
    .B1(_0706_),
    .Y(_0291_));
 sky130_fd_sc_hd__nand2_1 _1472_ (.A(\tx_fifo.data_out [6]),
    .B(_0771_),
    .Y(_0616_));
 sky130_fd_sc_hd__mux4_2 _1473_ (.A0(\tx_fifo.mem[4] [6]),
    .A1(\tx_fifo.mem[5] [6]),
    .A2(\tx_fifo.mem[6] [6]),
    .A3(\tx_fifo.mem[7] [6]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0617_));
 sky130_fd_sc_hd__mux4_2 _1474_ (.A0(\tx_fifo.mem[0] [6]),
    .A1(\tx_fifo.mem[1] [6]),
    .A2(\tx_fifo.mem[2] [6]),
    .A3(\tx_fifo.mem[3] [6]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0618_));
 sky130_fd_sc_hd__mux4_2 _1475_ (.A0(\tx_fifo.mem[12] [6]),
    .A1(\tx_fifo.mem[13] [6]),
    .A2(\tx_fifo.mem[14] [6]),
    .A3(\tx_fifo.mem[15] [6]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0619_));
 sky130_fd_sc_hd__mux4_2 _1476_ (.A0(\tx_fifo.mem[8] [6]),
    .A1(\tx_fifo.mem[9] [6]),
    .A2(\tx_fifo.mem[10] [6]),
    .A3(\tx_fifo.mem[11] [6]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0620_));
 sky130_fd_sc_hd__mux4_2 _1477_ (.A0(_0618_),
    .A1(_0620_),
    .A2(_0617_),
    .A3(_0619_),
    .S0(\tx_fifo.rd_ptr [3]),
    .S1(\tx_fifo.rd_ptr [2]),
    .X(_0621_));
 sky130_fd_sc_hd__nand2_1 _1478_ (.A(_0000_),
    .B(_0621_),
    .Y(_0622_));
 sky130_fd_sc_hd__a21oi_1 _1479_ (.A1(_0616_),
    .A2(_0622_),
    .B1(_0706_),
    .Y(_0292_));
 sky130_fd_sc_hd__nand2_1 _1480_ (.A(\tx_fifo.data_out [7]),
    .B(_0771_),
    .Y(_0623_));
 sky130_fd_sc_hd__mux4_2 _1481_ (.A0(\tx_fifo.mem[4] [7]),
    .A1(\tx_fifo.mem[5] [7]),
    .A2(\tx_fifo.mem[6] [7]),
    .A3(\tx_fifo.mem[7] [7]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0624_));
 sky130_fd_sc_hd__mux4_2 _1482_ (.A0(\tx_fifo.mem[0] [7]),
    .A1(\tx_fifo.mem[1] [7]),
    .A2(\tx_fifo.mem[2] [7]),
    .A3(\tx_fifo.mem[3] [7]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0625_));
 sky130_fd_sc_hd__mux4_2 _1483_ (.A0(\tx_fifo.mem[12] [7]),
    .A1(\tx_fifo.mem[13] [7]),
    .A2(\tx_fifo.mem[14] [7]),
    .A3(\tx_fifo.mem[15] [7]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0626_));
 sky130_fd_sc_hd__mux4_2 _1484_ (.A0(\tx_fifo.mem[8] [7]),
    .A1(\tx_fifo.mem[9] [7]),
    .A2(\tx_fifo.mem[10] [7]),
    .A3(\tx_fifo.mem[11] [7]),
    .S0(\tx_fifo.rd_ptr [0]),
    .S1(\tx_fifo.rd_ptr [1]),
    .X(_0627_));
 sky130_fd_sc_hd__mux4_2 _1485_ (.A0(_0625_),
    .A1(_0627_),
    .A2(_0624_),
    .A3(_0626_),
    .S0(\tx_fifo.rd_ptr [3]),
    .S1(\tx_fifo.rd_ptr [2]),
    .X(_0628_));
 sky130_fd_sc_hd__nand2_1 _1486_ (.A(_0000_),
    .B(_0628_),
    .Y(_0629_));
 sky130_fd_sc_hd__a21oi_1 _1487_ (.A1(_0623_),
    .A2(_0629_),
    .B1(_0706_),
    .Y(_0293_));
 sky130_fd_sc_hd__and4_1 _1488_ (.A(\tx_fifo.wr_ptr [3]),
    .B(\tx_fifo.wr_ptr [2]),
    .C(_0794_),
    .D(_0796_),
    .X(_0630_));
 sky130_fd_sc_hd__mux2_1 _1489_ (.A0(\tx_fifo.mem[14] [0]),
    .A1(net17),
    .S(_0630_),
    .X(_0294_));
 sky130_fd_sc_hd__mux2_1 _1490_ (.A0(\tx_fifo.mem[14] [1]),
    .A1(net16),
    .S(_0630_),
    .X(_0295_));
 sky130_fd_sc_hd__mux2_1 _1491_ (.A0(\tx_fifo.mem[14] [2]),
    .A1(net13),
    .S(_0630_),
    .X(_0296_));
 sky130_fd_sc_hd__mux2_1 _1492_ (.A0(\tx_fifo.mem[14] [3]),
    .A1(net5),
    .S(_0630_),
    .X(_0297_));
 sky130_fd_sc_hd__mux2_1 _1493_ (.A0(\tx_fifo.mem[14] [4]),
    .A1(net15),
    .S(_0630_),
    .X(_0298_));
 sky130_fd_sc_hd__mux2_1 _1494_ (.A0(\tx_fifo.mem[14] [5]),
    .A1(net7),
    .S(_0630_),
    .X(_0299_));
 sky130_fd_sc_hd__mux2_1 _1495_ (.A0(\tx_fifo.mem[14] [6]),
    .A1(net18),
    .S(_0630_),
    .X(_0300_));
 sky130_fd_sc_hd__mux2_1 _1496_ (.A0(\tx_fifo.mem[14] [7]),
    .A1(net14),
    .S(_0630_),
    .X(_0301_));
 sky130_fd_sc_hd__and4_1 _1497_ (.A(\tx_fifo.wr_ptr [3]),
    .B(\tx_fifo.wr_ptr [2]),
    .C(_0794_),
    .D(_0809_),
    .X(_0631_));
 sky130_fd_sc_hd__mux2_1 _1498_ (.A0(\tx_fifo.mem[13] [0]),
    .A1(net17),
    .S(_0631_),
    .X(_0302_));
 sky130_fd_sc_hd__mux2_1 _1499_ (.A0(\tx_fifo.mem[13] [1]),
    .A1(net16),
    .S(_0631_),
    .X(_0303_));
 sky130_fd_sc_hd__mux2_1 _1500_ (.A0(\tx_fifo.mem[13] [2]),
    .A1(net13),
    .S(_0631_),
    .X(_0304_));
 sky130_fd_sc_hd__mux2_1 _1501_ (.A0(\tx_fifo.mem[13] [3]),
    .A1(net5),
    .S(_0631_),
    .X(_0305_));
 sky130_fd_sc_hd__mux2_1 _1502_ (.A0(\tx_fifo.mem[13] [4]),
    .A1(net15),
    .S(_0631_),
    .X(_0306_));
 sky130_fd_sc_hd__mux2_1 _1503_ (.A0(\tx_fifo.mem[13] [5]),
    .A1(net7),
    .S(_0631_),
    .X(_0307_));
 sky130_fd_sc_hd__mux2_1 _1504_ (.A0(\tx_fifo.mem[13] [6]),
    .A1(net18),
    .S(_0631_),
    .X(_0308_));
 sky130_fd_sc_hd__mux2_1 _1505_ (.A0(\tx_fifo.mem[13] [7]),
    .A1(net14),
    .S(_0631_),
    .X(_0309_));
 sky130_fd_sc_hd__nand4_1 _1506_ (.A(\tx_fifo.wr_ptr [3]),
    .B(\tx_fifo.wr_ptr [2]),
    .C(_0794_),
    .D(_0815_),
    .Y(_0632_));
 sky130_fd_sc_hd__mux2_1 _1507_ (.A0(net17),
    .A1(\tx_fifo.mem[12] [0]),
    .S(_0632_),
    .X(_0310_));
 sky130_fd_sc_hd__mux2_1 _1508_ (.A0(net16),
    .A1(\tx_fifo.mem[12] [1]),
    .S(_0632_),
    .X(_0311_));
 sky130_fd_sc_hd__mux2_1 _1509_ (.A0(net13),
    .A1(\tx_fifo.mem[12] [2]),
    .S(_0632_),
    .X(_0312_));
 sky130_fd_sc_hd__mux2_1 _1510_ (.A0(net5),
    .A1(\tx_fifo.mem[12] [3]),
    .S(_0632_),
    .X(_0313_));
 sky130_fd_sc_hd__mux2_1 _1511_ (.A0(net15),
    .A1(\tx_fifo.mem[12] [4]),
    .S(_0632_),
    .X(_0314_));
 sky130_fd_sc_hd__mux2_1 _1512_ (.A0(net7),
    .A1(\tx_fifo.mem[12] [5]),
    .S(_0632_),
    .X(_0315_));
 sky130_fd_sc_hd__mux2_1 _1513_ (.A0(net18),
    .A1(\tx_fifo.mem[12] [6]),
    .S(_0632_),
    .X(_0316_));
 sky130_fd_sc_hd__mux2_1 _1514_ (.A0(net14),
    .A1(\tx_fifo.mem[12] [7]),
    .S(_0632_),
    .X(_0317_));
 sky130_fd_sc_hd__nand2_1 _1515_ (.A(_0795_),
    .B(_0812_),
    .Y(_0633_));
 sky130_fd_sc_hd__mux2_1 _1516_ (.A0(net17),
    .A1(\tx_fifo.mem[11] [0]),
    .S(_0633_),
    .X(_0318_));
 sky130_fd_sc_hd__mux2_1 _1517_ (.A0(net16),
    .A1(\tx_fifo.mem[11] [1]),
    .S(_0633_),
    .X(_0319_));
 sky130_fd_sc_hd__mux2_1 _1518_ (.A0(net13),
    .A1(\tx_fifo.mem[11] [2]),
    .S(_0633_),
    .X(_0320_));
 sky130_fd_sc_hd__mux2_1 _1519_ (.A0(net5),
    .A1(\tx_fifo.mem[11] [3]),
    .S(_0633_),
    .X(_0321_));
 sky130_fd_sc_hd__mux2_1 _1520_ (.A0(net15),
    .A1(\tx_fifo.mem[11] [4]),
    .S(_0633_),
    .X(_0322_));
 sky130_fd_sc_hd__mux2_1 _1521_ (.A0(net7),
    .A1(\tx_fifo.mem[11] [5]),
    .S(_0633_),
    .X(_0323_));
 sky130_fd_sc_hd__mux2_1 _1522_ (.A0(net18),
    .A1(\tx_fifo.mem[11] [6]),
    .S(_0633_),
    .X(_0324_));
 sky130_fd_sc_hd__mux2_1 _1523_ (.A0(net14),
    .A1(\tx_fifo.mem[11] [7]),
    .S(_0633_),
    .X(_0325_));
 sky130_fd_sc_hd__nor2_1 _1524_ (.A(\receiver.rx_sync2 ),
    .B(_0768_),
    .Y(_0326_));
 sky130_fd_sc_hd__nor2_1 _1525_ (.A(_0709_),
    .B(_0768_),
    .Y(_0327_));
 sky130_fd_sc_hd__nor3_1 _1526_ (.A(\receiver.state [3]),
    .B(\receiver.state [2]),
    .C(\receiver.state [0]),
    .Y(_0634_));
 sky130_fd_sc_hd__a211oi_1 _1527_ (.A1(\receiver.state [3]),
    .A2(_0755_),
    .B1(_0772_),
    .C1(_0634_),
    .Y(_0635_));
 sky130_fd_sc_hd__o21ai_0 _1528_ (.A1(\receiver.rx_sync2 ),
    .A2(_0764_),
    .B1(_0635_),
    .Y(_0636_));
 sky130_fd_sc_hd__nand2_1 _1529_ (.A(\receiver.rx_busy ),
    .B(_0636_),
    .Y(_0637_));
 sky130_fd_sc_hd__or4_1 _1530_ (.A(\receiver.rx_sync2 ),
    .B(\receiver.state [3]),
    .C(\receiver.state [2]),
    .D(_0636_),
    .X(_0638_));
 sky130_fd_sc_hd__a21oi_1 _1531_ (.A1(_0637_),
    .A2(_0638_),
    .B1(_0706_),
    .Y(_0328_));
 sky130_fd_sc_hd__nor2_1 _1532_ (.A(\receiver.state [3]),
    .B(\receiver.state [1]),
    .Y(_0639_));
 sky130_fd_sc_hd__o31ai_1 _1533_ (.A1(\receiver.state [3]),
    .A2(\receiver.state [2]),
    .A3(\receiver.state [1]),
    .B1(net1),
    .Y(_0640_));
 sky130_fd_sc_hd__nor2_1 _1534_ (.A(\receiver.clk_count [0]),
    .B(_0640_),
    .Y(_0329_));
 sky130_fd_sc_hd__nor2_1 _1535_ (.A(\receiver.clk_count [1]),
    .B(\receiver.clk_count [0]),
    .Y(_0641_));
 sky130_fd_sc_hd__nor3_1 _1536_ (.A(_0752_),
    .B(_0640_),
    .C(_0641_),
    .Y(_0330_));
 sky130_fd_sc_hd__o31ai_1 _1537_ (.A1(\receiver.state [3]),
    .A2(\receiver.state [1]),
    .A3(_0772_),
    .B1(net1),
    .Y(_0642_));
 sky130_fd_sc_hd__nor2_1 _1538_ (.A(\receiver.clk_count [2]),
    .B(_0752_),
    .Y(_0643_));
 sky130_fd_sc_hd__nor3_1 _1539_ (.A(_0753_),
    .B(_0642_),
    .C(_0643_),
    .Y(_0331_));
 sky130_fd_sc_hd__nor2_1 _1540_ (.A(_0756_),
    .B(_0639_),
    .Y(_0644_));
 sky130_fd_sc_hd__o22ai_1 _1541_ (.A1(\receiver.clk_count [3]),
    .A2(_0753_),
    .B1(_0772_),
    .B2(_0644_),
    .Y(_0645_));
 sky130_fd_sc_hd__a211oi_1 _1542_ (.A1(\receiver.clk_count [3]),
    .A2(_0753_),
    .B1(_0645_),
    .C1(_0706_),
    .Y(_0332_));
 sky130_fd_sc_hd__o21ai_0 _1543_ (.A1(\receiver.state [2]),
    .A2(_0644_),
    .B1(net1),
    .Y(_0646_));
 sky130_fd_sc_hd__and3_1 _1544_ (.A(\receiver.clk_count [3]),
    .B(\receiver.clk_count [4]),
    .C(_0753_),
    .X(_0647_));
 sky130_fd_sc_hd__a21oi_1 _1545_ (.A1(\receiver.clk_count [3]),
    .A2(_0753_),
    .B1(\receiver.clk_count [4]),
    .Y(_0648_));
 sky130_fd_sc_hd__nor3_1 _1546_ (.A(_0646_),
    .B(_0647_),
    .C(_0648_),
    .Y(_0333_));
 sky130_fd_sc_hd__xnor2_1 _1547_ (.A(\receiver.clk_count [5]),
    .B(_0647_),
    .Y(_0649_));
 sky130_fd_sc_hd__nor2_1 _1548_ (.A(_0642_),
    .B(_0649_),
    .Y(_0334_));
 sky130_fd_sc_hd__and3_1 _1549_ (.A(\receiver.clk_count [5]),
    .B(\receiver.clk_count [6]),
    .C(_0647_),
    .X(_0650_));
 sky130_fd_sc_hd__a21oi_1 _1550_ (.A1(\receiver.clk_count [5]),
    .A2(_0647_),
    .B1(\receiver.clk_count [6]),
    .Y(_0651_));
 sky130_fd_sc_hd__nor3_1 _1551_ (.A(_0646_),
    .B(_0650_),
    .C(_0651_),
    .Y(_0335_));
 sky130_fd_sc_hd__and2_0 _1552_ (.A(\receiver.clk_count [7]),
    .B(_0650_),
    .X(_0652_));
 sky130_fd_sc_hd__nor2_1 _1553_ (.A(\receiver.clk_count [7]),
    .B(_0650_),
    .Y(_0653_));
 sky130_fd_sc_hd__nor3_1 _1554_ (.A(_0640_),
    .B(_0652_),
    .C(_0653_),
    .Y(_0336_));
 sky130_fd_sc_hd__and3_1 _1555_ (.A(\receiver.clk_count [7]),
    .B(\receiver.clk_count [8]),
    .C(_0650_),
    .X(_0654_));
 sky130_fd_sc_hd__nor2_1 _1556_ (.A(\receiver.clk_count [8]),
    .B(_0652_),
    .Y(_0655_));
 sky130_fd_sc_hd__nor3_1 _1557_ (.A(_0640_),
    .B(_0654_),
    .C(_0655_),
    .Y(_0337_));
 sky130_fd_sc_hd__a21oi_1 _1558_ (.A1(\receiver.clk_count [9]),
    .A2(_0654_),
    .B1(_0642_),
    .Y(_0656_));
 sky130_fd_sc_hd__o21a_1 _1559_ (.A1(\receiver.clk_count [9]),
    .A2(_0654_),
    .B1(_0656_),
    .X(_0338_));
 sky130_fd_sc_hd__and3_1 _1560_ (.A(\receiver.clk_count [9]),
    .B(\receiver.clk_count [10]),
    .C(_0654_),
    .X(_0657_));
 sky130_fd_sc_hd__a21oi_1 _1561_ (.A1(\receiver.clk_count [9]),
    .A2(_0654_),
    .B1(\receiver.clk_count [10]),
    .Y(_0658_));
 sky130_fd_sc_hd__nor3_1 _1562_ (.A(_0646_),
    .B(_0657_),
    .C(_0658_),
    .Y(_0339_));
 sky130_fd_sc_hd__nand2_1 _1563_ (.A(\receiver.clk_count [11]),
    .B(_0657_),
    .Y(_0659_));
 sky130_fd_sc_hd__nor2_1 _1564_ (.A(\receiver.clk_count [11]),
    .B(_0657_),
    .Y(_0660_));
 sky130_fd_sc_hd__nor3b_1 _1565_ (.A(_0660_),
    .B(_0642_),
    .C_N(_0659_),
    .Y(_0340_));
 sky130_fd_sc_hd__xor2_1 _1566_ (.A(\receiver.clk_count [12]),
    .B(_0659_),
    .X(_0661_));
 sky130_fd_sc_hd__nor2_1 _1567_ (.A(_0646_),
    .B(_0661_),
    .Y(_0341_));
 sky130_fd_sc_hd__and3_1 _1568_ (.A(\receiver.rx_sync2 ),
    .B(\receiver.state [3]),
    .C(_0756_),
    .X(_0662_));
 sky130_fd_sc_hd__mux2i_1 _1569_ (.A0(\receiver.rx_data [0]),
    .A1(\receiver.shift_reg [0]),
    .S(_0662_),
    .Y(_0663_));
 sky130_fd_sc_hd__nor2_1 _1570_ (.A(_0706_),
    .B(_0663_),
    .Y(_0342_));
 sky130_fd_sc_hd__mux2i_1 _1571_ (.A0(\receiver.rx_data [1]),
    .A1(\receiver.shift_reg [1]),
    .S(_0662_),
    .Y(_0664_));
 sky130_fd_sc_hd__nor2_1 _1572_ (.A(_0706_),
    .B(_0664_),
    .Y(_0343_));
 sky130_fd_sc_hd__mux2i_1 _1573_ (.A0(\receiver.rx_data [2]),
    .A1(\receiver.shift_reg [2]),
    .S(_0662_),
    .Y(_0665_));
 sky130_fd_sc_hd__nor2_1 _1574_ (.A(_0706_),
    .B(_0665_),
    .Y(_0344_));
 sky130_fd_sc_hd__mux2i_1 _1575_ (.A0(\receiver.rx_data [3]),
    .A1(\receiver.shift_reg [3]),
    .S(_0662_),
    .Y(_0666_));
 sky130_fd_sc_hd__nor2_1 _1576_ (.A(_0706_),
    .B(_0666_),
    .Y(_0345_));
 sky130_fd_sc_hd__mux2i_1 _1577_ (.A0(\receiver.rx_data [4]),
    .A1(\receiver.shift_reg [4]),
    .S(_0662_),
    .Y(_0667_));
 sky130_fd_sc_hd__nor2_1 _1578_ (.A(_0706_),
    .B(_0667_),
    .Y(_0346_));
 sky130_fd_sc_hd__mux2i_1 _1579_ (.A0(\receiver.rx_data [5]),
    .A1(\receiver.shift_reg [5]),
    .S(_0662_),
    .Y(_0668_));
 sky130_fd_sc_hd__nor2_1 _1580_ (.A(_0706_),
    .B(_0668_),
    .Y(_0347_));
 sky130_fd_sc_hd__mux2i_1 _1581_ (.A0(\receiver.rx_data [6]),
    .A1(\receiver.shift_reg [6]),
    .S(_0662_),
    .Y(_0669_));
 sky130_fd_sc_hd__nor2_1 _1582_ (.A(_0706_),
    .B(_0669_),
    .Y(_0348_));
 sky130_fd_sc_hd__mux2i_1 _1583_ (.A0(\receiver.rx_data [7]),
    .A1(\receiver.shift_reg [7]),
    .S(_0662_),
    .Y(_0670_));
 sky130_fd_sc_hd__nor2_1 _1584_ (.A(_0706_),
    .B(_0670_),
    .Y(_0349_));
 sky130_fd_sc_hd__nand2_1 _1585_ (.A(\receiver.state [1]),
    .B(_0755_),
    .Y(_0671_));
 sky130_fd_sc_hd__and2_0 _1586_ (.A(_0634_),
    .B(_0671_),
    .X(_0672_));
 sky130_fd_sc_hd__nand2_1 _1587_ (.A(_0634_),
    .B(_0671_),
    .Y(_0673_));
 sky130_fd_sc_hd__nor2_1 _1588_ (.A(\receiver.bit_index [1]),
    .B(\receiver.bit_index [0]),
    .Y(_0674_));
 sky130_fd_sc_hd__nor4_1 _1589_ (.A(\receiver.bit_index [2]),
    .B(\receiver.bit_index [1]),
    .C(\receiver.bit_index [0]),
    .D(_0673_),
    .Y(_0675_));
 sky130_fd_sc_hd__mux2i_1 _1590_ (.A0(\receiver.shift_reg [0]),
    .A1(\receiver.rx_sync2 ),
    .S(_0675_),
    .Y(_0676_));
 sky130_fd_sc_hd__nor2_1 _1591_ (.A(_0706_),
    .B(_0676_),
    .Y(_0350_));
 sky130_fd_sc_hd__xor2_1 _1592_ (.A(\receiver.bit_index [2]),
    .B(_0674_),
    .X(_0677_));
 sky130_fd_sc_hd__o41ai_1 _1593_ (.A1(\receiver.bit_index [2]),
    .A2(\receiver.bit_index [1]),
    .A3(_0704_),
    .A4(_0673_),
    .B1(\receiver.shift_reg [1]),
    .Y(_0678_));
 sky130_fd_sc_hd__or3_1 _1594_ (.A(\receiver.bit_index [1]),
    .B(_0704_),
    .C(_0709_),
    .X(_0679_));
 sky130_fd_sc_hd__or3_1 _1595_ (.A(_0673_),
    .B(_0677_),
    .C(_0679_),
    .X(_0680_));
 sky130_fd_sc_hd__a21oi_1 _1596_ (.A1(_0678_),
    .A2(_0680_),
    .B1(_0706_),
    .Y(_0351_));
 sky130_fd_sc_hd__nor4b_1 _1597_ (.A(\receiver.bit_index [2]),
    .B(\receiver.bit_index [0]),
    .C(_0673_),
    .D_N(\receiver.bit_index [1]),
    .Y(_0681_));
 sky130_fd_sc_hd__o21ai_0 _1598_ (.A1(\receiver.shift_reg [2]),
    .A2(_0681_),
    .B1(net4),
    .Y(_0682_));
 sky130_fd_sc_hd__a21oi_1 _1599_ (.A1(_0709_),
    .A2(_0681_),
    .B1(_0682_),
    .Y(_0352_));
 sky130_fd_sc_hd__o31ai_1 _1600_ (.A1(_0757_),
    .A2(_0673_),
    .A3(_0677_),
    .B1(\receiver.shift_reg [3]),
    .Y(_0683_));
 sky130_fd_sc_hd__nand3_1 _1601_ (.A(\receiver.bit_index [1]),
    .B(\receiver.bit_index [0]),
    .C(\receiver.rx_sync2 ),
    .Y(_0684_));
 sky130_fd_sc_hd__or3_1 _1602_ (.A(_0673_),
    .B(_0677_),
    .C(_0684_),
    .X(_0685_));
 sky130_fd_sc_hd__a21oi_1 _1603_ (.A1(_0683_),
    .A2(_0685_),
    .B1(_0706_),
    .Y(_0353_));
 sky130_fd_sc_hd__nand3_1 _1604_ (.A(\receiver.bit_index [2]),
    .B(_0672_),
    .C(_0674_),
    .Y(_0686_));
 sky130_fd_sc_hd__mux2i_1 _1605_ (.A0(\receiver.rx_sync2 ),
    .A1(\receiver.shift_reg [4]),
    .S(_0686_),
    .Y(_0687_));
 sky130_fd_sc_hd__nor2_1 _1606_ (.A(_0706_),
    .B(_0687_),
    .Y(_0354_));
 sky130_fd_sc_hd__nand2_1 _1607_ (.A(_0672_),
    .B(_0677_),
    .Y(_0688_));
 sky130_fd_sc_hd__o31ai_1 _1608_ (.A1(\receiver.bit_index [1]),
    .A2(_0704_),
    .A3(_0688_),
    .B1(\receiver.shift_reg [5]),
    .Y(_0689_));
 sky130_fd_sc_hd__lpflow_inputiso1p_1 _1609_ (.A(_0679_),
    .SLEEP(_0688_),
    .X(_0690_));
 sky130_fd_sc_hd__a21oi_1 _1610_ (.A1(_0689_),
    .A2(_0690_),
    .B1(_0706_),
    .Y(_0355_));
 sky130_fd_sc_hd__nand4_1 _1611_ (.A(\receiver.bit_index [2]),
    .B(\receiver.bit_index [1]),
    .C(_0704_),
    .D(_0672_),
    .Y(_0691_));
 sky130_fd_sc_hd__mux2i_1 _1612_ (.A0(\receiver.rx_sync2 ),
    .A1(\receiver.shift_reg [6]),
    .S(_0691_),
    .Y(_0692_));
 sky130_fd_sc_hd__nor2_1 _1613_ (.A(_0706_),
    .B(_0692_),
    .Y(_0356_));
 sky130_fd_sc_hd__o21ai_0 _1614_ (.A1(_0758_),
    .A2(_0673_),
    .B1(\receiver.shift_reg [7]),
    .Y(_0693_));
 sky130_fd_sc_hd__o21a_1 _1615_ (.A1(_0684_),
    .A2(_0688_),
    .B1(_0693_),
    .X(_0694_));
 sky130_fd_sc_hd__nor2_1 _1616_ (.A(_0706_),
    .B(_0694_),
    .Y(_0357_));
 sky130_fd_sc_hd__o21ai_0 _1617_ (.A1(\receiver.state [1]),
    .A2(\receiver.state [0]),
    .B1(_0671_),
    .Y(_0695_));
 sky130_fd_sc_hd__clkinv_1 _1618_ (.A(_0695_),
    .Y(_0696_));
 sky130_fd_sc_hd__a21oi_1 _1619_ (.A1(\receiver.state [1]),
    .A2(_0756_),
    .B1(\receiver.bit_index [0]),
    .Y(_0697_));
 sky130_fd_sc_hd__a211oi_1 _1620_ (.A1(\receiver.bit_index [0]),
    .A2(_0696_),
    .B1(_0697_),
    .C1(_0706_),
    .Y(_0358_));
 sky130_fd_sc_hd__nor4bb_1 _1621_ (.A(_0674_),
    .B(_0755_),
    .C_N(\receiver.state [1]),
    .D_N(_0757_),
    .Y(_0698_));
 sky130_fd_sc_hd__a21oi_1 _1622_ (.A1(\receiver.bit_index [1]),
    .A2(_0695_),
    .B1(_0698_),
    .Y(_0699_));
 sky130_fd_sc_hd__nor2_1 _1623_ (.A(_0706_),
    .B(_0699_),
    .Y(_0359_));
 sky130_fd_sc_hd__a31oi_1 _1624_ (.A1(\receiver.bit_index [1]),
    .A2(\receiver.bit_index [0]),
    .A3(_0696_),
    .B1(\receiver.bit_index [2]),
    .Y(_0700_));
 sky130_fd_sc_hd__a21oi_1 _1625_ (.A1(\receiver.state [1]),
    .A2(_0758_),
    .B1(_0695_),
    .Y(_0701_));
 sky130_fd_sc_hd__nor3_1 _1626_ (.A(_0706_),
    .B(_0700_),
    .C(_0701_),
    .Y(_0360_));
 sky130_fd_sc_hd__nand3_1 _1627_ (.A(_0786_),
    .B(_0790_),
    .C(_0798_),
    .Y(_0702_));
 sky130_fd_sc_hd__mux2_1 _1628_ (.A0(\receiver.rx_data [0]),
    .A1(\rx_fifo.mem[9] [0]),
    .S(_0702_),
    .X(_0361_));
 sky130_fd_sc_hd__mux2_1 _1629_ (.A0(\receiver.rx_data [1]),
    .A1(\rx_fifo.mem[9] [1]),
    .S(_0702_),
    .X(_0362_));
 sky130_fd_sc_hd__mux2_1 _1630_ (.A0(\receiver.rx_data [2]),
    .A1(\rx_fifo.mem[9] [2]),
    .S(_0702_),
    .X(_0363_));
 sky130_fd_sc_hd__mux2_1 _1631_ (.A0(\receiver.rx_data [3]),
    .A1(\rx_fifo.mem[9] [3]),
    .S(_0702_),
    .X(_0364_));
 sky130_fd_sc_hd__mux2_1 _1632_ (.A0(\receiver.rx_data [4]),
    .A1(\rx_fifo.mem[9] [4]),
    .S(_0702_),
    .X(_0365_));
 sky130_fd_sc_hd__mux2_1 _1633_ (.A0(\receiver.rx_data [5]),
    .A1(\rx_fifo.mem[9] [5]),
    .S(_0702_),
    .X(_0366_));
 sky130_fd_sc_hd__mux2_1 _1634_ (.A0(\receiver.rx_data [6]),
    .A1(\rx_fifo.mem[9] [6]),
    .S(_0702_),
    .X(_0367_));
 sky130_fd_sc_hd__mux2_1 _1635_ (.A0(\receiver.rx_data [7]),
    .A1(\rx_fifo.mem[9] [7]),
    .S(_0702_),
    .X(_0368_));
 sky130_fd_sc_hd__nand3_1 _1636_ (.A(\tx_fifo.wr_ptr [3]),
    .B(\tx_fifo.wr_ptr [2]),
    .C(_0812_),
    .Y(_0703_));
 sky130_fd_sc_hd__mux2_1 _1637_ (.A0(net17),
    .A1(\tx_fifo.mem[15] [0]),
    .S(_0703_),
    .X(_0369_));
 sky130_fd_sc_hd__mux2_1 _1638_ (.A0(net16),
    .A1(\tx_fifo.mem[15] [1]),
    .S(_0703_),
    .X(_0370_));
 sky130_fd_sc_hd__mux2_1 _1639_ (.A0(net13),
    .A1(\tx_fifo.mem[15] [2]),
    .S(_0703_),
    .X(_0371_));
 sky130_fd_sc_hd__mux2_1 _1640_ (.A0(net5),
    .A1(\tx_fifo.mem[15] [3]),
    .S(_0703_),
    .X(_0372_));
 sky130_fd_sc_hd__mux2_1 _1641_ (.A0(net15),
    .A1(\tx_fifo.mem[15] [4]),
    .S(_0703_),
    .X(_0373_));
 sky130_fd_sc_hd__mux2_1 _1642_ (.A0(net7),
    .A1(\tx_fifo.mem[15] [5]),
    .S(_0703_),
    .X(_0374_));
 sky130_fd_sc_hd__mux2_1 _1643_ (.A0(net18),
    .A1(\tx_fifo.mem[15] [6]),
    .S(_0703_),
    .X(_0375_));
 sky130_fd_sc_hd__mux2_1 _1644_ (.A0(net14),
    .A1(\tx_fifo.mem[15] [7]),
    .S(_0703_),
    .X(_0376_));
 sky130_fd_sc_hd__nand2b_1 _1645_ (.A_N(uart_rxd),
    .B(net1),
    .Y(_0377_));
 sky130_fd_sc_hd__dfxtp_1 _1646_ (.D(_0011_),
    .Q(\rx_fifo.mem[11] [0]),
    .CLK(clknet_leaf_73_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1647_ (.D(_0012_),
    .Q(\rx_fifo.mem[11] [1]),
    .CLK(clknet_leaf_69_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1648_ (.D(_0013_),
    .Q(\rx_fifo.mem[11] [2]),
    .CLK(clknet_leaf_76_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1649_ (.D(_0014_),
    .Q(\rx_fifo.mem[11] [3]),
    .CLK(clknet_leaf_70_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1650_ (.D(_0015_),
    .Q(\rx_fifo.mem[11] [4]),
    .CLK(clknet_leaf_68_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1651_ (.D(_0016_),
    .Q(\rx_fifo.mem[11] [5]),
    .CLK(clknet_leaf_74_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1652_ (.D(_0017_),
    .Q(\rx_fifo.mem[11] [6]),
    .CLK(clknet_leaf_77_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1653_ (.D(_0018_),
    .Q(\rx_fifo.mem[11] [7]),
    .CLK(clknet_leaf_75_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1654_ (.D(_0019_),
    .Q(\tx_fifo.mem[10] [0]),
    .CLK(clknet_leaf_6_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1655_ (.D(_0020_),
    .Q(\tx_fifo.mem[10] [1]),
    .CLK(clknet_leaf_7_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1656_ (.D(_0021_),
    .Q(\tx_fifo.mem[10] [2]),
    .CLK(clknet_leaf_24_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1657_ (.D(_0022_),
    .Q(\tx_fifo.mem[10] [3]),
    .CLK(clknet_leaf_29_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1658_ (.D(_0023_),
    .Q(\tx_fifo.mem[10] [4]),
    .CLK(clknet_leaf_25_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1659_ (.D(_0024_),
    .Q(\tx_fifo.mem[10] [5]),
    .CLK(clknet_leaf_24_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1660_ (.D(_0025_),
    .Q(\tx_fifo.mem[10] [6]),
    .CLK(clknet_leaf_30_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1661_ (.D(_0026_),
    .Q(\tx_fifo.mem[10] [7]),
    .CLK(clknet_leaf_26_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1662_ (.D(_0027_),
    .Q(\rx_fifo.mem[1] [0]),
    .CLK(clknet_leaf_66_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1663_ (.D(_0028_),
    .Q(\rx_fifo.mem[1] [1]),
    .CLK(clknet_leaf_66_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1664_ (.D(_0029_),
    .Q(\rx_fifo.mem[1] [2]),
    .CLK(clknet_leaf_63_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1665_ (.D(_0030_),
    .Q(\rx_fifo.mem[1] [3]),
    .CLK(clknet_leaf_66_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1666_ (.D(_0031_),
    .Q(\rx_fifo.mem[1] [4]),
    .CLK(clknet_leaf_51_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1667_ (.D(_0032_),
    .Q(\rx_fifo.mem[1] [5]),
    .CLK(clknet_leaf_63_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1668_ (.D(_0033_),
    .Q(\rx_fifo.mem[1] [6]),
    .CLK(clknet_leaf_60_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1669_ (.D(_0034_),
    .Q(\rx_fifo.mem[1] [7]),
    .CLK(clknet_leaf_61_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1670_ (.D(_0035_),
    .Q(\rx_fifo.mem[12] [0]),
    .CLK(clknet_leaf_78_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1671_ (.D(_0036_),
    .Q(\rx_fifo.mem[12] [1]),
    .CLK(clknet_leaf_70_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1672_ (.D(_0037_),
    .Q(\rx_fifo.mem[12] [2]),
    .CLK(clknet_leaf_80_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1673_ (.D(_0038_),
    .Q(\rx_fifo.mem[12] [3]),
    .CLK(clknet_leaf_72_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1674_ (.D(_0039_),
    .Q(\rx_fifo.mem[12] [4]),
    .CLK(clknet_leaf_5_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1675_ (.D(_0040_),
    .Q(\rx_fifo.mem[12] [5]),
    .CLK(clknet_leaf_72_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1676_ (.D(_0041_),
    .Q(\rx_fifo.mem[12] [6]),
    .CLK(clknet_leaf_79_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1677_ (.D(_0042_),
    .Q(\rx_fifo.mem[12] [7]),
    .CLK(clknet_leaf_76_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1678_ (.D(_0009_),
    .Q(tx_state[0]),
    .CLK(clknet_leaf_50_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1679_ (.D(_0010_),
    .Q(tx_state[1]),
    .CLK(clknet_leaf_49_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1680_ (.D(_0000_),
    .Q(tx_state[2]),
    .CLK(clknet_leaf_49_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1681_ (.D(_0001_),
    .Q(\receiver.state [0]),
    .CLK(clknet_leaf_52_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1682_ (.D(_0002_),
    .Q(\receiver.state [1]),
    .CLK(clknet_leaf_54_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1683_ (.D(_0003_),
    .Q(\receiver.state [2]),
    .CLK(clknet_leaf_54_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1684_ (.D(_0004_),
    .Q(\receiver.state [3]),
    .CLK(clknet_leaf_57_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1685_ (.D(_0043_),
    .Q(tx_start),
    .CLK(clknet_leaf_48_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1686_ (.D(_0044_),
    .Q(\rx_fifo.mem[15] [0]),
    .CLK(clknet_leaf_85_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1687_ (.D(_0045_),
    .Q(\rx_fifo.mem[15] [1]),
    .CLK(clknet_leaf_3_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1688_ (.D(_0046_),
    .Q(\rx_fifo.mem[15] [2]),
    .CLK(clknet_leaf_80_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1689_ (.D(_0047_),
    .Q(\rx_fifo.mem[15] [3]),
    .CLK(clknet_leaf_71_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1690_ (.D(_0048_),
    .Q(\rx_fifo.mem[15] [4]),
    .CLK(clknet_leaf_5_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1691_ (.D(_0049_),
    .Q(\rx_fifo.mem[15] [5]),
    .CLK(clknet_leaf_78_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1692_ (.D(_0050_),
    .Q(\rx_fifo.mem[15] [6]),
    .CLK(clknet_leaf_79_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1693_ (.D(_0051_),
    .Q(\rx_fifo.mem[15] [7]),
    .CLK(clknet_leaf_77_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1694_ (.D(net25),
    .Q(\apb_interface.rx_pending ),
    .CLK(clknet_leaf_0_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1695_ (.D(_0053_),
    .Q(\apb_interface.control_reg [0]),
    .CLK(clknet_leaf_1_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1696_ (.D(_0054_),
    .Q(\apb_interface.control_reg [1]),
    .CLK(clknet_leaf_0_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1697_ (.D(_0055_),
    .Q(\tx_fifo.mem[1] [0]),
    .CLK(clknet_leaf_33_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1698_ (.D(_0056_),
    .Q(\tx_fifo.mem[1] [1]),
    .CLK(clknet_leaf_7_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1699_ (.D(_0057_),
    .Q(\tx_fifo.mem[1] [2]),
    .CLK(clknet_leaf_41_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1700_ (.D(_0058_),
    .Q(\tx_fifo.mem[1] [3]),
    .CLK(clknet_leaf_38_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1701_ (.D(_0059_),
    .Q(\tx_fifo.mem[1] [4]),
    .CLK(clknet_leaf_40_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1702_ (.D(_0060_),
    .Q(\tx_fifo.mem[1] [5]),
    .CLK(clknet_leaf_39_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1703_ (.D(_0061_),
    .Q(\tx_fifo.mem[1] [6]),
    .CLK(clknet_leaf_35_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1704_ (.D(_0062_),
    .Q(\tx_fifo.mem[1] [7]),
    .CLK(clknet_leaf_40_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1705_ (.D(_0063_),
    .Q(\tx_fifo.mem[2] [0]),
    .CLK(clknet_leaf_34_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1706_ (.D(_0064_),
    .Q(\tx_fifo.mem[2] [1]),
    .CLK(clknet_leaf_30_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1707_ (.D(_0065_),
    .Q(\tx_fifo.mem[2] [2]),
    .CLK(clknet_leaf_39_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1708_ (.D(_0066_),
    .Q(\tx_fifo.mem[2] [3]),
    .CLK(clknet_leaf_38_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1709_ (.D(_0067_),
    .Q(\tx_fifo.mem[2] [4]),
    .CLK(clknet_leaf_27_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1710_ (.D(_0068_),
    .Q(\tx_fifo.mem[2] [5]),
    .CLK(clknet_leaf_28_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1711_ (.D(_0069_),
    .Q(\tx_fifo.mem[2] [6]),
    .CLK(clknet_leaf_35_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1712_ (.D(_0070_),
    .Q(\tx_fifo.mem[2] [7]),
    .CLK(clknet_leaf_39_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1713_ (.D(_0071_),
    .Q(\tx_fifo.mem[3] [0]),
    .CLK(clknet_leaf_34_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1714_ (.D(_0072_),
    .Q(\tx_fifo.mem[3] [1]),
    .CLK(clknet_leaf_30_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1715_ (.D(_0073_),
    .Q(\tx_fifo.mem[3] [2]),
    .CLK(clknet_leaf_39_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1716_ (.D(_0074_),
    .Q(\tx_fifo.mem[3] [3]),
    .CLK(clknet_leaf_35_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1717_ (.D(_0075_),
    .Q(\tx_fifo.mem[3] [4]),
    .CLK(clknet_leaf_40_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1718_ (.D(_0076_),
    .Q(\tx_fifo.mem[3] [5]),
    .CLK(clknet_leaf_28_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1719_ (.D(_0077_),
    .Q(\tx_fifo.mem[3] [6]),
    .CLK(clknet_leaf_34_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1720_ (.D(_0078_),
    .Q(\tx_fifo.mem[3] [7]),
    .CLK(clknet_leaf_40_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1721_ (.D(_0079_),
    .Q(\tx_fifo.mem[4] [0]),
    .CLK(clknet_leaf_14_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1722_ (.D(_0080_),
    .Q(\tx_fifo.mem[4] [1]),
    .CLK(clknet_leaf_12_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1723_ (.D(_0081_),
    .Q(\tx_fifo.mem[4] [2]),
    .CLK(clknet_leaf_18_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1724_ (.D(net6),
    .Q(\tx_fifo.mem[4] [3]),
    .CLK(clknet_leaf_16_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1725_ (.D(_0083_),
    .Q(\tx_fifo.mem[4] [4]),
    .CLK(clknet_leaf_20_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1726_ (.D(net8),
    .Q(\tx_fifo.mem[4] [5]),
    .CLK(clknet_leaf_16_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1727_ (.D(_0085_),
    .Q(\tx_fifo.mem[4] [6]),
    .CLK(clknet_leaf_14_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1728_ (.D(_0086_),
    .Q(\tx_fifo.mem[4] [7]),
    .CLK(clknet_leaf_19_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1729_ (.D(_0087_),
    .Q(\tx_fifo.mem[5] [0]),
    .CLK(clknet_leaf_14_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1730_ (.D(_0088_),
    .Q(\tx_fifo.mem[5] [1]),
    .CLK(clknet_leaf_12_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1731_ (.D(_0089_),
    .Q(\tx_fifo.mem[5] [2]),
    .CLK(clknet_leaf_18_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1732_ (.D(_0090_),
    .Q(\tx_fifo.mem[5] [3]),
    .CLK(clknet_leaf_16_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1733_ (.D(_0091_),
    .Q(\tx_fifo.mem[5] [4]),
    .CLK(clknet_leaf_20_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1734_ (.D(_0092_),
    .Q(\tx_fifo.mem[5] [5]),
    .CLK(clknet_leaf_18_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1735_ (.D(_0093_),
    .Q(\tx_fifo.mem[5] [6]),
    .CLK(clknet_leaf_13_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1736_ (.D(_0094_),
    .Q(\tx_fifo.mem[5] [7]),
    .CLK(clknet_leaf_19_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1737_ (.D(_0095_),
    .Q(\tx_fifo.mem[6] [0]),
    .CLK(clknet_leaf_12_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1738_ (.D(_0096_),
    .Q(\tx_fifo.mem[6] [1]),
    .CLK(clknet_leaf_13_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1739_ (.D(_0097_),
    .Q(\tx_fifo.mem[6] [2]),
    .CLK(clknet_leaf_18_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1740_ (.D(_0098_),
    .Q(\tx_fifo.mem[6] [3]),
    .CLK(clknet_leaf_17_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1741_ (.D(_0099_),
    .Q(\tx_fifo.mem[6] [4]),
    .CLK(clknet_leaf_20_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1742_ (.D(_0100_),
    .Q(\tx_fifo.mem[6] [5]),
    .CLK(clknet_leaf_17_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1743_ (.D(_0101_),
    .Q(\tx_fifo.mem[6] [6]),
    .CLK(clknet_leaf_13_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1744_ (.D(_0102_),
    .Q(\tx_fifo.mem[6] [7]),
    .CLK(clknet_leaf_19_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1745_ (.D(_0103_),
    .Q(\tx_fifo.mem[7] [0]),
    .CLK(clknet_leaf_12_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1746_ (.D(_0104_),
    .Q(\tx_fifo.mem[7] [1]),
    .CLK(clknet_leaf_11_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1747_ (.D(_0105_),
    .Q(\tx_fifo.mem[7] [2]),
    .CLK(clknet_leaf_18_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1748_ (.D(_0106_),
    .Q(\tx_fifo.mem[7] [3]),
    .CLK(clknet_leaf_17_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1749_ (.D(_0107_),
    .Q(\tx_fifo.mem[7] [4]),
    .CLK(clknet_leaf_20_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1750_ (.D(_0108_),
    .Q(\tx_fifo.mem[7] [5]),
    .CLK(clknet_leaf_17_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1751_ (.D(_0109_),
    .Q(\tx_fifo.mem[7] [6]),
    .CLK(clknet_leaf_13_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1752_ (.D(_0110_),
    .Q(\tx_fifo.mem[7] [7]),
    .CLK(clknet_leaf_19_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1753_ (.D(_0111_),
    .Q(\tx_fifo.mem[8] [0]),
    .CLK(clknet_leaf_33_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1754_ (.D(_0112_),
    .Q(\tx_fifo.mem[8] [1]),
    .CLK(clknet_leaf_6_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1755_ (.D(_0113_),
    .Q(\tx_fifo.mem[8] [2]),
    .CLK(clknet_leaf_27_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1756_ (.D(_0114_),
    .Q(\tx_fifo.mem[8] [3]),
    .CLK(clknet_leaf_31_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1757_ (.D(_0115_),
    .Q(\tx_fifo.mem[8] [4]),
    .CLK(clknet_leaf_26_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1758_ (.D(_0116_),
    .Q(\tx_fifo.mem[8] [5]),
    .CLK(clknet_leaf_28_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1759_ (.D(_0117_),
    .Q(\tx_fifo.mem[8] [6]),
    .CLK(clknet_leaf_31_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1760_ (.D(_0118_),
    .Q(\tx_fifo.mem[8] [7]),
    .CLK(clknet_leaf_27_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1761_ (.D(_0119_),
    .Q(\rx_fifo.mem[10] [0]),
    .CLK(clknet_leaf_72_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1762_ (.D(_0120_),
    .Q(\rx_fifo.mem[10] [1]),
    .CLK(clknet_leaf_70_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1763_ (.D(_0121_),
    .Q(\rx_fifo.mem[10] [2]),
    .CLK(clknet_leaf_76_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1764_ (.D(_0122_),
    .Q(\rx_fifo.mem[10] [3]),
    .CLK(clknet_leaf_70_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1765_ (.D(_0123_),
    .Q(\rx_fifo.mem[10] [4]),
    .CLK(clknet_leaf_68_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1766_ (.D(_0124_),
    .Q(\rx_fifo.mem[10] [5]),
    .CLK(clknet_leaf_74_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1767_ (.D(_0125_),
    .Q(\rx_fifo.mem[10] [6]),
    .CLK(clknet_leaf_76_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1768_ (.D(_0126_),
    .Q(\rx_fifo.mem[10] [7]),
    .CLK(clknet_leaf_75_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1769_ (.D(_0127_),
    .Q(\tx_fifo.rd_ptr [0]),
    .CLK(clknet_leaf_49_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1770_ (.D(_0128_),
    .Q(\tx_fifo.rd_ptr [1]),
    .CLK(clknet_leaf_33_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1771_ (.D(_0129_),
    .Q(\tx_fifo.rd_ptr [2]),
    .CLK(clknet_leaf_32_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1772_ (.D(_0130_),
    .Q(\tx_fifo.rd_ptr [3]),
    .CLK(clknet_leaf_32_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1773_ (.D(_0131_),
    .Q(\tx_fifo.wr_ptr [0]),
    .CLK(clknet_leaf_8_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1774_ (.D(_0132_),
    .Q(\tx_fifo.wr_ptr [1]),
    .CLK(clknet_leaf_8_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1775_ (.D(_0133_),
    .Q(\tx_fifo.wr_ptr [2]),
    .CLK(clknet_leaf_10_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1776_ (.D(_0134_),
    .Q(\tx_fifo.wr_ptr [3]),
    .CLK(clknet_leaf_12_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1777_ (.D(_0135_),
    .Q(\tx_fifo.count [0]),
    .CLK(clknet_leaf_8_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1778_ (.D(_0136_),
    .Q(\tx_fifo.count [1]),
    .CLK(clknet_leaf_1_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1779_ (.D(_0137_),
    .Q(\tx_fifo.count [2]),
    .CLK(clknet_leaf_10_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1780_ (.D(_0138_),
    .Q(\tx_fifo.count [3]),
    .CLK(clknet_leaf_10_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1781_ (.D(_0139_),
    .Q(\tx_fifo.count [4]),
    .CLK(clknet_leaf_11_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1782_ (.D(_0140_),
    .Q(\rx_fifo.mem[5] [0]),
    .CLK(clknet_leaf_84_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1783_ (.D(_0141_),
    .Q(\rx_fifo.mem[5] [1]),
    .CLK(clknet_leaf_3_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1784_ (.D(_0142_),
    .Q(\rx_fifo.mem[5] [2]),
    .CLK(clknet_leaf_82_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1785_ (.D(_0143_),
    .Q(\rx_fifo.mem[5] [3]),
    .CLK(clknet_leaf_71_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1786_ (.D(_0144_),
    .Q(\rx_fifo.mem[5] [4]),
    .CLK(clknet_leaf_4_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1787_ (.D(_0145_),
    .Q(\rx_fifo.mem[5] [5]),
    .CLK(clknet_leaf_85_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1788_ (.D(_0146_),
    .Q(\rx_fifo.mem[5] [6]),
    .CLK(clknet_leaf_83_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1789_ (.D(_0147_),
    .Q(\rx_fifo.mem[5] [7]),
    .CLK(clknet_leaf_81_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1790_ (.D(_0148_),
    .Q(\rx_fifo.mem[4] [0]),
    .CLK(clknet_leaf_84_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1791_ (.D(_0149_),
    .Q(\rx_fifo.mem[4] [1]),
    .CLK(clknet_leaf_2_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1792_ (.D(_0150_),
    .Q(\rx_fifo.mem[4] [2]),
    .CLK(clknet_leaf_82_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1793_ (.D(_0151_),
    .Q(\rx_fifo.mem[4] [3]),
    .CLK(clknet_leaf_71_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1794_ (.D(_0152_),
    .Q(\rx_fifo.mem[4] [4]),
    .CLK(clknet_leaf_4_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1795_ (.D(_0153_),
    .Q(\rx_fifo.mem[4] [5]),
    .CLK(clknet_leaf_79_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1796_ (.D(_0154_),
    .Q(\rx_fifo.mem[4] [6]),
    .CLK(clknet_leaf_83_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1797_ (.D(_0155_),
    .Q(\rx_fifo.mem[4] [7]),
    .CLK(clknet_leaf_81_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1798_ (.D(_0156_),
    .Q(\rx_fifo.mem[0] [0]),
    .CLK(clknet_leaf_64_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1799_ (.D(_0157_),
    .Q(\rx_fifo.mem[0] [1]),
    .CLK(clknet_leaf_53_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1800_ (.D(_0158_),
    .Q(\rx_fifo.mem[0] [2]),
    .CLK(clknet_leaf_62_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1801_ (.D(_0159_),
    .Q(\rx_fifo.mem[0] [3]),
    .CLK(clknet_leaf_66_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1802_ (.D(_0160_),
    .Q(\rx_fifo.mem[0] [4]),
    .CLK(clknet_leaf_51_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1803_ (.D(_0161_),
    .Q(\rx_fifo.mem[0] [5]),
    .CLK(clknet_leaf_64_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1804_ (.D(_0162_),
    .Q(\rx_fifo.mem[0] [6]),
    .CLK(clknet_leaf_60_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1805_ (.D(_0163_),
    .Q(\rx_fifo.mem[0] [7]),
    .CLK(clknet_leaf_61_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1806_ (.D(_0164_),
    .Q(\tx_fifo.mem[0] [0]),
    .CLK(clknet_leaf_34_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1807_ (.D(_0165_),
    .Q(\tx_fifo.mem[0] [1]),
    .CLK(clknet_leaf_32_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1808_ (.D(_0166_),
    .Q(\tx_fifo.mem[0] [2]),
    .CLK(clknet_leaf_41_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1809_ (.D(_0167_),
    .Q(\tx_fifo.mem[0] [3]),
    .CLK(clknet_leaf_38_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1810_ (.D(_0168_),
    .Q(\tx_fifo.mem[0] [4]),
    .CLK(clknet_leaf_39_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1811_ (.D(_0169_),
    .Q(\tx_fifo.mem[0] [5]),
    .CLK(clknet_leaf_38_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1812_ (.D(_0170_),
    .Q(\tx_fifo.mem[0] [6]),
    .CLK(clknet_leaf_35_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1813_ (.D(_0171_),
    .Q(\tx_fifo.mem[0] [7]),
    .CLK(clknet_leaf_41_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1814_ (.D(_0172_),
    .Q(\rx_fifo.rd_ptr [0]),
    .CLK(clknet_leaf_87_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1815_ (.D(_0173_),
    .Q(\rx_fifo.rd_ptr [1]),
    .CLK(clknet_leaf_1_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1816_ (.D(_0174_),
    .Q(\rx_fifo.rd_ptr [2]),
    .CLK(clknet_leaf_1_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1817_ (.D(_0175_),
    .Q(\rx_fifo.rd_ptr [3]),
    .CLK(clknet_leaf_2_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1818_ (.D(_0176_),
    .Q(\rx_fifo.wr_ptr [0]),
    .CLK(clknet_leaf_50_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1819_ (.D(_0177_),
    .Q(\rx_fifo.wr_ptr [1]),
    .CLK(clknet_leaf_50_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1820_ (.D(_0178_),
    .Q(\rx_fifo.wr_ptr [2]),
    .CLK(clknet_leaf_6_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1821_ (.D(_0179_),
    .Q(\rx_fifo.wr_ptr [3]),
    .CLK(clknet_leaf_6_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1822_ (.D(_0180_),
    .Q(\rx_fifo.count [0]),
    .CLK(clknet_leaf_87_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1823_ (.D(_0181_),
    .Q(\rx_fifo.count [1]),
    .CLK(clknet_leaf_87_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1824_ (.D(_0182_),
    .Q(\rx_fifo.count [2]),
    .CLK(clknet_leaf_87_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1825_ (.D(_0183_),
    .Q(\rx_fifo.count [3]),
    .CLK(clknet_leaf_88_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1826_ (.D(_0184_),
    .Q(\rx_fifo.count [4]),
    .CLK(clknet_leaf_0_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1827_ (.D(_0185_),
    .Q(\receiver.rx_sync2 ),
    .CLK(clknet_leaf_51_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1828_ (.D(_0186_),
    .Q(\tx_fifo.mem[9] [0]),
    .CLK(clknet_leaf_33_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1829_ (.D(_0187_),
    .Q(\tx_fifo.mem[9] [1]),
    .CLK(clknet_leaf_7_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1830_ (.D(_0188_),
    .Q(\tx_fifo.mem[9] [2]),
    .CLK(clknet_leaf_28_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1831_ (.D(_0189_),
    .Q(\tx_fifo.mem[9] [3]),
    .CLK(clknet_leaf_30_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1832_ (.D(_0190_),
    .Q(\tx_fifo.mem[9] [4]),
    .CLK(clknet_leaf_26_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1833_ (.D(_0191_),
    .Q(\tx_fifo.mem[9] [5]),
    .CLK(clknet_leaf_29_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1834_ (.D(_0192_),
    .Q(\tx_fifo.mem[9] [6]),
    .CLK(clknet_leaf_31_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1835_ (.D(_0193_),
    .Q(\tx_fifo.mem[9] [7]),
    .CLK(clknet_leaf_27_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1836_ (.D(_0194_),
    .Q(\rx_fifo.mem[8] [0]),
    .CLK(clknet_leaf_73_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1837_ (.D(_0195_),
    .Q(\rx_fifo.mem[8] [1]),
    .CLK(clknet_leaf_67_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1838_ (.D(_0196_),
    .Q(\rx_fifo.mem[8] [2]),
    .CLK(clknet_leaf_76_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1839_ (.D(_0197_),
    .Q(\rx_fifo.mem[8] [3]),
    .CLK(clknet_leaf_69_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1840_ (.D(_0198_),
    .Q(\rx_fifo.mem[8] [4]),
    .CLK(clknet_leaf_68_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1841_ (.D(_0199_),
    .Q(\rx_fifo.mem[8] [5]),
    .CLK(clknet_leaf_73_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1842_ (.D(_0200_),
    .Q(\rx_fifo.mem[8] [6]),
    .CLK(clknet_leaf_75_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1843_ (.D(_0201_),
    .Q(\rx_fifo.mem[8] [7]),
    .CLK(clknet_leaf_62_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1844_ (.D(_0202_),
    .Q(\rx_fifo.mem[7] [0]),
    .CLK(clknet_leaf_84_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1845_ (.D(_0203_),
    .Q(\rx_fifo.mem[7] [1]),
    .CLK(clknet_leaf_2_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1846_ (.D(_0204_),
    .Q(\rx_fifo.mem[7] [2]),
    .CLK(clknet_leaf_82_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1847_ (.D(_0205_),
    .Q(\rx_fifo.mem[7] [3]),
    .CLK(clknet_leaf_3_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1848_ (.D(_0206_),
    .Q(\rx_fifo.mem[7] [4]),
    .CLK(clknet_leaf_4_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1849_ (.D(_0207_),
    .Q(\rx_fifo.mem[7] [5]),
    .CLK(clknet_leaf_83_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1850_ (.D(_0208_),
    .Q(\rx_fifo.mem[7] [6]),
    .CLK(clknet_leaf_83_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1851_ (.D(_0209_),
    .Q(\rx_fifo.mem[7] [7]),
    .CLK(clknet_leaf_81_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1852_ (.D(_0210_),
    .Q(\rx_fifo.mem[6] [0]),
    .CLK(clknet_leaf_84_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1853_ (.D(_0211_),
    .Q(\rx_fifo.mem[6] [1]),
    .CLK(clknet_leaf_86_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1854_ (.D(_0212_),
    .Q(\rx_fifo.mem[6] [2]),
    .CLK(clknet_leaf_82_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1855_ (.D(_0213_),
    .Q(\rx_fifo.mem[6] [3]),
    .CLK(clknet_leaf_3_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1856_ (.D(_0214_),
    .Q(\rx_fifo.mem[6] [4]),
    .CLK(clknet_leaf_4_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1857_ (.D(_0215_),
    .Q(\rx_fifo.mem[6] [5]),
    .CLK(clknet_leaf_83_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1858_ (.D(_0216_),
    .Q(\rx_fifo.mem[6] [6]),
    .CLK(clknet_leaf_82_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1859_ (.D(_0217_),
    .Q(\rx_fifo.mem[6] [7]),
    .CLK(clknet_leaf_81_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1860_ (.D(_0218_),
    .Q(\transmitter.bit_index [0]),
    .CLK(clknet_leaf_54_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1861_ (.D(_0219_),
    .Q(\transmitter.bit_index [1]),
    .CLK(clknet_leaf_45_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1862_ (.D(_0220_),
    .Q(\transmitter.bit_index [2]),
    .CLK(clknet_leaf_45_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1863_ (.D(_0221_),
    .Q(\transmitter.tx_done ),
    .CLK(clknet_leaf_51_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1864_ (.D(_0222_),
    .Q(\rx_fifo.overflow ),
    .CLK(clknet_leaf_11_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1865_ (.D(_0223_),
    .Q(\transmitter.tx_busy ),
    .CLK(clknet_leaf_51_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1866_ (.D(_0224_),
    .Q(\transmitter.tx ),
    .CLK(clknet_leaf_49_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1867_ (.D(_0225_),
    .Q(\rx_fifo.data_out [0]),
    .CLK(clknet_leaf_84_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1868_ (.D(_0226_),
    .Q(\rx_fifo.data_out [1]),
    .CLK(clknet_leaf_88_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1869_ (.D(_0227_),
    .Q(\rx_fifo.data_out [2]),
    .CLK(clknet_leaf_86_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1870_ (.D(_0228_),
    .Q(\rx_fifo.data_out [3]),
    .CLK(clknet_leaf_2_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1871_ (.D(_0229_),
    .Q(\rx_fifo.data_out [4]),
    .CLK(clknet_leaf_1_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1872_ (.D(_0230_),
    .Q(\rx_fifo.data_out [5]),
    .CLK(clknet_leaf_86_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1873_ (.D(_0231_),
    .Q(\rx_fifo.data_out [6]),
    .CLK(clknet_leaf_87_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1874_ (.D(_0232_),
    .Q(\rx_fifo.data_out [7]),
    .CLK(clknet_leaf_86_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1875_ (.D(_0005_),
    .Q(\transmitter.state [0]),
    .CLK(clknet_leaf_52_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1876_ (.D(_0006_),
    .Q(\transmitter.state [1]),
    .CLK(clknet_leaf_45_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1877_ (.D(_0007_),
    .Q(\transmitter.state [2]),
    .CLK(clknet_leaf_48_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1878_ (.D(_0008_),
    .Q(\transmitter.state [3]),
    .CLK(clknet_leaf_48_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1879_ (.D(_0233_),
    .Q(\rx_fifo.mem[14] [0]),
    .CLK(clknet_leaf_85_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1880_ (.D(_0234_),
    .Q(\rx_fifo.mem[14] [1]),
    .CLK(clknet_leaf_3_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1881_ (.D(_0235_),
    .Q(\rx_fifo.mem[14] [2]),
    .CLK(clknet_leaf_80_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1882_ (.D(_0236_),
    .Q(\rx_fifo.mem[14] [3]),
    .CLK(clknet_leaf_78_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1883_ (.D(_0237_),
    .Q(\rx_fifo.mem[14] [4]),
    .CLK(clknet_leaf_5_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1884_ (.D(_0238_),
    .Q(\rx_fifo.mem[14] [5]),
    .CLK(clknet_leaf_78_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1885_ (.D(_0239_),
    .Q(\rx_fifo.mem[14] [6]),
    .CLK(clknet_leaf_80_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1886_ (.D(_0240_),
    .Q(\rx_fifo.mem[14] [7]),
    .CLK(clknet_leaf_77_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1887_ (.D(_0241_),
    .Q(\rx_fifo.mem[13] [0]),
    .CLK(clknet_leaf_85_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1888_ (.D(_0242_),
    .Q(\rx_fifo.mem[13] [1]),
    .CLK(clknet_leaf_71_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1889_ (.D(_0243_),
    .Q(\rx_fifo.mem[13] [2]),
    .CLK(clknet_leaf_79_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1890_ (.D(_0244_),
    .Q(\rx_fifo.mem[13] [3]),
    .CLK(clknet_leaf_72_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1891_ (.D(_0245_),
    .Q(\rx_fifo.mem[13] [4]),
    .CLK(clknet_leaf_5_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1892_ (.D(_0246_),
    .Q(\rx_fifo.mem[13] [5]),
    .CLK(clknet_leaf_78_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1893_ (.D(_0247_),
    .Q(\rx_fifo.mem[13] [6]),
    .CLK(clknet_leaf_79_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1894_ (.D(_0248_),
    .Q(\rx_fifo.mem[13] [7]),
    .CLK(clknet_leaf_77_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1895_ (.D(_0249_),
    .Q(\transmitter.shift_reg [0]),
    .CLK(clknet_leaf_47_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1896_ (.D(_0250_),
    .Q(\transmitter.shift_reg [1]),
    .CLK(clknet_leaf_47_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1897_ (.D(_0251_),
    .Q(\transmitter.shift_reg [2]),
    .CLK(clknet_leaf_47_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1898_ (.D(_0252_),
    .Q(\transmitter.shift_reg [3]),
    .CLK(clknet_leaf_47_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1899_ (.D(_0253_),
    .Q(\transmitter.shift_reg [4]),
    .CLK(clknet_leaf_37_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1900_ (.D(_0254_),
    .Q(\transmitter.shift_reg [5]),
    .CLK(clknet_leaf_42_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1901_ (.D(_0255_),
    .Q(\transmitter.shift_reg [6]),
    .CLK(clknet_leaf_42_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1902_ (.D(_0256_),
    .Q(\transmitter.shift_reg [7]),
    .CLK(clknet_leaf_37_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1903_ (.D(_0257_),
    .Q(\rx_fifo.mem[3] [0]),
    .CLK(clknet_leaf_64_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1904_ (.D(_0258_),
    .Q(\rx_fifo.mem[3] [1]),
    .CLK(clknet_leaf_67_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1905_ (.D(_0259_),
    .Q(\rx_fifo.mem[3] [2]),
    .CLK(clknet_leaf_62_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1906_ (.D(_0260_),
    .Q(\rx_fifo.mem[3] [3]),
    .CLK(clknet_leaf_67_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1907_ (.D(_0261_),
    .Q(\rx_fifo.mem[3] [4]),
    .CLK(clknet_leaf_50_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1908_ (.D(_0262_),
    .Q(\rx_fifo.mem[3] [5]),
    .CLK(clknet_leaf_63_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1909_ (.D(_0263_),
    .Q(\rx_fifo.mem[3] [6]),
    .CLK(clknet_leaf_60_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1910_ (.D(_0264_),
    .Q(\rx_fifo.mem[3] [7]),
    .CLK(clknet_leaf_61_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1911_ (.D(_0265_),
    .Q(\transmitter.clk_count [0]),
    .CLK(clknet_leaf_44_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1912_ (.D(_0266_),
    .Q(\transmitter.clk_count [1]),
    .CLK(clknet_leaf_44_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1913_ (.D(_0267_),
    .Q(\transmitter.clk_count [2]),
    .CLK(clknet_leaf_44_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1914_ (.D(_0268_),
    .Q(\transmitter.clk_count [3]),
    .CLK(clknet_leaf_45_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1915_ (.D(_0269_),
    .Q(\transmitter.clk_count [4]),
    .CLK(clknet_leaf_46_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1916_ (.D(_0270_),
    .Q(\transmitter.clk_count [5]),
    .CLK(clknet_leaf_43_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1917_ (.D(_0271_),
    .Q(\transmitter.clk_count [6]),
    .CLK(clknet_leaf_43_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1918_ (.D(_0272_),
    .Q(\transmitter.clk_count [7]),
    .CLK(clknet_leaf_43_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1919_ (.D(_0273_),
    .Q(\transmitter.clk_count [8]),
    .CLK(clknet_leaf_43_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1920_ (.D(_0274_),
    .Q(\transmitter.clk_count [9]),
    .CLK(clknet_leaf_42_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1921_ (.D(_0275_),
    .Q(\transmitter.clk_count [10]),
    .CLK(clknet_leaf_46_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1922_ (.D(_0276_),
    .Q(\transmitter.clk_count [11]),
    .CLK(clknet_leaf_46_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1923_ (.D(_0277_),
    .Q(\transmitter.clk_count [12]),
    .CLK(clknet_leaf_46_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1924_ (.D(_0278_),
    .Q(\rx_fifo.mem[2] [0]),
    .CLK(clknet_leaf_64_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1925_ (.D(_0279_),
    .Q(\rx_fifo.mem[2] [1]),
    .CLK(clknet_leaf_67_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1926_ (.D(_0280_),
    .Q(\rx_fifo.mem[2] [2]),
    .CLK(clknet_leaf_62_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1927_ (.D(_0281_),
    .Q(\rx_fifo.mem[2] [3]),
    .CLK(clknet_leaf_67_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1928_ (.D(_0282_),
    .Q(\rx_fifo.mem[2] [4]),
    .CLK(clknet_leaf_50_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1929_ (.D(_0283_),
    .Q(\rx_fifo.mem[2] [5]),
    .CLK(clknet_leaf_63_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1930_ (.D(_0284_),
    .Q(\rx_fifo.mem[2] [6]),
    .CLK(clknet_leaf_63_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1931_ (.D(_0285_),
    .Q(\rx_fifo.mem[2] [7]),
    .CLK(clknet_leaf_61_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1932_ (.D(_0286_),
    .Q(\tx_fifo.data_out [0]),
    .CLK(clknet_leaf_48_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1933_ (.D(_0287_),
    .Q(\tx_fifo.data_out [1]),
    .CLK(clknet_leaf_36_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1934_ (.D(_0288_),
    .Q(\tx_fifo.data_out [2]),
    .CLK(clknet_leaf_36_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1935_ (.D(_0289_),
    .Q(\tx_fifo.data_out [3]),
    .CLK(clknet_leaf_36_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1936_ (.D(_0290_),
    .Q(\tx_fifo.data_out [4]),
    .CLK(clknet_leaf_37_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1937_ (.D(_0291_),
    .Q(\tx_fifo.data_out [5]),
    .CLK(clknet_leaf_37_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1938_ (.D(_0292_),
    .Q(\tx_fifo.data_out [6]),
    .CLK(clknet_leaf_36_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1939_ (.D(_0293_),
    .Q(\tx_fifo.data_out [7]),
    .CLK(clknet_leaf_38_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1940_ (.D(_0294_),
    .Q(\tx_fifo.mem[14] [0]),
    .CLK(clknet_leaf_15_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1941_ (.D(_0295_),
    .Q(\tx_fifo.mem[14] [1]),
    .CLK(clknet_leaf_10_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1942_ (.D(_0296_),
    .Q(\tx_fifo.mem[14] [2]),
    .CLK(clknet_leaf_22_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1943_ (.D(_0297_),
    .Q(\tx_fifo.mem[14] [3]),
    .CLK(clknet_leaf_23_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1944_ (.D(_0298_),
    .Q(\tx_fifo.mem[14] [4]),
    .CLK(clknet_leaf_22_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1945_ (.D(_0299_),
    .Q(\tx_fifo.mem[14] [5]),
    .CLK(clknet_leaf_16_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1946_ (.D(_0300_),
    .Q(\tx_fifo.mem[14] [6]),
    .CLK(clknet_leaf_14_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1947_ (.D(_0301_),
    .Q(\tx_fifo.mem[14] [7]),
    .CLK(clknet_leaf_21_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1948_ (.D(_0302_),
    .Q(\tx_fifo.mem[13] [0]),
    .CLK(clknet_leaf_9_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1949_ (.D(_0303_),
    .Q(\tx_fifo.mem[13] [1]),
    .CLK(clknet_leaf_9_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1950_ (.D(_0304_),
    .Q(\tx_fifo.mem[13] [2]),
    .CLK(clknet_leaf_24_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1951_ (.D(_0305_),
    .Q(\tx_fifo.mem[13] [3]),
    .CLK(clknet_leaf_23_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1952_ (.D(_0306_),
    .Q(\tx_fifo.mem[13] [4]),
    .CLK(clknet_leaf_21_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1953_ (.D(_0307_),
    .Q(\tx_fifo.mem[13] [5]),
    .CLK(clknet_leaf_22_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1954_ (.D(_0308_),
    .Q(\tx_fifo.mem[13] [6]),
    .CLK(clknet_leaf_15_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1955_ (.D(_0309_),
    .Q(\tx_fifo.mem[13] [7]),
    .CLK(clknet_leaf_25_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1956_ (.D(_0310_),
    .Q(\tx_fifo.mem[12] [0]),
    .CLK(clknet_leaf_9_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1957_ (.D(_0311_),
    .Q(\tx_fifo.mem[12] [1]),
    .CLK(clknet_leaf_9_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1958_ (.D(_0312_),
    .Q(\tx_fifo.mem[12] [2]),
    .CLK(clknet_leaf_24_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1959_ (.D(_0313_),
    .Q(\tx_fifo.mem[12] [3]),
    .CLK(clknet_leaf_29_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1960_ (.D(_0314_),
    .Q(\tx_fifo.mem[12] [4]),
    .CLK(clknet_leaf_22_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1961_ (.D(_0315_),
    .Q(\tx_fifo.mem[12] [5]),
    .CLK(clknet_leaf_23_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1962_ (.D(_0316_),
    .Q(\tx_fifo.mem[12] [6]),
    .CLK(clknet_leaf_15_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1963_ (.D(_0317_),
    .Q(\tx_fifo.mem[12] [7]),
    .CLK(clknet_leaf_25_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1964_ (.D(_0318_),
    .Q(\tx_fifo.mem[11] [0]),
    .CLK(clknet_leaf_32_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1965_ (.D(_0319_),
    .Q(\tx_fifo.mem[11] [1]),
    .CLK(clknet_leaf_7_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1966_ (.D(_0320_),
    .Q(\tx_fifo.mem[11] [2]),
    .CLK(clknet_leaf_26_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1967_ (.D(_0321_),
    .Q(\tx_fifo.mem[11] [3]),
    .CLK(clknet_leaf_29_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1968_ (.D(_0322_),
    .Q(\tx_fifo.mem[11] [4]),
    .CLK(clknet_leaf_25_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1969_ (.D(_0323_),
    .Q(\tx_fifo.mem[11] [5]),
    .CLK(clknet_leaf_29_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1970_ (.D(_0324_),
    .Q(\tx_fifo.mem[11] [6]),
    .CLK(clknet_leaf_31_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1971_ (.D(_0325_),
    .Q(\tx_fifo.mem[11] [7]),
    .CLK(clknet_leaf_27_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1972_ (.D(_0326_),
    .Q(\receiver.framing_error ),
    .CLK(clknet_leaf_0_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1973_ (.D(_0327_),
    .Q(\receiver.rx_valid ),
    .CLK(clknet_leaf_52_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1974_ (.D(_0328_),
    .Q(\receiver.rx_busy ),
    .CLK(clknet_leaf_52_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1975_ (.D(_0329_),
    .Q(\receiver.clk_count [0]),
    .CLK(clknet_leaf_44_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1976_ (.D(_0330_),
    .Q(\receiver.clk_count [1]),
    .CLK(clknet_leaf_54_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1977_ (.D(_0331_),
    .Q(\receiver.clk_count [2]),
    .CLK(clknet_leaf_55_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1978_ (.D(_0332_),
    .Q(\receiver.clk_count [3]),
    .CLK(clknet_leaf_55_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1979_ (.D(_0333_),
    .Q(\receiver.clk_count [4]),
    .CLK(clknet_leaf_56_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1980_ (.D(_0334_),
    .Q(\receiver.clk_count [5]),
    .CLK(clknet_leaf_57_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1981_ (.D(_0335_),
    .Q(\receiver.clk_count [6]),
    .CLK(clknet_leaf_56_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1982_ (.D(_0336_),
    .Q(\receiver.clk_count [7]),
    .CLK(clknet_leaf_55_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1983_ (.D(_0337_),
    .Q(\receiver.clk_count [8]),
    .CLK(clknet_leaf_55_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1984_ (.D(_0338_),
    .Q(\receiver.clk_count [9]),
    .CLK(clknet_leaf_56_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1985_ (.D(_0339_),
    .Q(\receiver.clk_count [10]),
    .CLK(clknet_leaf_56_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1986_ (.D(_0340_),
    .Q(\receiver.clk_count [11]),
    .CLK(clknet_leaf_57_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1987_ (.D(_0341_),
    .Q(\receiver.clk_count [12]),
    .CLK(clknet_leaf_57_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1988_ (.D(_0342_),
    .Q(\receiver.rx_data [0]),
    .CLK(clknet_leaf_65_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1989_ (.D(_0343_),
    .Q(\receiver.rx_data [1]),
    .CLK(clknet_leaf_66_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1990_ (.D(_0344_),
    .Q(\receiver.rx_data [2]),
    .CLK(clknet_leaf_60_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1991_ (.D(_0345_),
    .Q(\receiver.rx_data [3]),
    .CLK(clknet_leaf_65_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1992_ (.D(_0346_),
    .Q(\receiver.rx_data [4]),
    .CLK(clknet_leaf_53_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1993_ (.D(_0347_),
    .Q(\receiver.rx_data [5]),
    .CLK(clknet_leaf_59_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1994_ (.D(_0348_),
    .Q(\receiver.rx_data [6]),
    .CLK(clknet_leaf_60_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1995_ (.D(_0349_),
    .Q(\receiver.rx_data [7]),
    .CLK(clknet_leaf_59_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1996_ (.D(_0350_),
    .Q(\receiver.shift_reg [0]),
    .CLK(clknet_leaf_59_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1997_ (.D(_0351_),
    .Q(\receiver.shift_reg [1]),
    .CLK(clknet_leaf_53_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1998_ (.D(_0352_),
    .Q(\receiver.shift_reg [2]),
    .CLK(clknet_leaf_65_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _1999_ (.D(_0353_),
    .Q(\receiver.shift_reg [3]),
    .CLK(clknet_leaf_65_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2000_ (.D(_0354_),
    .Q(\receiver.shift_reg [4]),
    .CLK(clknet_leaf_53_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2001_ (.D(_0355_),
    .Q(\receiver.shift_reg [5]),
    .CLK(clknet_leaf_58_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2002_ (.D(_0356_),
    .Q(\receiver.shift_reg [6]),
    .CLK(clknet_leaf_59_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2003_ (.D(_0357_),
    .Q(\receiver.shift_reg [7]),
    .CLK(clknet_leaf_59_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2004_ (.D(_0358_),
    .Q(\receiver.bit_index [0]),
    .CLK(clknet_leaf_57_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2005_ (.D(_0359_),
    .Q(\receiver.bit_index [1]),
    .CLK(clknet_leaf_58_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2006_ (.D(_0360_),
    .Q(\receiver.bit_index [2]),
    .CLK(clknet_leaf_58_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2007_ (.D(_0361_),
    .Q(\rx_fifo.mem[9] [0]),
    .CLK(clknet_leaf_73_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2008_ (.D(_0362_),
    .Q(\rx_fifo.mem[9] [1]),
    .CLK(clknet_leaf_69_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2009_ (.D(_0363_),
    .Q(\rx_fifo.mem[9] [2]),
    .CLK(clknet_leaf_74_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2010_ (.D(_0364_),
    .Q(\rx_fifo.mem[9] [3]),
    .CLK(clknet_leaf_69_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2011_ (.D(_0365_),
    .Q(\rx_fifo.mem[9] [4]),
    .CLK(clknet_leaf_68_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2012_ (.D(_0366_),
    .Q(\rx_fifo.mem[9] [5]),
    .CLK(clknet_leaf_73_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2013_ (.D(_0367_),
    .Q(\rx_fifo.mem[9] [6]),
    .CLK(clknet_leaf_74_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2014_ (.D(_0368_),
    .Q(\rx_fifo.mem[9] [7]),
    .CLK(clknet_leaf_75_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2015_ (.D(_0369_),
    .Q(\tx_fifo.mem[15] [0]),
    .CLK(clknet_leaf_15_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2016_ (.D(_0370_),
    .Q(\tx_fifo.mem[15] [1]),
    .CLK(clknet_leaf_9_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2017_ (.D(_0371_),
    .Q(\tx_fifo.mem[15] [2]),
    .CLK(clknet_leaf_23_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2018_ (.D(_0372_),
    .Q(\tx_fifo.mem[15] [3]),
    .CLK(clknet_leaf_23_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2019_ (.D(_0373_),
    .Q(\tx_fifo.mem[15] [4]),
    .CLK(clknet_leaf_21_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2020_ (.D(_0374_),
    .Q(\tx_fifo.mem[15] [5]),
    .CLK(clknet_leaf_22_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2021_ (.D(_0375_),
    .Q(\tx_fifo.mem[15] [6]),
    .CLK(clknet_leaf_14_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2022_ (.D(_0376_),
    .Q(\tx_fifo.mem[15] [7]),
    .CLK(clknet_leaf_21_PCLK));
 sky130_fd_sc_hd__dfxtp_1 _2023_ (.D(net2),
    .Q(\receiver.rx_sync1 ),
    .CLK(clknet_leaf_11_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_0_PCLK (.A(PCLK),
    .X(clknet_0_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_3_0__f_PCLK (.A(clknet_0_PCLK),
    .X(clknet_3_0__leaf_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_3_1__f_PCLK (.A(clknet_0_PCLK),
    .X(clknet_3_1__leaf_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_3_2__f_PCLK (.A(clknet_0_PCLK),
    .X(clknet_3_2__leaf_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_3_3__f_PCLK (.A(clknet_0_PCLK),
    .X(clknet_3_3__leaf_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_3_4__f_PCLK (.A(clknet_0_PCLK),
    .X(clknet_3_4__leaf_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_3_5__f_PCLK (.A(clknet_0_PCLK),
    .X(clknet_3_5__leaf_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_3_6__f_PCLK (.A(clknet_0_PCLK),
    .X(clknet_3_6__leaf_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_3_7__f_PCLK (.A(clknet_0_PCLK),
    .X(clknet_3_7__leaf_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_0_PCLK (.A(clknet_3_1__leaf_PCLK),
    .X(clknet_leaf_0_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_10_PCLK (.A(clknet_3_4__leaf_PCLK),
    .X(clknet_leaf_10_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_11_PCLK (.A(clknet_3_4__leaf_PCLK),
    .X(clknet_leaf_11_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_12_PCLK (.A(clknet_3_4__leaf_PCLK),
    .X(clknet_leaf_12_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_13_PCLK (.A(clknet_3_4__leaf_PCLK),
    .X(clknet_leaf_13_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_14_PCLK (.A(clknet_3_4__leaf_PCLK),
    .X(clknet_leaf_14_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_15_PCLK (.A(clknet_3_4__leaf_PCLK),
    .X(clknet_leaf_15_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_16_PCLK (.A(clknet_3_5__leaf_PCLK),
    .X(clknet_leaf_16_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_17_PCLK (.A(clknet_3_5__leaf_PCLK),
    .X(clknet_leaf_17_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_18_PCLK (.A(clknet_3_5__leaf_PCLK),
    .X(clknet_leaf_18_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_19_PCLK (.A(clknet_3_5__leaf_PCLK),
    .X(clknet_leaf_19_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_1_PCLK (.A(clknet_3_1__leaf_PCLK),
    .X(clknet_leaf_1_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_20_PCLK (.A(clknet_3_5__leaf_PCLK),
    .X(clknet_leaf_20_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_21_PCLK (.A(clknet_3_5__leaf_PCLK),
    .X(clknet_leaf_21_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_22_PCLK (.A(clknet_3_5__leaf_PCLK),
    .X(clknet_leaf_22_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_23_PCLK (.A(clknet_3_5__leaf_PCLK),
    .X(clknet_leaf_23_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_24_PCLK (.A(clknet_3_5__leaf_PCLK),
    .X(clknet_leaf_24_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_25_PCLK (.A(clknet_3_5__leaf_PCLK),
    .X(clknet_leaf_25_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_26_PCLK (.A(clknet_3_5__leaf_PCLK),
    .X(clknet_leaf_26_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_27_PCLK (.A(clknet_3_5__leaf_PCLK),
    .X(clknet_leaf_27_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_28_PCLK (.A(clknet_3_5__leaf_PCLK),
    .X(clknet_leaf_28_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_29_PCLK (.A(clknet_3_4__leaf_PCLK),
    .X(clknet_leaf_29_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_2_PCLK (.A(clknet_3_1__leaf_PCLK),
    .X(clknet_leaf_2_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_30_PCLK (.A(clknet_3_4__leaf_PCLK),
    .X(clknet_leaf_30_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_31_PCLK (.A(clknet_3_7__leaf_PCLK),
    .X(clknet_leaf_31_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_32_PCLK (.A(clknet_3_6__leaf_PCLK),
    .X(clknet_leaf_32_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_33_PCLK (.A(clknet_3_6__leaf_PCLK),
    .X(clknet_leaf_33_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_34_PCLK (.A(clknet_3_6__leaf_PCLK),
    .X(clknet_leaf_34_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_35_PCLK (.A(clknet_3_7__leaf_PCLK),
    .X(clknet_leaf_35_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_36_PCLK (.A(clknet_3_7__leaf_PCLK),
    .X(clknet_leaf_36_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_37_PCLK (.A(clknet_3_7__leaf_PCLK),
    .X(clknet_leaf_37_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_38_PCLK (.A(clknet_3_7__leaf_PCLK),
    .X(clknet_leaf_38_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_39_PCLK (.A(clknet_3_7__leaf_PCLK),
    .X(clknet_leaf_39_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_3_PCLK (.A(clknet_3_1__leaf_PCLK),
    .X(clknet_leaf_3_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_40_PCLK (.A(clknet_3_7__leaf_PCLK),
    .X(clknet_leaf_40_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_41_PCLK (.A(clknet_3_7__leaf_PCLK),
    .X(clknet_leaf_41_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_42_PCLK (.A(clknet_3_7__leaf_PCLK),
    .X(clknet_leaf_42_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_43_PCLK (.A(clknet_3_6__leaf_PCLK),
    .X(clknet_leaf_43_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_44_PCLK (.A(clknet_3_6__leaf_PCLK),
    .X(clknet_leaf_44_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_45_PCLK (.A(clknet_3_6__leaf_PCLK),
    .X(clknet_leaf_45_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_46_PCLK (.A(clknet_3_6__leaf_PCLK),
    .X(clknet_leaf_46_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_47_PCLK (.A(clknet_3_6__leaf_PCLK),
    .X(clknet_leaf_47_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_48_PCLK (.A(clknet_3_6__leaf_PCLK),
    .X(clknet_leaf_48_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_49_PCLK (.A(clknet_3_6__leaf_PCLK),
    .X(clknet_leaf_49_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_4_PCLK (.A(clknet_3_1__leaf_PCLK),
    .X(clknet_leaf_4_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_50_PCLK (.A(clknet_3_3__leaf_PCLK),
    .X(clknet_leaf_50_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_51_PCLK (.A(clknet_3_3__leaf_PCLK),
    .X(clknet_leaf_51_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_52_PCLK (.A(clknet_3_3__leaf_PCLK),
    .X(clknet_leaf_52_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_53_PCLK (.A(clknet_3_3__leaf_PCLK),
    .X(clknet_leaf_53_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_54_PCLK (.A(clknet_3_3__leaf_PCLK),
    .X(clknet_leaf_54_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_55_PCLK (.A(clknet_3_3__leaf_PCLK),
    .X(clknet_leaf_55_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_56_PCLK (.A(clknet_3_3__leaf_PCLK),
    .X(clknet_leaf_56_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_57_PCLK (.A(clknet_3_3__leaf_PCLK),
    .X(clknet_leaf_57_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_58_PCLK (.A(clknet_3_2__leaf_PCLK),
    .X(clknet_leaf_58_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_59_PCLK (.A(clknet_3_2__leaf_PCLK),
    .X(clknet_leaf_59_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_5_PCLK (.A(clknet_3_1__leaf_PCLK),
    .X(clknet_leaf_5_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_60_PCLK (.A(clknet_3_2__leaf_PCLK),
    .X(clknet_leaf_60_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_61_PCLK (.A(clknet_3_2__leaf_PCLK),
    .X(clknet_leaf_61_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_62_PCLK (.A(clknet_3_2__leaf_PCLK),
    .X(clknet_leaf_62_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_63_PCLK (.A(clknet_3_2__leaf_PCLK),
    .X(clknet_leaf_63_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_64_PCLK (.A(clknet_3_2__leaf_PCLK),
    .X(clknet_leaf_64_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_65_PCLK (.A(clknet_3_2__leaf_PCLK),
    .X(clknet_leaf_65_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_66_PCLK (.A(clknet_3_2__leaf_PCLK),
    .X(clknet_leaf_66_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_67_PCLK (.A(clknet_3_3__leaf_PCLK),
    .X(clknet_leaf_67_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_68_PCLK (.A(clknet_3_3__leaf_PCLK),
    .X(clknet_leaf_68_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_69_PCLK (.A(clknet_3_3__leaf_PCLK),
    .X(clknet_leaf_69_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_6_PCLK (.A(clknet_3_6__leaf_PCLK),
    .X(clknet_leaf_6_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_70_PCLK (.A(clknet_3_3__leaf_PCLK),
    .X(clknet_leaf_70_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_71_PCLK (.A(clknet_3_1__leaf_PCLK),
    .X(clknet_leaf_71_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_72_PCLK (.A(clknet_3_0__leaf_PCLK),
    .X(clknet_leaf_72_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_73_PCLK (.A(clknet_3_0__leaf_PCLK),
    .X(clknet_leaf_73_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_74_PCLK (.A(clknet_3_0__leaf_PCLK),
    .X(clknet_leaf_74_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_75_PCLK (.A(clknet_3_0__leaf_PCLK),
    .X(clknet_leaf_75_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_76_PCLK (.A(clknet_3_0__leaf_PCLK),
    .X(clknet_leaf_76_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_77_PCLK (.A(clknet_3_0__leaf_PCLK),
    .X(clknet_leaf_77_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_78_PCLK (.A(clknet_3_0__leaf_PCLK),
    .X(clknet_leaf_78_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_79_PCLK (.A(clknet_3_0__leaf_PCLK),
    .X(clknet_leaf_79_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_7_PCLK (.A(clknet_3_4__leaf_PCLK),
    .X(clknet_leaf_7_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_80_PCLK (.A(clknet_3_0__leaf_PCLK),
    .X(clknet_leaf_80_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_81_PCLK (.A(clknet_3_0__leaf_PCLK),
    .X(clknet_leaf_81_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_82_PCLK (.A(clknet_3_0__leaf_PCLK),
    .X(clknet_leaf_82_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_83_PCLK (.A(clknet_3_0__leaf_PCLK),
    .X(clknet_leaf_83_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_84_PCLK (.A(clknet_3_0__leaf_PCLK),
    .X(clknet_leaf_84_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_85_PCLK (.A(clknet_3_0__leaf_PCLK),
    .X(clknet_leaf_85_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_86_PCLK (.A(clknet_3_1__leaf_PCLK),
    .X(clknet_leaf_86_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_87_PCLK (.A(clknet_3_1__leaf_PCLK),
    .X(clknet_leaf_87_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_88_PCLK (.A(clknet_3_1__leaf_PCLK),
    .X(clknet_leaf_88_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_8_PCLK (.A(clknet_3_4__leaf_PCLK),
    .X(clknet_leaf_8_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_leaf_9_PCLK (.A(clknet_3_4__leaf_PCLK),
    .X(clknet_leaf_9_PCLK));
 sky130_fd_sc_hd__clkinvlp_4 clkload0 (.A(clknet_3_1__leaf_PCLK));
 sky130_fd_sc_hd__clkinv_4 clkload1 (.A(clknet_3_2__leaf_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload10 (.A(clknet_leaf_77_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload11 (.A(clknet_leaf_80_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload12 (.A(clknet_leaf_81_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload13 (.A(clknet_leaf_85_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload14 (.A(clknet_leaf_0_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload15 (.A(clknet_leaf_2_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload16 (.A(clknet_leaf_4_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload17 (.A(clknet_leaf_5_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload18 (.A(clknet_leaf_71_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload19 (.A(clknet_leaf_86_PCLK));
 sky130_fd_sc_hd__inv_2 clkload2 (.A(clknet_3_3__leaf_PCLK));
 sky130_fd_sc_hd__clkinv_2 clkload20 (.A(clknet_leaf_88_PCLK));
 sky130_fd_sc_hd__clkinv_1 clkload21 (.A(clknet_leaf_58_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload22 (.A(clknet_leaf_61_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload23 (.A(clknet_leaf_62_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload24 (.A(clknet_leaf_64_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload25 (.A(clknet_leaf_65_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload26 (.A(clknet_leaf_52_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload27 (.A(clknet_leaf_53_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload28 (.A(clknet_leaf_54_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload29 (.A(clknet_leaf_55_PCLK));
 sky130_fd_sc_hd__bufinv_16 clkload3 (.A(clknet_3_4__leaf_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload30 (.A(clknet_leaf_56_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload31 (.A(clknet_leaf_68_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload32 (.A(clknet_leaf_69_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload33 (.A(clknet_leaf_70_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload34 (.A(clknet_leaf_7_PCLK));
 sky130_fd_sc_hd__clkinv_1 clkload35 (.A(clknet_leaf_8_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload36 (.A(clknet_leaf_10_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload37 (.A(clknet_leaf_11_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload38 (.A(clknet_leaf_13_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload39 (.A(clknet_leaf_15_PCLK));
 sky130_fd_sc_hd__clkbuf_4 clkload4 (.A(clknet_3_5__leaf_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload40 (.A(clknet_leaf_30_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload41 (.A(clknet_leaf_16_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload42 (.A(clknet_leaf_17_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload43 (.A(clknet_leaf_19_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload44 (.A(clknet_leaf_20_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload45 (.A(clknet_leaf_21_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload46 (.A(clknet_leaf_24_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload47 (.A(clknet_leaf_25_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload48 (.A(clknet_leaf_26_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload49 (.A(clknet_leaf_28_PCLK));
 sky130_fd_sc_hd__bufinv_16 clkload5 (.A(clknet_3_6__leaf_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload50 (.A(clknet_leaf_31_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload51 (.A(clknet_leaf_35_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload52 (.A(clknet_leaf_36_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload53 (.A(clknet_leaf_37_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload54 (.A(clknet_leaf_40_PCLK));
 sky130_fd_sc_hd__clkinv_1 clkload55 (.A(clknet_leaf_41_PCLK));
 sky130_fd_sc_hd__clkinv_1 clkload56 (.A(clknet_leaf_42_PCLK));
 sky130_fd_sc_hd__clkinv_4 clkload6 (.A(clknet_3_7__leaf_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload7 (.A(clknet_leaf_72_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload8 (.A(clknet_leaf_74_PCLK));
 sky130_fd_sc_hd__clkbuf_1 clkload9 (.A(clknet_leaf_75_PCLK));
 sky130_fd_sc_hd__buf_12 hold1 (.A(net3),
    .X(net1));
 sky130_fd_sc_hd__dlygate4sd3_1 hold10 (.A(_0794_),
    .X(net10));
 sky130_fd_sc_hd__dlygate4sd3_1 hold11 (.A(PADDR[2]),
    .X(net11));
 sky130_fd_sc_hd__dlygate4sd3_1 hold12 (.A(_0793_),
    .X(net12));
 sky130_fd_sc_hd__dlygate4sd3_1 hold13 (.A(PWDATA[2]),
    .X(net13));
 sky130_fd_sc_hd__dlygate4sd3_1 hold14 (.A(PWDATA[7]),
    .X(net14));
 sky130_fd_sc_hd__dlygate4sd3_1 hold15 (.A(PWDATA[4]),
    .X(net15));
 sky130_fd_sc_hd__dlygate4sd3_1 hold16 (.A(PWDATA[1]),
    .X(net16));
 sky130_fd_sc_hd__dlygate4sd3_1 hold17 (.A(PWDATA[0]),
    .X(net17));
 sky130_fd_sc_hd__dlygate4sd3_1 hold18 (.A(PWDATA[6]),
    .X(net18));
 sky130_fd_sc_hd__dlygate4sd3_1 hold19 (.A(PRESETn),
    .X(net19));
 sky130_fd_sc_hd__dlygate4sd3_1 hold2 (.A(_0377_),
    .X(net2));
 sky130_fd_sc_hd__dlygate4sd3_1 hold20 (.A(PENABLE),
    .X(net20));
 sky130_fd_sc_hd__dlygate4sd3_1 hold21 (.A(_0713_),
    .X(net21));
 sky130_fd_sc_hd__dlygate4sd3_1 hold22 (.A(_0731_),
    .X(net22));
 sky130_fd_sc_hd__dlygate4sd3_1 hold23 (.A(PSEL),
    .X(net23));
 sky130_fd_sc_hd__dlygate4sd3_1 hold24 (.A(_0789_),
    .X(net24));
 sky130_fd_sc_hd__dlygate4sd3_1 hold25 (.A(_0052_),
    .X(net25));
 sky130_fd_sc_hd__dlygate4sd3_1 hold26 (.A(PADDR[3]),
    .X(net26));
 sky130_fd_sc_hd__dlygate4sd3_1 hold27 (.A(PADDR[6]),
    .X(net27));
 sky130_fd_sc_hd__dlygate4sd3_1 hold28 (.A(_0715_),
    .X(net28));
 sky130_fd_sc_hd__dlygate4sd3_1 hold29 (.A(_0716_),
    .X(net29));
 sky130_fd_sc_hd__dlygate4sd3_1 hold3 (.A(net19),
    .X(net3));
 sky130_fd_sc_hd__dlygate4sd3_1 hold4 (.A(net1),
    .X(net4));
 sky130_fd_sc_hd__dlygate4sd3_1 hold5 (.A(PWDATA[3]),
    .X(net5));
 sky130_fd_sc_hd__dlygate4sd3_1 hold6 (.A(_0082_),
    .X(net6));
 sky130_fd_sc_hd__dlygate4sd3_1 hold7 (.A(PWDATA[5]),
    .X(net7));
 sky130_fd_sc_hd__dlygate4sd3_1 hold8 (.A(_0084_),
    .X(net8));
 sky130_fd_sc_hd__dlygate4sd3_1 hold9 (.A(PWRITE),
    .X(net9));
 sky130_fd_sc_hd__conb_1 uart_tie_low (.LO(zero_));
 assign framing_error = \receiver.framing_error ;
 assign rx_overflow = \rx_fifo.overflow ;
 assign uart_txd = \transmitter.tx ;
 assign PRDATA[10] = zero_;
 assign PRDATA[11] = zero_;
 assign PRDATA[12] = zero_;
 assign PRDATA[13] = zero_;
 assign PRDATA[14] = zero_;
 assign PRDATA[15] = zero_;
 assign PRDATA[16] = zero_;
 assign PRDATA[17] = zero_;
 assign PRDATA[18] = zero_;
 assign PRDATA[19] = zero_;
 assign PRDATA[20] = zero_;
 assign PRDATA[21] = zero_;
 assign PRDATA[22] = zero_;
 assign PRDATA[23] = zero_;
 assign PRDATA[24] = zero_;
 assign PRDATA[25] = zero_;
 assign PRDATA[26] = zero_;
 assign PRDATA[27] = zero_;
 assign PRDATA[28] = zero_;
 assign PRDATA[29] = zero_;
 assign PRDATA[30] = zero_;
 assign PRDATA[31] = zero_;
 assign PRDATA[8] = zero_;
 assign PRDATA[9] = zero_;
endmodule
