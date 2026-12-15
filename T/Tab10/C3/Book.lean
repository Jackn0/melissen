import T.Tab10.C3.G196608
import T.Tab10.C3.G197494
import T.Tab10.C3.G198413
import T.Tab10.C3.G199341
import T.Tab10.C3.G200171
import T.Tab10.C3.G201146
import T.Tab10.C3.G202033
import T.Tab10.C3.G203055
import T.Tab10.C3.G204005

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
def chapter3 : Book := (.join 200171 (.join 198413 (.join 197494 sub196608 sub197494) (.join 199341 sub198413 sub199341)) (.join 202033 (.join 201146 sub200171 sub201146) (.join 203055 sub202033 (.join 204005 sub203055 sub204005))))

end MelissenBridge.Graphs.C10
