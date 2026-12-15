import T.Tab8.Book
import T.Tab8.Bundle0
import T.Tab8.Bundle800
import T.Tab8.Bundle1600
import T.Tab8.Bundle2400
import T.Tab8.Bundle3200
import T.Tab8.Bundle4000
import T.Tab8.Bundle4800
import T.Tab8.Bundle5600
import T.Tab8.Bundle6400
import T.Tab8.Bundle7200
import T.Tab8.Bundle8000
import T.Tab8.Bundle8800
import T.Tab8.Bundle9600
import T.Tab8.Bundle10400
import T.Tab8.Bundle11200
import T.Tab8.Bundle12000
import T.Tab8.Bundle12800
import T.Tab8.Bundle13600
import T.Tab8.Bundle14400
import T.Tab8.Bundle15200
import T.Tab8.Bundle16000
import T.Tab8.Bundle16800
import T.Tab8.Bundle17600
import T.Tab8.Bundle18400
import T.Tab8.Bundle19200
import T.Tab8.Bundle20000
import T.Tab8.Bundle20800
import T.Tab8.Bundle21600
import T.Tab8.Bundle22400
import T.Tab8.Bundle23200
import T.Tab8.Bundle24000
import T.Tab8.Bundle24800
import T.Tab8.Bundle25600
import T.Tab8.Bundle26400
import T.Tab8.Bundle27200
import T.Tab8.Bundle28000
import T.Tab8.Bundle28800
import T.Tab8.Bundle29600
import T.Tab8.Bundle30400
import T.Tab8.Bundle31200
import T.Tab8.Bundle32000
import T.Tab8.Bundle32800
import T.Tab8.Bundle33600
import T.Tab8.Bundle34400
import T.Tab8.Bundle35200
import T.Tab8.Bundle36000
import T.Tab8.Bundle36800
import T.Tab8.Bundle37090
import T.Tab8.Bundle39832

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem solutions {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : book.done (Solved 8 T B) :=
  (Book.pair 37090 (Book.pair 18400 (Book.pair 8800 (Book.pair 4000 (Book.pair 1600 (Book.pair 800 (okSub0 o pay) (okSub800 o pay)) (Book.pair 2400 (okSub1600 o pay) (Book.pair 3200 (okSub2400 o pay) (okSub3200 o pay)))) (Book.pair 6400 (Book.pair 4800 (okSub4000 o pay) (Book.pair 5600 (okSub4800 o pay) (okSub5600 o pay))) (Book.pair 7200 (okSub6400 o pay) (Book.pair 8000 (okSub7200 o pay) (okSub8000 o pay))))) (Book.pair 13600 (Book.pair 11200 (Book.pair 9600 (okSub8800 o pay) (Book.pair 10400 (okSub9600 o pay) (okSub10400 o pay))) (Book.pair 12000 (okSub11200 o pay) (Book.pair 12800 (okSub12000 o pay) (okSub12800 o pay)))) (Book.pair 16000 (Book.pair 14400 (okSub13600 o pay) (Book.pair 15200 (okSub14400 o pay) (okSub15200 o pay))) (Book.pair 16800 (okSub16000 o pay) (Book.pair 17600 (okSub16800 o pay) (okSub17600 o pay)))))) (Book.pair 28000 (Book.pair 23200 (Book.pair 20800 (Book.pair 19200 (okSub18400 o pay) (Book.pair 20000 (okSub19200 o pay) (okSub20000 o pay))) (Book.pair 21600 (okSub20800 o pay) (Book.pair 22400 (okSub21600 o pay) (okSub22400 o pay)))) (Book.pair 25600 (Book.pair 24000 (okSub23200 o pay) (Book.pair 24800 (okSub24000 o pay) (okSub24800 o pay))) (Book.pair 26400 (okSub25600 o pay) (Book.pair 27200 (okSub26400 o pay) (okSub27200 o pay))))) (Book.pair 32800 (Book.pair 30400 (Book.pair 28800 (okSub28000 o pay) (Book.pair 29600 (okSub28800 o pay) (okSub29600 o pay))) (Book.pair 31200 (okSub30400 o pay) (Book.pair 32000 (okSub31200 o pay) (okSub32000 o pay)))) (Book.pair 35200 (Book.pair 33600 (okSub32800 o pay) (Book.pair 34400 (okSub33600 o pay) (okSub34400 o pay))) (Book.pair 36000 (okSub35200 o pay) (Book.pair 36800 (okSub36000 o pay) (okSub36800 o pay))))))) (Book.pair 39832 (okSub37090 pay) (okSub39832 o pay)))

end MelissenBridge.Graphs.C8
