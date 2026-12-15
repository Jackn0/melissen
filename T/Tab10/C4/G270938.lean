import T.Edges10
import T.Accounts

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
def g270938 : Graph := [x48,x49,x50,x64,x66,x67,x82,x83,x84,x96,x97,x99,x112,x118,x128,x131,x135,x144,x147,x151,x152,x160,x163,x164,x179,x182,x184,x185,x198,x199,x200,x201,x203]
def g270939 : Graph := [x48,x49,x50,x64,x66,x67,x82,x83,x84,x96,x97,x99,x112,x118,x128,x131,x135,x144,x147,x151,x152,x160,x163,x164,x179,x182,x183,x184,x185,x195,x199,x200,x201,x203]
def g270940 : Graph := [x48,x49,x50,x64,x66,x67,x82,x83,x84,x96,x97,x99,x112,x115,x118,x128,x131,x144,x152,x160,x163,x164,x169,x179,x184,x186,x200,x201,x202,x203]
def g270941 : Graph := [x48,x49,x50,x64,x66,x67,x82,x83,x84,x96,x97,x99,x112,x115,x118,x128,x131,x144,x152,x160,x163,x164,x169,x179,x184,x185,x195,x201,x202,x203]
def g270942 : Graph := [x48,x49,x50,x64,x66,x67,x82,x83,x84,x96,x97,x99,x112,x115,x118,x128,x135,x144,x147,x152,x160,x163,x164,x179,x183,x184,x185,x195,x199,x200,x201,x203]
def g270943 : Graph := [x48,x49,x50,x64,x66,x67,x82,x83,x84,x96,x97,x99,x112,x115,x128,x131,x135,x144,x151,x152,x160,x163,x164,x168,x169,x179,x183,x184,x185,x186,x195,x199,x200,x201,x202,x203]
def g270944 : Graph := [x48,x49,x50,x64,x66,x67,x82,x83,x84,x96,x97,x99,x112,x115,x118,x128,x131,x134,x135,x144,x147,x151,x152,x160,x163,x167,x168,x169,x179,x182,x183,x184,x185,x186,x195,x198,x199,x200,x201,x202,x203]
def part270938 : Book := (.join 270941 (.join 270939 (.single g270938) (.join 270940 (.single g270939) (.single g270940))) (.join 270943 (.join 270942 (.single g270941) (.single g270942)) (.join 270944 (.single g270943) (.single g270944))))
def sub270938 : Book := part270938

end MelissenBridge.Graphs.C10
