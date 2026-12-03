import Round2iRow00B0
import Round2iRow00B1
import Round2iRow01B0
import Round2iRow01B1
import Round2iRow02B0
import Round2iRow02B1
import Round2iRow03B0
import Round2iRow03B1
import Round2iRow04B0
import Round2iRow04B1
import Round2iRow05B0
import Round2iRow05B1
import Round2iRow06B0
import Round2iRow06B1
import Round2iRow07B0
import Round2iRow07B1
import Round2iRow08B0
import Round2iRow08B1
import Round2iRow09B0
import Round2iRow09B1
import Round2iRow10B0
import Round2iRow10B1
import Round2iRow11B0
import Round2iRow11B1
import Round2iRow12B0
import Round2iRow12B1
import Round2iRow13B0
import Round2iRow13B1
import Round2iRow14B0
import Round2iRow14B1
import Round2iRow15B0
import Round2iRow15B1
import Round2iRow16B0
import Round2iRow16B1
import Round2iRow17B0
import Round2iRow17B1
import Round2iRow18B0
import Round2iRow18B1
import Round2iRow19B0
import Round2iRow19B1
import Round2iRow20B0
import Round2iRow20B1
import Round2iRow21B0
import Round2iRow21B1
import Round2iRow22B0
import Round2iRow22B1
import Round2iRow23B0
import Round2iRow23B1
import Round2iRow24B0
import Round2iRow24B1
import Round2iRow25B0
import Round2iRow25B1
import Round2iRow26B0
import Round2iRow26B1
import Round2iRow27B0
import Round2iRow27B1
import Round2iRow28B0
import Round2iRow28B1
import Round2iRow29B0
import Round2iRow29B1
import Round2iRow30B0
import Round2iRow30B1
import Round2iRow31B0
import Round2iRow31B1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
theorem checked_point (s : Fin 32) : dualCheck physical (table s 0) (dir s 0) (1/128) 16 64 17 = true := by
  fin_cases s
  · exact checked0_0
  · exact checked1_0
  · exact checked2_0
  · exact checked3_0
  · exact checked4_0
  · exact checked5_0
  · exact checked6_0
  · exact checked7_0
  · exact checked8_0
  · exact checked9_0
  · exact checked10_0
  · exact checked11_0
  · exact checked12_0
  · exact checked13_0
  · exact checked14_0
  · exact checked15_0
  · exact checked16_0
  · exact checked17_0
  · exact checked18_0
  · exact checked19_0
  · exact checked20_0
  · exact checked21_0
  · exact checked22_0
  · exact checked23_0
  · exact checked24_0
  · exact checked25_0
  · exact checked26_0
  · exact checked27_0
  · exact checked28_0
  · exact checked29_0
  · exact checked30_0
  · exact checked31_0
#print axioms checked_point
theorem checked_tube (s : Fin 32) : dualCheck physical (table s 1) (dir s 1) (1/128) 16 64 18 = true := by
  fin_cases s
  · exact checked0_1
  · exact checked1_1
  · exact checked2_1
  · exact checked3_1
  · exact checked4_1
  · exact checked5_1
  · exact checked6_1
  · exact checked7_1
  · exact checked8_1
  · exact checked9_1
  · exact checked10_1
  · exact checked11_1
  · exact checked12_1
  · exact checked13_1
  · exact checked14_1
  · exact checked15_1
  · exact checked16_1
  · exact checked17_1
  · exact checked18_1
  · exact checked19_1
  · exact checked20_1
  · exact checked21_1
  · exact checked22_1
  · exact checked23_1
  · exact checked24_1
  · exact checked25_1
  · exact checked26_1
  · exact checked27_1
  · exact checked28_1
  · exact checked29_1
  · exact checked30_1
  · exact checked31_1
#print axioms checked_tube
end HopfSpec.Round2iArc
