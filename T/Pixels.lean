import T.Finance
namespace MelissenBridge.Further
open Cells

def pixel (w : ℕ) : Pixel :=
  ⟨w % 4294967296, (w >>> 32) % 4294967296, (w >>> 64) % 4294967296⟩

def tile (w : ℕ) : Tile :=
  ⟨pixel w, pixel (w >>> 96), pixel (w >>> 192), pixel (w >>> 288)⟩

end MelissenBridge.Further
