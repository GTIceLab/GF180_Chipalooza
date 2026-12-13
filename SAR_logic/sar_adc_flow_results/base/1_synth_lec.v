module sar_adc (clk,
    comparator,
    sample_hold,
    dac,
    data_out);
 input clk;
 input comparator;
 input sample_hold;
 output [15:0] dac;
 output [15:0] data_out;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;
 wire _108_;
 wire _109_;
 wire _110_;
 wire _111_;
 wire _112_;
 wire _113_;
 wire _114_;
 wire _115_;
 wire _116_;
 wire _117_;
 wire _118_;
 wire _119_;
 wire _120_;
 wire _121_;
 wire _122_;
 wire _123_;
 wire _124_;
 wire _125_;
 wire _126_;
 wire _127_;
 wire _128_;
 wire _129_;
 wire _130_;
 wire _131_;
 wire _132_;
 wire _133_;
 wire _134_;
 wire _135_;
 wire _136_;
 wire _137_;
 wire _138_;
 wire _139_;
 wire _140_;
 wire _141_;
 wire _142_;
 wire _143_;
 wire _144_;
 wire _145_;
 wire _146_;
 wire _147_;
 wire _148_;
 wire _149_;
 wire _150_;
 wire _151_;
 wire _152_;
 wire _153_;
 wire _154_;
 wire _155_;
 wire _156_;
 wire _157_;
 wire _158_;
 wire _159_;
 wire _160_;
 wire _161_;
 wire _162_;
 wire _163_;
 wire _164_;
 wire _165_;
 wire _166_;
 wire _167_;
 wire _168_;
 wire _169_;
 wire _170_;
 wire _171_;
 wire _172_;
 wire _173_;
 wire _174_;
 wire _175_;
 wire _176_;
 wire _177_;
 wire _178_;
 wire _179_;
 wire _180_;
 wire _181_;
 wire _182_;
 wire _183_;
 wire _184_;
 wire _185_;
 wire _186_;
 wire _187_;
 wire _188_;
 wire _189_;
 wire _190_;
 wire _191_;
 wire _192_;
 wire _193_;
 wire _194_;
 wire _195_;
 wire \curr_bit[0] ;
 wire \curr_bit[1] ;
 wire \curr_bit[2] ;
 wire \curr_bit[3] ;
 wire \state[0] ;
 wire \state[1] ;
 wire \state[2] ;

 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _196_ (.I(\curr_bit[1] ),
    .ZN(_001_));
 gf180mcu_fd_sc_mcu9t5v0__buf_8 _197_ (.I(\curr_bit[0] ),
    .Z(_183_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _198_ (.I(_183_),
    .ZN(_000_));
 gf180mcu_fd_sc_mcu9t5v0__inv_2 _199_ (.I(sample_hold),
    .ZN(_184_));
 gf180mcu_fd_sc_mcu9t5v0__nor2_2 _200_ (.A1(\state[2] ),
    .A2(\state[1] ),
    .ZN(_185_));
 gf180mcu_fd_sc_mcu9t5v0__nor2_2 _201_ (.A1(\state[0] ),
    .A2(_185_),
    .ZN(_186_));
 gf180mcu_fd_sc_mcu9t5v0__buf_4 _202_ (.I(\curr_bit[2] ),
    .Z(_187_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _203_ (.I(_187_),
    .ZN(_188_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _204_ (.A1(_004_),
    .A2(_186_),
    .B(_188_),
    .ZN(_189_));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _205_ (.I(\state[2] ),
    .Z(_190_));
 gf180mcu_fd_sc_mcu9t5v0__buf_3 _206_ (.I(\curr_bit[3] ),
    .Z(_191_));
 gf180mcu_fd_sc_mcu9t5v0__buf_3 _207_ (.I(_191_),
    .Z(_192_));
 gf180mcu_fd_sc_mcu9t5v0__nand3_2 _208_ (.A1(_192_),
    .A2(_188_),
    .A3(_004_),
    .ZN(_193_));
 gf180mcu_fd_sc_mcu9t5v0__or2_2 _209_ (.A1(\state[0] ),
    .A2(_185_),
    .Z(_194_));
 gf180mcu_fd_sc_mcu9t5v0__buf_4 _210_ (.I(_194_),
    .Z(_044_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _211_ (.A1(_190_),
    .A2(_193_),
    .B(_044_),
    .ZN(_045_));
 gf180mcu_fd_sc_mcu9t5v0__or3_2 _212_ (.A1(_184_),
    .A2(_189_),
    .A3(_045_),
    .Z(_008_));
 gf180mcu_fd_sc_mcu9t5v0__nor2_2 _213_ (.A1(_191_),
    .A2(_187_),
    .ZN(_046_));
 gf180mcu_fd_sc_mcu9t5v0__and3_2 _214_ (.A1(_004_),
    .A2(\state[2] ),
    .A3(_046_),
    .Z(_047_));
 gf180mcu_fd_sc_mcu9t5v0__nor2_2 _215_ (.A1(_194_),
    .A2(_047_),
    .ZN(_048_));
 gf180mcu_fd_sc_mcu9t5v0__nor2_2 _216_ (.A1(\curr_bit[1] ),
    .A2(_048_),
    .ZN(_049_));
 gf180mcu_fd_sc_mcu9t5v0__inv_2 _217_ (.I(\state[0] ),
    .ZN(_050_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _218_ (.A1(_004_),
    .A2(_046_),
    .ZN(_051_));
 gf180mcu_fd_sc_mcu9t5v0__and3_2 _219_ (.A1(\state[2] ),
    .A2(_050_),
    .A3(_051_),
    .Z(_052_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _220_ (.A1(_003_),
    .A2(_052_),
    .Z(_053_));
 gf180mcu_fd_sc_mcu9t5v0__buf_3 _221_ (.I(sample_hold),
    .Z(_054_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _222_ (.A1(_049_),
    .A2(_053_),
    .B(_054_),
    .ZN(_009_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _223_ (.A1(_000_),
    .A2(_048_),
    .ZN(_055_));
 gf180mcu_fd_sc_mcu9t5v0__oai211_2 _224_ (.A1(_000_),
    .A2(_052_),
    .B(_055_),
    .C(_054_),
    .ZN(_010_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_3 _225_ (.I(\state[2] ),
    .ZN(_056_));
 gf180mcu_fd_sc_mcu9t5v0__and2_4 _226_ (.A1(_056_),
    .A2(_050_),
    .Z(_057_));
 gf180mcu_fd_sc_mcu9t5v0__nand3_4 _227_ (.A1(sample_hold),
    .A2(\state[1] ),
    .A3(_057_),
    .ZN(_058_));
 gf180mcu_fd_sc_mcu9t5v0__buf_8 _228_ (.I(_058_),
    .Z(_059_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _229_ (.I0(dac[14]),
    .I1(data_out[14]),
    .S(_059_),
    .Z(_011_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _230_ (.I0(dac[13]),
    .I1(data_out[13]),
    .S(_059_),
    .Z(_012_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _231_ (.I0(dac[12]),
    .I1(data_out[12]),
    .S(_059_),
    .Z(_013_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _232_ (.I0(dac[11]),
    .I1(data_out[11]),
    .S(_059_),
    .Z(_014_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _233_ (.I0(dac[10]),
    .I1(data_out[10]),
    .S(_059_),
    .Z(_015_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _234_ (.I0(dac[9]),
    .I1(data_out[9]),
    .S(_059_),
    .Z(_016_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _235_ (.I0(dac[8]),
    .I1(data_out[8]),
    .S(_059_),
    .Z(_017_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _236_ (.I0(dac[7]),
    .I1(data_out[7]),
    .S(_059_),
    .Z(_018_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _237_ (.I0(dac[6]),
    .I1(data_out[6]),
    .S(_059_),
    .Z(_019_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _238_ (.I0(dac[5]),
    .I1(data_out[5]),
    .S(_059_),
    .Z(_020_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _239_ (.I0(dac[4]),
    .I1(data_out[4]),
    .S(_058_),
    .Z(_021_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _240_ (.I0(dac[3]),
    .I1(data_out[3]),
    .S(_058_),
    .Z(_022_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _241_ (.I0(dac[2]),
    .I1(data_out[2]),
    .S(_058_),
    .Z(_023_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _242_ (.I0(dac[1]),
    .I1(data_out[1]),
    .S(_058_),
    .Z(_024_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _243_ (.I0(dac[0]),
    .I1(data_out[0]),
    .S(_058_),
    .Z(_025_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _244_ (.I(dac[14]),
    .ZN(_060_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _245_ (.I(_002_),
    .ZN(_061_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _246_ (.A1(_187_),
    .A2(_061_),
    .ZN(_062_));
 gf180mcu_fd_sc_mcu9t5v0__nor2_2 _247_ (.A1(\curr_bit[0] ),
    .A2(\curr_bit[1] ),
    .ZN(_063_));
 gf180mcu_fd_sc_mcu9t5v0__or3_2 _248_ (.A1(_187_),
    .A2(_061_),
    .A3(_063_),
    .Z(_064_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _249_ (.A1(_062_),
    .A2(_064_),
    .ZN(_065_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _250_ (.I(_003_),
    .ZN(_066_));
 gf180mcu_fd_sc_mcu9t5v0__or3_2 _251_ (.A1(_183_),
    .A2(_066_),
    .A3(comparator),
    .Z(_067_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _252_ (.I(_067_),
    .ZN(_068_));
 gf180mcu_fd_sc_mcu9t5v0__and4_2 _253_ (.A1(_192_),
    .A2(_186_),
    .A3(_065_),
    .A4(_068_),
    .Z(_069_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _254_ (.A1(\state[2] ),
    .A2(_044_),
    .B(sample_hold),
    .ZN(_070_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _255_ (.A1(comparator),
    .A2(\state[2] ),
    .ZN(_071_));
 gf180mcu_fd_sc_mcu9t5v0__aoi22_2 _256_ (.A1(_002_),
    .A2(_046_),
    .B1(_071_),
    .B2(_050_),
    .ZN(_072_));
 gf180mcu_fd_sc_mcu9t5v0__and3_2 _257_ (.A1(_000_),
    .A2(_003_),
    .A3(_072_),
    .Z(_073_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _258_ (.I(_073_),
    .ZN(_074_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _259_ (.I(\curr_bit[3] ),
    .ZN(_075_));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _260_ (.I(_075_),
    .Z(_076_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _261_ (.A1(_062_),
    .A2(_064_),
    .B(_076_),
    .ZN(_077_));
 gf180mcu_fd_sc_mcu9t5v0__and3_2 _262_ (.A1(_002_),
    .A2(_046_),
    .A3(_063_),
    .Z(_078_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _263_ (.A1(_077_),
    .A2(_078_),
    .B(sample_hold),
    .ZN(_079_));
 gf180mcu_fd_sc_mcu9t5v0__oai32_2 _264_ (.A1(_060_),
    .A2(_069_),
    .A3(_070_),
    .B1(_074_),
    .B2(_079_),
    .ZN(_026_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _265_ (.I(dac[13]),
    .ZN(_080_));
 gf180mcu_fd_sc_mcu9t5v0__nor3_2 _266_ (.A1(_000_),
    .A2(_066_),
    .A3(comparator),
    .ZN(_081_));
 gf180mcu_fd_sc_mcu9t5v0__and4_2 _267_ (.A1(_192_),
    .A2(_186_),
    .A3(_065_),
    .A4(_081_),
    .Z(_082_));
 gf180mcu_fd_sc_mcu9t5v0__nand3_2 _268_ (.A1(_183_),
    .A2(_003_),
    .A3(_072_),
    .ZN(_083_));
 gf180mcu_fd_sc_mcu9t5v0__oai32_2 _269_ (.A1(_080_),
    .A2(_070_),
    .A3(_082_),
    .B1(_083_),
    .B2(_079_),
    .ZN(_027_));
 gf180mcu_fd_sc_mcu9t5v0__or3_2 _270_ (.A1(_056_),
    .A2(\state[0] ),
    .A3(_184_),
    .Z(_084_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _271_ (.I(dac[12]),
    .ZN(_085_));
 gf180mcu_fd_sc_mcu9t5v0__oai31_2 _272_ (.A1(_191_),
    .A2(_187_),
    .A3(_061_),
    .B(comparator),
    .ZN(_086_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _273_ (.A1(_000_),
    .A2(_066_),
    .ZN(_087_));
 gf180mcu_fd_sc_mcu9t5v0__nor2_2 _274_ (.A1(\curr_bit[2] ),
    .A2(_002_),
    .ZN(_088_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _275_ (.A1(_187_),
    .A2(_002_),
    .Z(_089_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _276_ (.A1(\curr_bit[1] ),
    .A2(_088_),
    .B(_089_),
    .ZN(_090_));
 gf180mcu_fd_sc_mcu9t5v0__nor2_2 _277_ (.A1(_183_),
    .A2(_003_),
    .ZN(_091_));
 gf180mcu_fd_sc_mcu9t5v0__nor2_2 _278_ (.A1(\curr_bit[1] ),
    .A2(_187_),
    .ZN(_092_));
 gf180mcu_fd_sc_mcu9t5v0__nand4_2 _279_ (.A1(_076_),
    .A2(_061_),
    .A3(_091_),
    .A4(_092_),
    .ZN(_093_));
 gf180mcu_fd_sc_mcu9t5v0__oai31_2 _280_ (.A1(_076_),
    .A2(_087_),
    .A3(_090_),
    .B(_093_),
    .ZN(_094_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _281_ (.I0(_085_),
    .I1(_086_),
    .S(_094_),
    .Z(_095_));
 gf180mcu_fd_sc_mcu9t5v0__or2_2 _282_ (.A1(_187_),
    .A2(_002_),
    .Z(_096_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _283_ (.A1(_187_),
    .A2(_002_),
    .ZN(_097_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _284_ (.A1(_063_),
    .A2(_096_),
    .B(_097_),
    .ZN(_098_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _285_ (.A1(_063_),
    .A2(_088_),
    .Z(_099_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _286_ (.I0(_098_),
    .I1(_099_),
    .S(_076_),
    .Z(_100_));
 gf180mcu_fd_sc_mcu9t5v0__and3_2 _287_ (.A1(\state[0] ),
    .A2(sample_hold),
    .A3(_091_),
    .Z(_101_));
 gf180mcu_fd_sc_mcu9t5v0__and3_2 _288_ (.A1(dac[12]),
    .A2(sample_hold),
    .A3(_194_),
    .Z(_102_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _289_ (.A1(_100_),
    .A2(_101_),
    .B(_102_),
    .ZN(_103_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _290_ (.A1(_084_),
    .A2(_095_),
    .B(_103_),
    .ZN(_028_));
 gf180mcu_fd_sc_mcu9t5v0__and4_2 _291_ (.A1(_192_),
    .A2(_183_),
    .A3(_066_),
    .A4(_098_),
    .Z(_104_));
 gf180mcu_fd_sc_mcu9t5v0__xor2_2 _292_ (.A1(\curr_bit[2] ),
    .A2(_002_),
    .Z(_105_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _293_ (.A1(_191_),
    .A2(_183_),
    .ZN(_106_));
 gf180mcu_fd_sc_mcu9t5v0__or4_4 _294_ (.A1(_003_),
    .A2(comparator),
    .A3(_105_),
    .A4(_106_),
    .Z(_107_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _295_ (.I(\state[1] ),
    .ZN(_108_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _296_ (.A1(dac[11]),
    .A2(_108_),
    .Z(_109_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _297_ (.I0(_107_),
    .I1(_109_),
    .S(_056_),
    .Z(_110_));
 gf180mcu_fd_sc_mcu9t5v0__oai221_2 _298_ (.A1(dac[11]),
    .A2(_104_),
    .B1(_110_),
    .B2(\state[0] ),
    .C(_054_),
    .ZN(_111_));
 gf180mcu_fd_sc_mcu9t5v0__inv_2 _299_ (.I(_111_),
    .ZN(_029_));
 gf180mcu_fd_sc_mcu9t5v0__aoi22_2 _300_ (.A1(dac[10]),
    .A2(_044_),
    .B1(_073_),
    .B2(_100_),
    .ZN(_112_));
 gf180mcu_fd_sc_mcu9t5v0__or2_2 _301_ (.A1(_183_),
    .A2(\curr_bit[1] ),
    .Z(_113_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _302_ (.A1(_113_),
    .A2(_088_),
    .B(_089_),
    .ZN(_114_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _303_ (.A1(_063_),
    .A2(_088_),
    .ZN(_115_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _304_ (.I0(_114_),
    .I1(_115_),
    .S(_076_),
    .Z(_116_));
 gf180mcu_fd_sc_mcu9t5v0__oai211_2 _305_ (.A1(_067_),
    .A2(_116_),
    .B(dac[10]),
    .C(_190_),
    .ZN(_117_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _306_ (.A1(_112_),
    .A2(_117_),
    .B(_184_),
    .ZN(_030_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _307_ (.A1(dac[9]),
    .A2(_054_),
    .ZN(_118_));
 gf180mcu_fd_sc_mcu9t5v0__nand3_2 _308_ (.A1(_192_),
    .A2(_081_),
    .A3(_098_),
    .ZN(_119_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _309_ (.A1(_190_),
    .A2(_119_),
    .B(_044_),
    .ZN(_120_));
 gf180mcu_fd_sc_mcu9t5v0__or2_2 _310_ (.A1(_184_),
    .A2(_083_),
    .Z(_121_));
 gf180mcu_fd_sc_mcu9t5v0__oai22_2 _311_ (.A1(_118_),
    .A2(_120_),
    .B1(_121_),
    .B2(_116_),
    .ZN(_031_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _312_ (.A1(dac[8]),
    .A2(_108_),
    .ZN(_122_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _313_ (.A1(_191_),
    .A2(_002_),
    .Z(_123_));
 gf180mcu_fd_sc_mcu9t5v0__and3_2 _314_ (.A1(_075_),
    .A2(_187_),
    .A3(_061_),
    .Z(_124_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _315_ (.A1(_092_),
    .A2(_123_),
    .B(_124_),
    .ZN(_125_));
 gf180mcu_fd_sc_mcu9t5v0__nor2_2 _316_ (.A1(comparator),
    .A2(\state[0] ),
    .ZN(_126_));
 gf180mcu_fd_sc_mcu9t5v0__or3_2 _317_ (.A1(_087_),
    .A2(_125_),
    .A3(_126_),
    .Z(_127_));
 gf180mcu_fd_sc_mcu9t5v0__oai31_2 _318_ (.A1(_185_),
    .A2(_087_),
    .A3(_125_),
    .B(dac[8]),
    .ZN(_128_));
 gf180mcu_fd_sc_mcu9t5v0__aoi221_2 _319_ (.A1(_057_),
    .A2(_122_),
    .B1(_127_),
    .B2(_128_),
    .C(_184_),
    .ZN(_032_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _320_ (.A1(_190_),
    .A2(_044_),
    .B(dac[7]),
    .ZN(_129_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _321_ (.A1(_183_),
    .A2(_066_),
    .Z(_130_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _322_ (.A1(_130_),
    .A2(_124_),
    .ZN(_131_));
 gf180mcu_fd_sc_mcu9t5v0__or2_2 _323_ (.A1(_057_),
    .A2(_131_),
    .Z(_132_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _324_ (.A1(\state[2] ),
    .A2(_050_),
    .ZN(_133_));
 gf180mcu_fd_sc_mcu9t5v0__oai31_2 _325_ (.A1(comparator),
    .A2(_131_),
    .A3(_133_),
    .B(sample_hold),
    .ZN(_134_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _326_ (.A1(_129_),
    .A2(_132_),
    .B(_134_),
    .ZN(_033_));
 gf180mcu_fd_sc_mcu9t5v0__and3_2 _327_ (.A1(_000_),
    .A2(_092_),
    .A3(_123_),
    .Z(_135_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _328_ (.A1(_062_),
    .A2(_064_),
    .B(_192_),
    .ZN(_136_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _329_ (.A1(_135_),
    .A2(_136_),
    .B(_073_),
    .ZN(_137_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _330_ (.A1(dac[6]),
    .A2(\state[2] ),
    .ZN(_138_));
 gf180mcu_fd_sc_mcu9t5v0__nor3_2 _331_ (.A1(_124_),
    .A2(_135_),
    .A3(_138_),
    .ZN(_139_));
 gf180mcu_fd_sc_mcu9t5v0__and3_2 _332_ (.A1(dac[6]),
    .A2(\state[2] ),
    .A3(_067_),
    .Z(_140_));
 gf180mcu_fd_sc_mcu9t5v0__aoi211_2 _333_ (.A1(dac[6]),
    .A2(_044_),
    .B(_139_),
    .C(_140_),
    .ZN(_141_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _334_ (.A1(_137_),
    .A2(_141_),
    .B(_184_),
    .ZN(_034_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _335_ (.A1(_081_),
    .A2(_124_),
    .B(_056_),
    .ZN(_142_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _336_ (.A1(_044_),
    .A2(_142_),
    .B(dac[5]),
    .ZN(_143_));
 gf180mcu_fd_sc_mcu9t5v0__nand4_2 _337_ (.A1(_183_),
    .A2(_003_),
    .A3(_072_),
    .A4(_136_),
    .ZN(_144_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _338_ (.A1(_143_),
    .A2(_144_),
    .B(_184_),
    .ZN(_035_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _339_ (.I(dac[4]),
    .ZN(_145_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _340_ (.A1(_076_),
    .A2(_089_),
    .Z(_146_));
 gf180mcu_fd_sc_mcu9t5v0__and3_2 _341_ (.A1(_191_),
    .A2(_001_),
    .A3(_088_),
    .Z(_147_));
 gf180mcu_fd_sc_mcu9t5v0__and3_2 _342_ (.A1(_075_),
    .A2(\curr_bit[1] ),
    .A3(_088_),
    .Z(_148_));
 gf180mcu_fd_sc_mcu9t5v0__oai31_2 _343_ (.A1(_146_),
    .A2(_147_),
    .A3(_148_),
    .B(_091_),
    .ZN(_149_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _344_ (.I0(_086_),
    .I1(_145_),
    .S(_149_),
    .Z(_150_));
 gf180mcu_fd_sc_mcu9t5v0__or3_2 _345_ (.A1(_076_),
    .A2(_113_),
    .A3(_096_),
    .Z(_151_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _346_ (.A1(_192_),
    .A2(_114_),
    .B(_151_),
    .ZN(_152_));
 gf180mcu_fd_sc_mcu9t5v0__and3_2 _347_ (.A1(dac[4]),
    .A2(sample_hold),
    .A3(_194_),
    .Z(_153_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _348_ (.A1(_101_),
    .A2(_152_),
    .B(_153_),
    .ZN(_154_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _349_ (.A1(_084_),
    .A2(_150_),
    .B(_154_),
    .ZN(_036_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _350_ (.I(dac[3]),
    .ZN(_155_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _351_ (.A1(_183_),
    .A2(_066_),
    .ZN(_156_));
 gf180mcu_fd_sc_mcu9t5v0__or3_2 _352_ (.A1(_192_),
    .A2(_156_),
    .A3(_105_),
    .Z(_157_));
 gf180mcu_fd_sc_mcu9t5v0__or4_2 _353_ (.A1(_191_),
    .A2(comparator),
    .A3(_156_),
    .A4(_105_),
    .Z(_158_));
 gf180mcu_fd_sc_mcu9t5v0__and3_2 _354_ (.A1(dac[3]),
    .A2(_056_),
    .A3(_108_),
    .Z(_159_));
 gf180mcu_fd_sc_mcu9t5v0__aoi211_2 _355_ (.A1(_190_),
    .A2(_158_),
    .B(_159_),
    .C(\state[0] ),
    .ZN(_160_));
 gf180mcu_fd_sc_mcu9t5v0__aoi211_2 _356_ (.A1(_155_),
    .A2(_157_),
    .B(_160_),
    .C(_184_),
    .ZN(_037_));
 gf180mcu_fd_sc_mcu9t5v0__aoi22_2 _357_ (.A1(dac[2]),
    .A2(_044_),
    .B1(_073_),
    .B2(_152_),
    .ZN(_161_));
 gf180mcu_fd_sc_mcu9t5v0__and3_2 _358_ (.A1(_191_),
    .A2(_063_),
    .A3(_088_),
    .Z(_162_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _359_ (.A1(_076_),
    .A2(_098_),
    .B(_162_),
    .ZN(_163_));
 gf180mcu_fd_sc_mcu9t5v0__oai211_2 _360_ (.A1(_067_),
    .A2(_163_),
    .B(dac[2]),
    .C(_190_),
    .ZN(_164_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _361_ (.A1(_161_),
    .A2(_164_),
    .B(_184_),
    .ZN(_038_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _362_ (.A1(dac[1]),
    .A2(_054_),
    .ZN(_165_));
 gf180mcu_fd_sc_mcu9t5v0__nand3_2 _363_ (.A1(_076_),
    .A2(_081_),
    .A3(_098_),
    .ZN(_166_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _364_ (.A1(_190_),
    .A2(_166_),
    .B(_044_),
    .ZN(_167_));
 gf180mcu_fd_sc_mcu9t5v0__oai22_2 _365_ (.A1(_121_),
    .A2(_163_),
    .B1(_165_),
    .B2(_167_),
    .ZN(_039_));
 gf180mcu_fd_sc_mcu9t5v0__nand4_2 _366_ (.A1(_076_),
    .A2(_002_),
    .A3(_091_),
    .A4(_092_),
    .ZN(_168_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _367_ (.A1(comparator),
    .A2(_168_),
    .B(_190_),
    .ZN(_169_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _368_ (.A1(_050_),
    .A2(_185_),
    .B(_168_),
    .ZN(_170_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _369_ (.A1(dac[0]),
    .A2(_170_),
    .B(_054_),
    .ZN(_171_));
 gf180mcu_fd_sc_mcu9t5v0__aoi21_2 _370_ (.A1(_186_),
    .A2(_169_),
    .B(_171_),
    .ZN(_040_));
 gf180mcu_fd_sc_mcu9t5v0__nor2_2 _371_ (.A1(_191_),
    .A2(_004_),
    .ZN(_172_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _372_ (.A1(_000_),
    .A2(_092_),
    .ZN(_173_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _373_ (.I0(_172_),
    .I1(_191_),
    .S(_173_),
    .Z(_174_));
 gf180mcu_fd_sc_mcu9t5v0__oai22_2 _374_ (.A1(_192_),
    .A2(_186_),
    .B1(_133_),
    .B2(_174_),
    .ZN(_175_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _375_ (.A1(_054_),
    .A2(_175_),
    .ZN(_041_));
 gf180mcu_fd_sc_mcu9t5v0__mux2_2 _376_ (.I0(dac[15]),
    .I1(data_out[15]),
    .S(_058_),
    .Z(_042_));
 gf180mcu_fd_sc_mcu9t5v0__nand3_2 _377_ (.A1(_192_),
    .A2(_130_),
    .A3(_105_),
    .ZN(_176_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _378_ (.I(dac[15]),
    .ZN(_177_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _379_ (.A1(_177_),
    .A2(_186_),
    .B(_056_),
    .ZN(_178_));
 gf180mcu_fd_sc_mcu9t5v0__oai31_2 _380_ (.A1(comparator),
    .A2(_056_),
    .A3(_176_),
    .B(_178_),
    .ZN(_179_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _381_ (.A1(_190_),
    .A2(_044_),
    .B(dac[15]),
    .ZN(_180_));
 gf180mcu_fd_sc_mcu9t5v0__aoi221_2 _382_ (.A1(_050_),
    .A2(_179_),
    .B1(_180_),
    .B2(_176_),
    .C(_184_),
    .ZN(_043_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _383_ (.A1(\state[0] ),
    .A2(_054_),
    .Z(_005_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _384_ (.A1(_190_),
    .A2(_051_),
    .ZN(_181_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _385_ (.A1(_054_),
    .A2(_181_),
    .ZN(_006_));
 gf180mcu_fd_sc_mcu9t5v0__or2_2 _386_ (.A1(\state[1] ),
    .A2(_047_),
    .Z(_182_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _387_ (.A1(_054_),
    .A2(_182_),
    .Z(_007_));
 gf180mcu_fd_sc_mcu9t5v0__addh_1 _388_ (.A(_000_),
    .B(_001_),
    .CO(_002_),
    .S(_003_));
 gf180mcu_fd_sc_mcu9t5v0__addh_1 _389_ (.A(_000_),
    .B(_001_),
    .CO(_004_),
    .S(_195_));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \curr_bit[0]$_SDFFE_PN1P_  (.D(_010_),
    .CLK(clk),
    .Q(\curr_bit[0] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \curr_bit[1]$_SDFFE_PN1P_  (.D(_009_),
    .CLK(clk),
    .Q(\curr_bit[1] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \curr_bit[2]$_SDFFE_PN1P_  (.D(_008_),
    .CLK(clk),
    .Q(\curr_bit[2] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \curr_bit[3]$_SDFFE_PN1P_  (.D(_041_),
    .CLK(clk),
    .Q(\curr_bit[3] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[0]$_SDFFE_PN0P_  (.D(_040_),
    .CLK(clk),
    .Q(dac[0]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[10]$_SDFFE_PN0P_  (.D(_030_),
    .CLK(clk),
    .Q(dac[10]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[11]$_SDFFE_PN0P_  (.D(_029_),
    .CLK(clk),
    .Q(dac[11]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[12]$_SDFFE_PN0P_  (.D(_028_),
    .CLK(clk),
    .Q(dac[12]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[13]$_SDFFE_PN0P_  (.D(_027_),
    .CLK(clk),
    .Q(dac[13]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[14]$_SDFFE_PN0P_  (.D(_026_),
    .CLK(clk),
    .Q(dac[14]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[15]$_SDFFE_PN0P_  (.D(_043_),
    .CLK(clk),
    .Q(dac[15]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[1]$_SDFFE_PN0P_  (.D(_039_),
    .CLK(clk),
    .Q(dac[1]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[2]$_SDFFE_PN0P_  (.D(_038_),
    .CLK(clk),
    .Q(dac[2]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[3]$_SDFFE_PN0P_  (.D(_037_),
    .CLK(clk),
    .Q(dac[3]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[4]$_SDFFE_PN0P_  (.D(_036_),
    .CLK(clk),
    .Q(dac[4]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[5]$_SDFFE_PN0P_  (.D(_035_),
    .CLK(clk),
    .Q(dac[5]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[6]$_SDFFE_PN0P_  (.D(_034_),
    .CLK(clk),
    .Q(dac[6]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[7]$_SDFFE_PN0P_  (.D(_033_),
    .CLK(clk),
    .Q(dac[7]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[8]$_SDFFE_PN0P_  (.D(_032_),
    .CLK(clk),
    .Q(dac[8]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \dac[9]$_SDFFE_PN0P_  (.D(_031_),
    .CLK(clk),
    .Q(dac[9]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[0]$_DFFE_PP_  (.D(_025_),
    .CLK(clk),
    .Q(data_out[0]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[10]$_DFFE_PP_  (.D(_015_),
    .CLK(clk),
    .Q(data_out[10]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[11]$_DFFE_PP_  (.D(_014_),
    .CLK(clk),
    .Q(data_out[11]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[12]$_DFFE_PP_  (.D(_013_),
    .CLK(clk),
    .Q(data_out[12]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[13]$_DFFE_PP_  (.D(_012_),
    .CLK(clk),
    .Q(data_out[13]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[14]$_DFFE_PP_  (.D(_011_),
    .CLK(clk),
    .Q(data_out[14]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[15]$_DFFE_PP_  (.D(_042_),
    .CLK(clk),
    .Q(data_out[15]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[1]$_DFFE_PP_  (.D(_024_),
    .CLK(clk),
    .Q(data_out[1]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[2]$_DFFE_PP_  (.D(_023_),
    .CLK(clk),
    .Q(data_out[2]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[3]$_DFFE_PP_  (.D(_022_),
    .CLK(clk),
    .Q(data_out[3]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[4]$_DFFE_PP_  (.D(_021_),
    .CLK(clk),
    .Q(data_out[4]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[5]$_DFFE_PP_  (.D(_020_),
    .CLK(clk),
    .Q(data_out[5]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[6]$_DFFE_PP_  (.D(_019_),
    .CLK(clk),
    .Q(data_out[6]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[7]$_DFFE_PP_  (.D(_018_),
    .CLK(clk),
    .Q(data_out[7]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[8]$_DFFE_PP_  (.D(_017_),
    .CLK(clk),
    .Q(data_out[8]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \data_out[9]$_DFFE_PP_  (.D(_016_),
    .CLK(clk),
    .Q(data_out[9]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \state[0]$_DFF_P_  (.D(_006_),
    .CLK(clk),
    .Q(\state[0] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \state[1]$_DFF_P_  (.D(_007_),
    .CLK(clk),
    .Q(\state[1] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \state[2]$_DFF_P_  (.D(_005_),
    .CLK(clk),
    .Q(\state[2] ));
endmodule
