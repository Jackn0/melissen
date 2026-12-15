import T.Pixels
namespace MelissenBridge.Graphs
def unpackEdges : ℕ → ℕ → Graph
  | 0, _ => []
  | i+1, m => (m%16,(m >>> 4)%16) :: unpackEdges i (m >>> 8)

open Cells Further
def unpackTiles : ℕ → ℕ → List Tile
  | 0, _ => []
  | i+1, m => tile m :: unpackTiles i (m >>> 384)
end MelissenBridge.Graphs
