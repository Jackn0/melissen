import T.Fast9.Unit6_39294
import T.Fast9.Unit6_39340
import T.Fast9.Unit6_39376
import T.Fast9.Unit6_39416
import T.Fast9.Unit6_39502
import T.Fast9.Unit6_39560
import T.Fast9.Unit6_39594
import T.Fast9.Unit6_39637
import T.Fast9.Unit6_39664
import T.Fast9.Unit6_39707
import T.Fast9.Unit6_39779
import T.Fast9.Unit6_39846
import T.Fast9.Unit6_39909
import T.Fast9.Unit6_39961
import T.Fast9.Unit6_39992
import T.Fast9.Unit6_40062
import T.Fast9.Unit6_40104
import T.Fast9.Unit6_j1
import T.Fast9.Unit6_40192
import T.Fast9.Unit6_40228
import T.Fast9.Unit6_40269
import T.Fast9.Unit6_40334
import T.Fast9.Unit6_40418
import T.Fast9.Unit6_40540
import T.Fast9.Unit6_40681
import T.Fast9.Unit6_40800
import T.Fast9.Unit6_40887
import T.Fast9.Unit6_40973
import T.Fast9.Unit6_41014
import T.Fast9.Unit6_41045
import T.Fast9.Unit6_41103
import T.Fast9.Unit6_41147
import T.Fast9.Unit6_41251
import T.Fast9.Unit6_41300
import T.Fast9.Unit6_j9
import T.Fast9.Unit6_41410
import T.Fast9.Unit6_j12
import T.Fast9.Unit6_41639
import T.Fast9.Unit6_41679
import T.Fast9.Unit6_41718
import T.Fast9.Unit6_41824
import T.Fast9.Unit6_41879
import T.Fast9.Unit6_j15
import T.Fast9.Unit6_j16
import T.Fast9.Unit6_42046
import T.Fast9.Unit6_42140
import T.Fast9.Unit6_j20
import T.Fast9.Unit6_42362
import T.Fast9.Unit6_42474
import T.Fast9.Unit6_j24
import T.Fast9.Unit6_42758
import T.Fast9.Unit6_42857
import T.Fast9.Unit6_42918
import T.Fast9.Unit6_42960
import T.Fast9.Unit6_43005
import T.Fast9.Unit6_43059
import T.Fast9.Unit6_43094
import T.Fast9.Unit6_43210
import T.Fast9.Unit6_43250
import T.Fast9.Unit6_43308
import T.Fast9.Unit6_43436
import T.Fast9.Unit6_43560
import T.Fast9.Unit6_43609
import T.Fast9.Unit6_j33

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9.Fast
open Malfatti MelissenBridge.Polygon
private def table6 : Lookup := (.pivot 0 (.pivot 44577327568870206042430664099526990626816 (.pivot 0 (.pivot 0 (.pivot 0 (.leaf f6_9) (.leaf f6_10)) (.pivot 0 (.leaf f6_11) (.leaf f6_12))) (.pivot 44577327568553298228076885207669513650176 (.pivot 44577327568553293392447393725447653031936 (.leaf f6_13) (.leaf f6_15)) (.pivot 0 (.leaf f6_17) (.leaf f6_18)))) (.pivot 0 (.pivot 0 (.pivot 0 (.leaf f6_20) (.leaf f6_21)) (.pivot 44577348337740727531684120871138131705856 (.leaf f6_22) (.leaf f6_24))) (.pivot 0 (.pivot 0 (.leaf f6_25) (.leaf f6_26)) (.pivot 45938457036237047246227105178879887671296 (.leaf f6_27) (.pivot 0 (.leaf f6_29) (.leaf f6_30)))))) (.pivot 0 (.pivot 133849048518752292142606683242639321850707968 (.pivot 0 (.pivot 0 (.leaf f6_31) (.leaf f6_32)) (.pivot 44646067724629799576463810152608825780207616 (.leaf f6_33) (.leaf f6_8))) (.pivot 0 (.pivot 0 (.leaf f6_1) (.leaf f6_2)) (.pivot 0 (.leaf f6_3) (.leaf f6_4)))) (.pivot 713668423680548493827371061609955237705023488 (.pivot 0 (.pivot 0 (.leaf f6_5) (.leaf f6_6)) (.pivot 356856500504058523557963939756099231748718592 (.leaf f6_7) (.leaf f6_14))) (.pivot 2854539962760257502844103623019861410897199104 (.pivot 1427292270033528751264328400113594663373373440 (.leaf f6_16) (.leaf f6_19)) (.pivot 5709036709280875761280390104903159425418657792 (.leaf f6_23) (.pivot 748288972162470812872578776957420148703159312711680 (.leaf f6_28) (.leaf f6_0)))))))
private theorem test6 : allBelow 9 (fun u => find u table6) 2 (Polygon.begin 6) = true := by decide +kernel
theorem enter6 {T : Triangle} {B : ℝ} (sol : book.done (Solved 9 T B)) : Safe 9 (Target 9 T B) (Polygon.begin 6) := by
  have h : invariant (Safe 9 (Target 9 T B)) table6 := (meet 0 (meet 44577327568870206042430664099526990626816 (meet 0 (meet 0 (meet 0 (joint6_9 sol) (joint6_10 sol)) (meet 0 (joint6_11 sol) (joint6_12 sol))) (meet 44577327568553298228076885207669513650176 (meet 44577327568553293392447393725447653031936 (joint6_13 sol) (joint6_15 sol)) (meet 0 (joint6_17 sol) (joint6_18 sol)))) (meet 0 (meet 0 (meet 0 (joint6_20 sol) (joint6_21 sol)) (meet 44577348337740727531684120871138131705856 (joint6_22 sol) (joint6_24 sol))) (meet 0 (meet 0 (joint6_25 sol) (joint6_26 sol)) (meet 45938457036237047246227105178879887671296 (joint6_27 sol) (meet 0 (joint6_29 sol) (joint6_30 sol)))))) (meet 0 (meet 133849048518752292142606683242639321850707968 (meet 0 (meet 0 (joint6_31 sol) (joint6_32 sol)) (meet 44646067724629799576463810152608825780207616 (joint6_33 sol) (joint6_8 sol))) (meet 0 (meet 0 (joint6_1 sol) (joint6_2 sol)) (meet 0 (joint6_3 sol) (joint6_4 sol)))) (meet 713668423680548493827371061609955237705023488 (meet 0 (meet 0 (joint6_5 sol) (joint6_6 sol)) (meet 356856500504058523557963939756099231748718592 (joint6_7 sol) (joint6_14 sol))) (meet 2854539962760257502844103623019861410897199104 (meet 1427292270033528751264328400113594663373373440 (joint6_16 sol) (joint6_19 sol)) (meet 5709036709280875761280390104903159425418657792 (joint6_23 sol) (meet 748288972162470812872578776957420148703159312711680 (joint6_28 sol) (joint6_0 sol)))))))
  exact outer h test6
end MelissenBridge.Graphs.C9.Fast
