import Six.Tab6.Book
import Six.Symbolic

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C6
open Malfatti Coding Coding.Tab6

open MelissenBridge.Model
private theorem one4 (T : Triangle) {g : Graph} {p : Plan} (h : planOK 6 g p = true) :
    (Book.single g).done (Solved 6 T (goal T 6)) := planned T (by decide) h
def planS1152 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1152 : planOK 6 g1152 planS1152 = true := by decide +kernel
def planS1153 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1153 : planOK 6 g1153 planS1153 = true := by decide +kernel
def planS1154 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1154 : planOK 6 g1154 planS1154 = true := by decide +kernel
def planS1155 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1155 : planOK 6 g1155 planS1155 = true := by decide +kernel
def planS1156 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1156 : planOK 6 g1156 planS1156 = true := by decide +kernel
def planS1157 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1157 : planOK 6 g1157 planS1157 = true := by decide +kernel
def planS1158 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1158 : planOK 6 g1158 planS1158 = true := by decide +kernel
def planS1159 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1159 : planOK 6 g1159 planS1159 = true := by decide +kernel
def planS1160 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1160 : planOK 6 g1160 planS1160 = true := by decide +kernel
def planS1161 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1161 : planOK 6 g1161 planS1161 = true := by decide +kernel
def planS1162 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1162 : planOK 6 g1162 planS1162 = true := by decide +kernel
def planS1163 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1163 : planOK 6 g1163 planS1163 = true := by decide +kernel
def planS1164 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1164 : planOK 6 g1164 planS1164 = true := by decide +kernel
def planS1165 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1165 : planOK 6 g1165 planS1165 = true := by decide +kernel
def planS1166 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1166 : planOK 6 g1166 planS1166 = true := by decide +kernel
def planS1167 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1167 : planOK 6 g1167 planS1167 = true := by decide +kernel
theorem sym1152 (T : Triangle) : part1152.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1160 (Book.pair 1156 (Book.pair 1154 (Book.pair 1153 (one4 T ok1152) (one4 T ok1153)) (Book.pair 1155 (one4 T ok1154) (one4 T ok1155))) (Book.pair 1158 (Book.pair 1157 (one4 T ok1156) (one4 T ok1157)) (Book.pair 1159 (one4 T ok1158) (one4 T ok1159)))) (Book.pair 1164 (Book.pair 1162 (Book.pair 1161 (one4 T ok1160) (one4 T ok1161)) (Book.pair 1163 (one4 T ok1162) (one4 T ok1163))) (Book.pair 1166 (Book.pair 1165 (one4 T ok1164) (one4 T ok1165)) (Book.pair 1167 (one4 T ok1166) (one4 T ok1167)))))
def planS1168 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1168 : planOK 6 g1168 planS1168 = true := by decide +kernel
def planS1169 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1169 : planOK 6 g1169 planS1169 = true := by decide +kernel
def planS1170 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1170 : planOK 6 g1170 planS1170 = true := by decide +kernel
def planS1171 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1171 : planOK 6 g1171 planS1171 = true := by decide +kernel
def planS1172 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1172 : planOK 6 g1172 planS1172 = true := by decide +kernel
def planS1173 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1173 : planOK 6 g1173 planS1173 = true := by decide +kernel
def planS1174 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1174 : planOK 6 g1174 planS1174 = true := by decide +kernel
def planS1175 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1175 : planOK 6 g1175 planS1175 = true := by decide +kernel
def planS1176 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1176 : planOK 6 g1176 planS1176 = true := by decide +kernel
def planS1177 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1177 : planOK 6 g1177 planS1177 = true := by decide +kernel
def planS1178 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1178 : planOK 6 g1178 planS1178 = true := by decide +kernel
def planS1179 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1179 : planOK 6 g1179 planS1179 = true := by decide +kernel
def planS1180 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1180 : planOK 6 g1180 planS1180 = true := by decide +kernel
def planS1181 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1181 : planOK 6 g1181 planS1181 = true := by decide +kernel
def planS1182 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1182 : planOK 6 g1182 planS1182 = true := by decide +kernel
def planS1183 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1183 : planOK 6 g1183 planS1183 = true := by decide +kernel
theorem sym1168 (T : Triangle) : part1168.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1176 (Book.pair 1172 (Book.pair 1170 (Book.pair 1169 (one4 T ok1168) (one4 T ok1169)) (Book.pair 1171 (one4 T ok1170) (one4 T ok1171))) (Book.pair 1174 (Book.pair 1173 (one4 T ok1172) (one4 T ok1173)) (Book.pair 1175 (one4 T ok1174) (one4 T ok1175)))) (Book.pair 1180 (Book.pair 1178 (Book.pair 1177 (one4 T ok1176) (one4 T ok1177)) (Book.pair 1179 (one4 T ok1178) (one4 T ok1179))) (Book.pair 1182 (Book.pair 1181 (one4 T ok1180) (one4 T ok1181)) (Book.pair 1183 (one4 T ok1182) (one4 T ok1183)))))
def planS1184 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1184 : planOK 6 g1184 planS1184 = true := by decide +kernel
def planS1185 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1185 : planOK 6 g1185 planS1185 = true := by decide +kernel
def planS1186 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1186 : planOK 6 g1186 planS1186 = true := by decide +kernel
def planS1187 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1187 : planOK 6 g1187 planS1187 = true := by decide +kernel
def planS1188 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1188 : planOK 6 g1188 planS1188 = true := by decide +kernel
def planS1189 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1189 : planOK 6 g1189 planS1189 = true := by decide +kernel
def planS1190 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1190 : planOK 6 g1190 planS1190 = true := by decide +kernel
def planS1191 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1191 : planOK 6 g1191 planS1191 = true := by decide +kernel
def planS1192 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1192 : planOK 6 g1192 planS1192 = true := by decide +kernel
def planS1193 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1193 : planOK 6 g1193 planS1193 = true := by decide +kernel
def planS1194 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1194 : planOK 6 g1194 planS1194 = true := by decide +kernel
def planS1195 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1195 : planOK 6 g1195 planS1195 = true := by decide +kernel
def planS1196 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1196 : planOK 6 g1196 planS1196 = true := by decide +kernel
def planS1197 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1197 : planOK 6 g1197 planS1197 = true := by decide +kernel
def planS1198 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1198 : planOK 6 g1198 planS1198 = true := by decide +kernel
def planS1199 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1199 : planOK 6 g1199 planS1199 = true := by decide +kernel
theorem sym1184 (T : Triangle) : part1184.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1192 (Book.pair 1188 (Book.pair 1186 (Book.pair 1185 (one4 T ok1184) (one4 T ok1185)) (Book.pair 1187 (one4 T ok1186) (one4 T ok1187))) (Book.pair 1190 (Book.pair 1189 (one4 T ok1188) (one4 T ok1189)) (Book.pair 1191 (one4 T ok1190) (one4 T ok1191)))) (Book.pair 1196 (Book.pair 1194 (Book.pair 1193 (one4 T ok1192) (one4 T ok1193)) (Book.pair 1195 (one4 T ok1194) (one4 T ok1195))) (Book.pair 1198 (Book.pair 1197 (one4 T ok1196) (one4 T ok1197)) (Book.pair 1199 (one4 T ok1198) (one4 T ok1199)))))
def planS1200 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1200 : planOK 6 g1200 planS1200 = true := by decide +kernel
def planS1201 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1201 : planOK 6 g1201 planS1201 = true := by decide +kernel
def planS1202 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1202 : planOK 6 g1202 planS1202 = true := by decide +kernel
def planS1203 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1203 : planOK 6 g1203 planS1203 = true := by decide +kernel
def planS1204 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1204 : planOK 6 g1204 planS1204 = true := by decide +kernel
def planS1205 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1205 : planOK 6 g1205 planS1205 = true := by decide +kernel
def planS1206 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1206 : planOK 6 g1206 planS1206 = true := by decide +kernel
def planS1207 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1207 : planOK 6 g1207 planS1207 = true := by decide +kernel
def planS1208 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1208 : planOK 6 g1208 planS1208 = true := by decide +kernel
def planS1209 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1209 : planOK 6 g1209 planS1209 = true := by decide +kernel
def planS1210 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1210 : planOK 6 g1210 planS1210 = true := by decide +kernel
def planS1211 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1211 : planOK 6 g1211 planS1211 = true := by decide +kernel
def planS1212 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1212 : planOK 6 g1212 planS1212 = true := by decide +kernel
def planS1213 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1213 : planOK 6 g1213 planS1213 = true := by decide +kernel
def planS1214 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1214 : planOK 6 g1214 planS1214 = true := by decide +kernel
def planS1215 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1215 : planOK 6 g1215 planS1215 = true := by decide +kernel
theorem sym1200 (T : Triangle) : part1200.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1208 (Book.pair 1204 (Book.pair 1202 (Book.pair 1201 (one4 T ok1200) (one4 T ok1201)) (Book.pair 1203 (one4 T ok1202) (one4 T ok1203))) (Book.pair 1206 (Book.pair 1205 (one4 T ok1204) (one4 T ok1205)) (Book.pair 1207 (one4 T ok1206) (one4 T ok1207)))) (Book.pair 1212 (Book.pair 1210 (Book.pair 1209 (one4 T ok1208) (one4 T ok1209)) (Book.pair 1211 (one4 T ok1210) (one4 T ok1211))) (Book.pair 1214 (Book.pair 1213 (one4 T ok1212) (one4 T ok1213)) (Book.pair 1215 (one4 T ok1214) (one4 T ok1215)))))
def planS1216 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1216 : planOK 6 g1216 planS1216 = true := by decide +kernel
def planS1217 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1217 : planOK 6 g1217 planS1217 = true := by decide +kernel
def planS1218 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1218 : planOK 6 g1218 planS1218 = true := by decide +kernel
def planS1219 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1219 : planOK 6 g1219 planS1219 = true := by decide +kernel
def planS1220 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1220 : planOK 6 g1220 planS1220 = true := by decide +kernel
def planS1221 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1221 : planOK 6 g1221 planS1221 = true := by decide +kernel
def planS1222 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1222 : planOK 6 g1222 planS1222 = true := by decide +kernel
def planS1223 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1223 : planOK 6 g1223 planS1223 = true := by decide +kernel
def planS1224 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1224 : planOK 6 g1224 planS1224 = true := by decide +kernel
def planS1225 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1225 : planOK 6 g1225 planS1225 = true := by decide +kernel
def planS1226 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1226 : planOK 6 g1226 planS1226 = true := by decide +kernel
def planS1227 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1227 : planOK 6 g1227 planS1227 = true := by decide +kernel
def planS1228 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1228 : planOK 6 g1228 planS1228 = true := by decide +kernel
def planS1229 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1229 : planOK 6 g1229 planS1229 = true := by decide +kernel
def planS1230 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1230 : planOK 6 g1230 planS1230 = true := by decide +kernel
def planS1231 : Plan := ⟨5,0,0,[.root,.stem 0 4,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2]⟩
private theorem ok1231 : planOK 6 g1231 planS1231 = true := by decide +kernel
theorem sym1216 (T : Triangle) : part1216.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1224 (Book.pair 1220 (Book.pair 1218 (Book.pair 1217 (one4 T ok1216) (one4 T ok1217)) (Book.pair 1219 (one4 T ok1218) (one4 T ok1219))) (Book.pair 1222 (Book.pair 1221 (one4 T ok1220) (one4 T ok1221)) (Book.pair 1223 (one4 T ok1222) (one4 T ok1223)))) (Book.pair 1228 (Book.pair 1226 (Book.pair 1225 (one4 T ok1224) (one4 T ok1225)) (Book.pair 1227 (one4 T ok1226) (one4 T ok1227))) (Book.pair 1230 (Book.pair 1229 (one4 T ok1228) (one4 T ok1229)) (Book.pair 1231 (one4 T ok1230) (one4 T ok1231)))))
def planS1232 : Plan := ⟨4,0,0,[.root,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 3 false]⟩
private theorem ok1232 : planOK 6 g1232 planS1232 = true := by decide +kernel
def planS1233 : Plan := ⟨4,0,0,[.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false]⟩
private theorem ok1233 : planOK 6 g1233 planS1233 = true := by decide +kernel
def planS1234 : Plan := ⟨4,0,0,[.root,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false]⟩
private theorem ok1234 : planOK 6 g1234 planS1234 = true := by decide +kernel
def planS1235 : Plan := ⟨4,0,0,[.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false]⟩
private theorem ok1235 : planOK 6 g1235 planS1235 = true := by decide +kernel
def planS1236 : Plan := ⟨3,0,0,[.root,.stem 0 0,.stem 0 1,.stem 0 2,.aux 0 2 false,.aux 0 2 false]⟩
private theorem ok1236 : planOK 6 g1236 planS1236 = true := by decide +kernel
def planS1237 : Plan := ⟨3,0,0,[.root,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false,.aux 0 2 false]⟩
private theorem ok1237 : planOK 6 g1237 planS1237 = true := by decide +kernel
def planS1238 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 false,.aux 0 2 false]⟩
private theorem ok1238 : planOK 6 g1238 planS1238 = true := by decide +kernel
def planS1239 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 2 false,.aux 0 1 false]⟩
private theorem ok1239 : planOK 6 g1239 planS1239 = true := by decide +kernel
def planS1240 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1240 : planOK 6 g1240 planS1240 = true := by decide +kernel
def planS1241 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1241 : planOK 6 g1241 planS1241 = true := by decide +kernel
def planS1242 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false]⟩
private theorem ok1242 : planOK 6 g1242 planS1242 = true := by decide +kernel
def planS1243 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1243 : planOK 6 g1243 planS1243 = true := by decide +kernel
def planS1244 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1244 : planOK 6 g1244 planS1244 = true := by decide +kernel
def planS1245 : Plan := ⟨2,0,0,[.root,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1245 : planOK 6 g1245 planS1245 = true := by decide +kernel
def planS1246 : Plan := ⟨2,0,0,[.root,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1246 : planOK 6 g1246 planS1246 = true := by decide +kernel
def planS1247 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1247 : planOK 6 g1247 planS1247 = true := by decide +kernel
theorem sym1232 (T : Triangle) : part1232.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1240 (Book.pair 1236 (Book.pair 1234 (Book.pair 1233 (one4 T ok1232) (one4 T ok1233)) (Book.pair 1235 (one4 T ok1234) (one4 T ok1235))) (Book.pair 1238 (Book.pair 1237 (one4 T ok1236) (one4 T ok1237)) (Book.pair 1239 (one4 T ok1238) (one4 T ok1239)))) (Book.pair 1244 (Book.pair 1242 (Book.pair 1241 (one4 T ok1240) (one4 T ok1241)) (Book.pair 1243 (one4 T ok1242) (one4 T ok1243))) (Book.pair 1246 (Book.pair 1245 (one4 T ok1244) (one4 T ok1245)) (Book.pair 1247 (one4 T ok1246) (one4 T ok1247)))))
def planS1248 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false,.aux 0 0 false]⟩
private theorem ok1248 : planOK 6 g1248 planS1248 = true := by decide +kernel
def planS1249 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1249 : planOK 6 g1249 planS1249 = true := by decide +kernel
def planS1250 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1250 : planOK 6 g1250 planS1250 = true := by decide +kernel
def planS1251 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1251 : planOK 6 g1251 planS1251 = true := by decide +kernel
def planS1252 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1252 : planOK 6 g1252 planS1252 = true := by decide +kernel
def planS1253 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1253 : planOK 6 g1253 planS1253 = true := by decide +kernel
def planS1254 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1254 : planOK 6 g1254 planS1254 = true := by decide +kernel
def planS1255 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1255 : planOK 6 g1255 planS1255 = true := by decide +kernel
def planS1256 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1256 : planOK 6 g1256 planS1256 = true := by decide +kernel
def planS1257 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1257 : planOK 6 g1257 planS1257 = true := by decide +kernel
def planS1258 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1258 : planOK 6 g1258 planS1258 = true := by decide +kernel
def planS1259 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1259 : planOK 6 g1259 planS1259 = true := by decide +kernel
def planS1260 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1260 : planOK 6 g1260 planS1260 = true := by decide +kernel
def planS1261 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1261 : planOK 6 g1261 planS1261 = true := by decide +kernel
def planS1262 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1262 : planOK 6 g1262 planS1262 = true := by decide +kernel
def planS1263 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1263 : planOK 6 g1263 planS1263 = true := by decide +kernel
theorem sym1248 (T : Triangle) : part1248.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1256 (Book.pair 1252 (Book.pair 1250 (Book.pair 1249 (one4 T ok1248) (one4 T ok1249)) (Book.pair 1251 (one4 T ok1250) (one4 T ok1251))) (Book.pair 1254 (Book.pair 1253 (one4 T ok1252) (one4 T ok1253)) (Book.pair 1255 (one4 T ok1254) (one4 T ok1255)))) (Book.pair 1260 (Book.pair 1258 (Book.pair 1257 (one4 T ok1256) (one4 T ok1257)) (Book.pair 1259 (one4 T ok1258) (one4 T ok1259))) (Book.pair 1262 (Book.pair 1261 (one4 T ok1260) (one4 T ok1261)) (Book.pair 1263 (one4 T ok1262) (one4 T ok1263)))))
def planS1264 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1264 : planOK 6 g1264 planS1264 = true := by decide +kernel
def planS1265 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1265 : planOK 6 g1265 planS1265 = true := by decide +kernel
def planS1266 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1266 : planOK 6 g1266 planS1266 = true := by decide +kernel
def planS1267 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1267 : planOK 6 g1267 planS1267 = true := by decide +kernel
def planS1268 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1268 : planOK 6 g1268 planS1268 = true := by decide +kernel
def planS1269 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1269 : planOK 6 g1269 planS1269 = true := by decide +kernel
def planS1270 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1270 : planOK 6 g1270 planS1270 = true := by decide +kernel
def planS1271 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1271 : planOK 6 g1271 planS1271 = true := by decide +kernel
def planS1272 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1272 : planOK 6 g1272 planS1272 = true := by decide +kernel
def planS1273 : Plan := ⟨4,0,0,[.root,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 3 true]⟩
private theorem ok1273 : planOK 6 g1273 planS1273 = true := by decide +kernel
def planS1274 : Plan := ⟨4,0,0,[.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true]⟩
private theorem ok1274 : planOK 6 g1274 planS1274 = true := by decide +kernel
def planS1275 : Plan := ⟨4,0,0,[.root,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true]⟩
private theorem ok1275 : planOK 6 g1275 planS1275 = true := by decide +kernel
def planS1276 : Plan := ⟨4,0,0,[.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]⟩
private theorem ok1276 : planOK 6 g1276 planS1276 = true := by decide +kernel
def planS1277 : Plan := ⟨3,0,0,[.root,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false,.aux 0 2 true]⟩
private theorem ok1277 : planOK 6 g1277 planS1277 = true := by decide +kernel
def planS1278 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 false,.aux 0 2 true]⟩
private theorem ok1278 : planOK 6 g1278 planS1278 = true := by decide +kernel
def planS1279 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 2 false,.aux 0 0 true]⟩
private theorem ok1279 : planOK 6 g1279 planS1279 = true := by decide +kernel
theorem sym1264 (T : Triangle) : part1264.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1272 (Book.pair 1268 (Book.pair 1266 (Book.pair 1265 (one4 T ok1264) (one4 T ok1265)) (Book.pair 1267 (one4 T ok1266) (one4 T ok1267))) (Book.pair 1270 (Book.pair 1269 (one4 T ok1268) (one4 T ok1269)) (Book.pair 1271 (one4 T ok1270) (one4 T ok1271)))) (Book.pair 1276 (Book.pair 1274 (Book.pair 1273 (one4 T ok1272) (one4 T ok1273)) (Book.pair 1275 (one4 T ok1274) (one4 T ok1275))) (Book.pair 1278 (Book.pair 1277 (one4 T ok1276) (one4 T ok1277)) (Book.pair 1279 (one4 T ok1278) (one4 T ok1279)))))
def planS1280 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 2 false,.aux 0 1 true]⟩
private theorem ok1280 : planOK 6 g1280 planS1280 = true := by decide +kernel
def planS1281 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 2 true]⟩
private theorem ok1281 : planOK 6 g1281 planS1281 = true := by decide +kernel
def planS1282 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 true]⟩
private theorem ok1282 : planOK 6 g1282 planS1282 = true := by decide +kernel
def planS1283 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok1283 : planOK 6 g1283 planS1283 = true := by decide +kernel
def planS1284 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true]⟩
private theorem ok1284 : planOK 6 g1284 planS1284 = true := by decide +kernel
def planS1285 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true]⟩
private theorem ok1285 : planOK 6 g1285 planS1285 = true := by decide +kernel
def planS1286 : Plan := ⟨3,0,0,[.root,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false,.aux 0 2 false]⟩
private theorem ok1286 : planOK 6 g1286 planS1286 = true := by decide +kernel
def planS1287 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1287 : planOK 6 g1287 planS1287 = true := by decide +kernel
def planS1288 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1288 : planOK 6 g1288 planS1288 = true := by decide +kernel
def planS1289 : Plan := ⟨2,0,0,[.root,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false,.aux 0 1 true]⟩
private theorem ok1289 : planOK 6 g1289 planS1289 = true := by decide +kernel
def planS1290 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok1290 : planOK 6 g1290 planS1290 = true := by decide +kernel
def planS1291 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 1 true]⟩
private theorem ok1291 : planOK 6 g1291 planS1291 = true := by decide +kernel
def planS1292 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false,.aux 0 0 true]⟩
private theorem ok1292 : planOK 6 g1292 planS1292 = true := by decide +kernel
def planS1293 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false,.aux 0 1 true]⟩
private theorem ok1293 : planOK 6 g1293 planS1293 = true := by decide +kernel
def planS1294 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok1294 : planOK 6 g1294 planS1294 = true := by decide +kernel
def planS1295 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 1 true]⟩
private theorem ok1295 : planOK 6 g1295 planS1295 = true := by decide +kernel
theorem sym1280 (T : Triangle) : part1280.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1288 (Book.pair 1284 (Book.pair 1282 (Book.pair 1281 (one4 T ok1280) (one4 T ok1281)) (Book.pair 1283 (one4 T ok1282) (one4 T ok1283))) (Book.pair 1286 (Book.pair 1285 (one4 T ok1284) (one4 T ok1285)) (Book.pair 1287 (one4 T ok1286) (one4 T ok1287)))) (Book.pair 1292 (Book.pair 1290 (Book.pair 1289 (one4 T ok1288) (one4 T ok1289)) (Book.pair 1291 (one4 T ok1290) (one4 T ok1291))) (Book.pair 1294 (Book.pair 1293 (one4 T ok1292) (one4 T ok1293)) (Book.pair 1295 (one4 T ok1294) (one4 T ok1295)))))
def planS1296 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false,.aux 0 0 true]⟩
private theorem ok1296 : planOK 6 g1296 planS1296 = true := by decide +kernel
def planS1297 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false,.aux 0 0 true]⟩
private theorem ok1297 : planOK 6 g1297 planS1297 = true := by decide +kernel
def planS1298 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false,.aux 0 1 true]⟩
private theorem ok1298 : planOK 6 g1298 planS1298 = true := by decide +kernel
def planS1299 : Plan := ⟨2,0,0,[.root,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1299 : planOK 6 g1299 planS1299 = true := by decide +kernel
def planS1300 : Plan := ⟨2,0,0,[.root,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1300 : planOK 6 g1300 planS1300 = true := by decide +kernel
def planS1301 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1301 : planOK 6 g1301 planS1301 = true := by decide +kernel
def planS1302 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1302 : planOK 6 g1302 planS1302 = true := by decide +kernel
def planS1303 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1303 : planOK 6 g1303 planS1303 = true := by decide +kernel
def planS1304 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1304 : planOK 6 g1304 planS1304 = true := by decide +kernel
def planS1305 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1305 : planOK 6 g1305 planS1305 = true := by decide +kernel
def planS1306 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1306 : planOK 6 g1306 planS1306 = true := by decide +kernel
def planS1307 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1307 : planOK 6 g1307 planS1307 = true := by decide +kernel
def planS1308 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1308 : planOK 6 g1308 planS1308 = true := by decide +kernel
def planS1309 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1309 : planOK 6 g1309 planS1309 = true := by decide +kernel
def planS1310 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1310 : planOK 6 g1310 planS1310 = true := by decide +kernel
def planS1311 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok1311 : planOK 6 g1311 planS1311 = true := by decide +kernel
theorem sym1296 (T : Triangle) : part1296.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1304 (Book.pair 1300 (Book.pair 1298 (Book.pair 1297 (one4 T ok1296) (one4 T ok1297)) (Book.pair 1299 (one4 T ok1298) (one4 T ok1299))) (Book.pair 1302 (Book.pair 1301 (one4 T ok1300) (one4 T ok1301)) (Book.pair 1303 (one4 T ok1302) (one4 T ok1303)))) (Book.pair 1308 (Book.pair 1306 (Book.pair 1305 (one4 T ok1304) (one4 T ok1305)) (Book.pair 1307 (one4 T ok1306) (one4 T ok1307))) (Book.pair 1310 (Book.pair 1309 (one4 T ok1308) (one4 T ok1309)) (Book.pair 1311 (one4 T ok1310) (one4 T ok1311)))))
def planS1312 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok1312 : planOK 6 g1312 planS1312 = true := by decide +kernel
def planS1313 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok1313 : planOK 6 g1313 planS1313 = true := by decide +kernel
def planS1314 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok1314 : planOK 6 g1314 planS1314 = true := by decide +kernel
def planS1315 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok1315 : planOK 6 g1315 planS1315 = true := by decide +kernel
def planS1316 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1316 : planOK 6 g1316 planS1316 = true := by decide +kernel
def planS1317 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1317 : planOK 6 g1317 planS1317 = true := by decide +kernel
def planS1318 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1318 : planOK 6 g1318 planS1318 = true := by decide +kernel
def planS1319 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1319 : planOK 6 g1319 planS1319 = true := by decide +kernel
def planS1320 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1320 : planOK 6 g1320 planS1320 = true := by decide +kernel
def planS1321 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1321 : planOK 6 g1321 planS1321 = true := by decide +kernel
def planS1322 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1322 : planOK 6 g1322 planS1322 = true := by decide +kernel
def planS1323 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1323 : planOK 6 g1323 planS1323 = true := by decide +kernel
def planS1324 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1324 : planOK 6 g1324 planS1324 = true := by decide +kernel
def planS1325 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1325 : planOK 6 g1325 planS1325 = true := by decide +kernel
def planS1326 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1326 : planOK 6 g1326 planS1326 = true := by decide +kernel
def planS1327 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1327 : planOK 6 g1327 planS1327 = true := by decide +kernel
theorem sym1312 (T : Triangle) : part1312.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1320 (Book.pair 1316 (Book.pair 1314 (Book.pair 1313 (one4 T ok1312) (one4 T ok1313)) (Book.pair 1315 (one4 T ok1314) (one4 T ok1315))) (Book.pair 1318 (Book.pair 1317 (one4 T ok1316) (one4 T ok1317)) (Book.pair 1319 (one4 T ok1318) (one4 T ok1319)))) (Book.pair 1324 (Book.pair 1322 (Book.pair 1321 (one4 T ok1320) (one4 T ok1321)) (Book.pair 1323 (one4 T ok1322) (one4 T ok1323))) (Book.pair 1326 (Book.pair 1325 (one4 T ok1324) (one4 T ok1325)) (Book.pair 1327 (one4 T ok1326) (one4 T ok1327)))))
def planS1328 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1328 : planOK 6 g1328 planS1328 = true := by decide +kernel
def planS1329 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1329 : planOK 6 g1329 planS1329 = true := by decide +kernel
def planS1330 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1330 : planOK 6 g1330 planS1330 = true := by decide +kernel
def planS1331 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1331 : planOK 6 g1331 planS1331 = true := by decide +kernel
def planS1332 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1332 : planOK 6 g1332 planS1332 = true := by decide +kernel
def planS1333 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1333 : planOK 6 g1333 planS1333 = true := by decide +kernel
def planS1334 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1334 : planOK 6 g1334 planS1334 = true := by decide +kernel
def planS1335 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1335 : planOK 6 g1335 planS1335 = true := by decide +kernel
def planS1336 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1336 : planOK 6 g1336 planS1336 = true := by decide +kernel
def planS1337 : Plan := ⟨3,0,0,[.root,.stem 0 0,.stem 0 1,.stem 0 2,.aux 0 2 true,.aux 0 2 true]⟩
private theorem ok1337 : planOK 6 g1337 planS1337 = true := by decide +kernel
def planS1338 : Plan := ⟨3,0,0,[.root,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true,.aux 0 2 true]⟩
private theorem ok1338 : planOK 6 g1338 planS1338 = true := by decide +kernel
def planS1339 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 2 true]⟩
private theorem ok1339 : planOK 6 g1339 planS1339 = true := by decide +kernel
def planS1340 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 2 true,.aux 0 1 true]⟩
private theorem ok1340 : planOK 6 g1340 planS1340 = true := by decide +kernel
def planS1341 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1341 : planOK 6 g1341 planS1341 = true := by decide +kernel
def planS1342 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1342 : planOK 6 g1342 planS1342 = true := by decide +kernel
def planS1343 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true]⟩
private theorem ok1343 : planOK 6 g1343 planS1343 = true := by decide +kernel
theorem sym1328 (T : Triangle) : part1328.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1336 (Book.pair 1332 (Book.pair 1330 (Book.pair 1329 (one4 T ok1328) (one4 T ok1329)) (Book.pair 1331 (one4 T ok1330) (one4 T ok1331))) (Book.pair 1334 (Book.pair 1333 (one4 T ok1332) (one4 T ok1333)) (Book.pair 1335 (one4 T ok1334) (one4 T ok1335)))) (Book.pair 1340 (Book.pair 1338 (Book.pair 1337 (one4 T ok1336) (one4 T ok1337)) (Book.pair 1339 (one4 T ok1338) (one4 T ok1339))) (Book.pair 1342 (Book.pair 1341 (one4 T ok1340) (one4 T ok1341)) (Book.pair 1343 (one4 T ok1342) (one4 T ok1343)))))
def planS1344 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1344 : planOK 6 g1344 planS1344 = true := by decide +kernel
def planS1345 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1345 : planOK 6 g1345 planS1345 = true := by decide +kernel
def planS1346 : Plan := ⟨3,0,0,[.root,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true,.aux 0 2 true]⟩
private theorem ok1346 : planOK 6 g1346 planS1346 = true := by decide +kernel
def planS1347 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1347 : planOK 6 g1347 planS1347 = true := by decide +kernel
def planS1348 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1348 : planOK 6 g1348 planS1348 = true := by decide +kernel
def planS1349 : Plan := ⟨2,0,0,[.root,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1349 : planOK 6 g1349 planS1349 = true := by decide +kernel
def planS1350 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1350 : planOK 6 g1350 planS1350 = true := by decide +kernel
def planS1351 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 1 true]⟩
private theorem ok1351 : planOK 6 g1351 planS1351 = true := by decide +kernel
def planS1352 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1352 : planOK 6 g1352 planS1352 = true := by decide +kernel
def planS1353 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1353 : planOK 6 g1353 planS1353 = true := by decide +kernel
def planS1354 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1354 : planOK 6 g1354 planS1354 = true := by decide +kernel
def planS1355 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1355 : planOK 6 g1355 planS1355 = true := by decide +kernel
def planS1356 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true,.aux 0 1 true]⟩
private theorem ok1356 : planOK 6 g1356 planS1356 = true := by decide +kernel
def planS1357 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1357 : planOK 6 g1357 planS1357 = true := by decide +kernel
def planS1358 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1358 : planOK 6 g1358 planS1358 = true := by decide +kernel
def planS1359 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 false]⟩
private theorem ok1359 : planOK 6 g1359 planS1359 = true := by decide +kernel
theorem sym1344 (T : Triangle) : part1344.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1352 (Book.pair 1348 (Book.pair 1346 (Book.pair 1345 (one4 T ok1344) (one4 T ok1345)) (Book.pair 1347 (one4 T ok1346) (one4 T ok1347))) (Book.pair 1350 (Book.pair 1349 (one4 T ok1348) (one4 T ok1349)) (Book.pair 1351 (one4 T ok1350) (one4 T ok1351)))) (Book.pair 1356 (Book.pair 1354 (Book.pair 1353 (one4 T ok1352) (one4 T ok1353)) (Book.pair 1355 (one4 T ok1354) (one4 T ok1355))) (Book.pair 1358 (Book.pair 1357 (one4 T ok1356) (one4 T ok1357)) (Book.pair 1359 (one4 T ok1358) (one4 T ok1359)))))
def planS1360 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1360 : planOK 6 g1360 planS1360 = true := by decide +kernel
def planS1361 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true,.aux 0 0 false]⟩
private theorem ok1361 : planOK 6 g1361 planS1361 = true := by decide +kernel
def planS1362 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1362 : planOK 6 g1362 planS1362 = true := by decide +kernel
def planS1363 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1363 : planOK 6 g1363 planS1363 = true := by decide +kernel
def planS1364 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true,.aux 0 1 false]⟩
private theorem ok1364 : planOK 6 g1364 planS1364 = true := by decide +kernel
def planS1365 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 true,.aux 0 1 false]⟩
private theorem ok1365 : planOK 6 g1365 planS1365 = true := by decide +kernel
def planS1366 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1366 : planOK 6 g1366 planS1366 = true := by decide +kernel
def planS1367 : Plan := ⟨2,0,0,[.root,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1367 : planOK 6 g1367 planS1367 = true := by decide +kernel
def planS1368 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1368 : planOK 6 g1368 planS1368 = true := by decide +kernel
def planS1369 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1369 : planOK 6 g1369 planS1369 = true := by decide +kernel
def planS1370 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1370 : planOK 6 g1370 planS1370 = true := by decide +kernel
def planS1371 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1371 : planOK 6 g1371 planS1371 = true := by decide +kernel
def planS1372 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1372 : planOK 6 g1372 planS1372 = true := by decide +kernel
def planS1373 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1373 : planOK 6 g1373 planS1373 = true := by decide +kernel
def planS1374 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1374 : planOK 6 g1374 planS1374 = true := by decide +kernel
def planS1375 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1375 : planOK 6 g1375 planS1375 = true := by decide +kernel
theorem sym1360 (T : Triangle) : part1360.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1368 (Book.pair 1364 (Book.pair 1362 (Book.pair 1361 (one4 T ok1360) (one4 T ok1361)) (Book.pair 1363 (one4 T ok1362) (one4 T ok1363))) (Book.pair 1366 (Book.pair 1365 (one4 T ok1364) (one4 T ok1365)) (Book.pair 1367 (one4 T ok1366) (one4 T ok1367)))) (Book.pair 1372 (Book.pair 1370 (Book.pair 1369 (one4 T ok1368) (one4 T ok1369)) (Book.pair 1371 (one4 T ok1370) (one4 T ok1371))) (Book.pair 1374 (Book.pair 1373 (one4 T ok1372) (one4 T ok1373)) (Book.pair 1375 (one4 T ok1374) (one4 T ok1375)))))
def planS1376 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1376 : planOK 6 g1376 planS1376 = true := by decide +kernel
def planS1377 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true,.aux 0 0 false]⟩
private theorem ok1377 : planOK 6 g1377 planS1377 = true := by decide +kernel
def planS1378 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1378 : planOK 6 g1378 planS1378 = true := by decide +kernel
def planS1379 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true,.aux 0 0 false]⟩
private theorem ok1379 : planOK 6 g1379 planS1379 = true := by decide +kernel
def planS1380 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true,.aux 0 0 false]⟩
private theorem ok1380 : planOK 6 g1380 planS1380 = true := by decide +kernel
def planS1381 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true,.aux 0 0 false]⟩
private theorem ok1381 : planOK 6 g1381 planS1381 = true := by decide +kernel
def planS1382 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1382 : planOK 6 g1382 planS1382 = true := by decide +kernel
def planS1383 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true,.aux 0 0 false]⟩
private theorem ok1383 : planOK 6 g1383 planS1383 = true := by decide +kernel
def planS1384 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1384 : planOK 6 g1384 planS1384 = true := by decide +kernel
def planS1385 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1385 : planOK 6 g1385 planS1385 = true := by decide +kernel
def planS1386 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1386 : planOK 6 g1386 planS1386 = true := by decide +kernel
def planS1387 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1387 : planOK 6 g1387 planS1387 = true := by decide +kernel
def planS1388 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1388 : planOK 6 g1388 planS1388 = true := by decide +kernel
def planS1389 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1389 : planOK 6 g1389 planS1389 = true := by decide +kernel
def planS1390 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1390 : planOK 6 g1390 planS1390 = true := by decide +kernel
def planS1391 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1391 : planOK 6 g1391 planS1391 = true := by decide +kernel
theorem sym1376 (T : Triangle) : part1376.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1384 (Book.pair 1380 (Book.pair 1378 (Book.pair 1377 (one4 T ok1376) (one4 T ok1377)) (Book.pair 1379 (one4 T ok1378) (one4 T ok1379))) (Book.pair 1382 (Book.pair 1381 (one4 T ok1380) (one4 T ok1381)) (Book.pair 1383 (one4 T ok1382) (one4 T ok1383)))) (Book.pair 1388 (Book.pair 1386 (Book.pair 1385 (one4 T ok1384) (one4 T ok1385)) (Book.pair 1387 (one4 T ok1386) (one4 T ok1387))) (Book.pair 1390 (Book.pair 1389 (one4 T ok1388) (one4 T ok1389)) (Book.pair 1391 (one4 T ok1390) (one4 T ok1391)))))
def planS1392 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1392 : planOK 6 g1392 planS1392 = true := by decide +kernel
def planS1393 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1393 : planOK 6 g1393 planS1393 = true := by decide +kernel
def planS1394 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1394 : planOK 6 g1394 planS1394 = true := by decide +kernel
def planS1395 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1395 : planOK 6 g1395 planS1395 = true := by decide +kernel
def planS1396 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1396 : planOK 6 g1396 planS1396 = true := by decide +kernel
def planS1397 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1397 : planOK 6 g1397 planS1397 = true := by decide +kernel
def planS1398 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1398 : planOK 6 g1398 planS1398 = true := by decide +kernel
def planS1399 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1399 : planOK 6 g1399 planS1399 = true := by decide +kernel
def planS1400 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1400 : planOK 6 g1400 planS1400 = true := by decide +kernel
def planS1401 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1401 : planOK 6 g1401 planS1401 = true := by decide +kernel
def planS1402 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1402 : planOK 6 g1402 planS1402 = true := by decide +kernel
def planS1403 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1403 : planOK 6 g1403 planS1403 = true := by decide +kernel
def planS1404 : Plan := ⟨2,0,0,[.root,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1404 : planOK 6 g1404 planS1404 = true := by decide +kernel
def planS1405 : Plan := ⟨2,0,0,[.root,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1405 : planOK 6 g1405 planS1405 = true := by decide +kernel
def planS1406 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1406 : planOK 6 g1406 planS1406 = true := by decide +kernel
def planS1407 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true,.aux 0 0 true]⟩
private theorem ok1407 : planOK 6 g1407 planS1407 = true := by decide +kernel
theorem sym1392 (T : Triangle) : part1392.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1400 (Book.pair 1396 (Book.pair 1394 (Book.pair 1393 (one4 T ok1392) (one4 T ok1393)) (Book.pair 1395 (one4 T ok1394) (one4 T ok1395))) (Book.pair 1398 (Book.pair 1397 (one4 T ok1396) (one4 T ok1397)) (Book.pair 1399 (one4 T ok1398) (one4 T ok1399)))) (Book.pair 1404 (Book.pair 1402 (Book.pair 1401 (one4 T ok1400) (one4 T ok1401)) (Book.pair 1403 (one4 T ok1402) (one4 T ok1403))) (Book.pair 1406 (Book.pair 1405 (one4 T ok1404) (one4 T ok1405)) (Book.pair 1407 (one4 T ok1406) (one4 T ok1407)))))
def planS1408 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1408 : planOK 6 g1408 planS1408 = true := by decide +kernel
def planS1409 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1409 : planOK 6 g1409 planS1409 = true := by decide +kernel
def planS1410 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1410 : planOK 6 g1410 planS1410 = true := by decide +kernel
def planS1411 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1411 : planOK 6 g1411 planS1411 = true := by decide +kernel
def planS1412 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1412 : planOK 6 g1412 planS1412 = true := by decide +kernel
def planS1413 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1413 : planOK 6 g1413 planS1413 = true := by decide +kernel
def planS1414 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1414 : planOK 6 g1414 planS1414 = true := by decide +kernel
def planS1415 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1415 : planOK 6 g1415 planS1415 = true := by decide +kernel
def planS1416 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1416 : planOK 6 g1416 planS1416 = true := by decide +kernel
def planS1417 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1417 : planOK 6 g1417 planS1417 = true := by decide +kernel
def planS1418 : Plan := ⟨2,0,0,[.root,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1418 : planOK 6 g1418 planS1418 = true := by decide +kernel
def planS1419 : Plan := ⟨2,0,0,[.root,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1419 : planOK 6 g1419 planS1419 = true := by decide +kernel
def planS1420 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1420 : planOK 6 g1420 planS1420 = true := by decide +kernel
def planS1421 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1421 : planOK 6 g1421 planS1421 = true := by decide +kernel
def planS1422 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1422 : planOK 6 g1422 planS1422 = true := by decide +kernel
def planS1423 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1423 : planOK 6 g1423 planS1423 = true := by decide +kernel
theorem sym1408 (T : Triangle) : part1408.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1416 (Book.pair 1412 (Book.pair 1410 (Book.pair 1409 (one4 T ok1408) (one4 T ok1409)) (Book.pair 1411 (one4 T ok1410) (one4 T ok1411))) (Book.pair 1414 (Book.pair 1413 (one4 T ok1412) (one4 T ok1413)) (Book.pair 1415 (one4 T ok1414) (one4 T ok1415)))) (Book.pair 1420 (Book.pair 1418 (Book.pair 1417 (one4 T ok1416) (one4 T ok1417)) (Book.pair 1419 (one4 T ok1418) (one4 T ok1419))) (Book.pair 1422 (Book.pair 1421 (one4 T ok1420) (one4 T ok1421)) (Book.pair 1423 (one4 T ok1422) (one4 T ok1423)))))
def planS1424 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1424 : planOK 6 g1424 planS1424 = true := by decide +kernel
def planS1425 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1425 : planOK 6 g1425 planS1425 = true := by decide +kernel
def planS1426 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1426 : planOK 6 g1426 planS1426 = true := by decide +kernel
def planS1427 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1427 : planOK 6 g1427 planS1427 = true := by decide +kernel
def planS1428 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1428 : planOK 6 g1428 planS1428 = true := by decide +kernel
def planS1429 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1429 : planOK 6 g1429 planS1429 = true := by decide +kernel
def planS1430 : Plan := ⟨2,0,0,[.root,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1430 : planOK 6 g1430 planS1430 = true := by decide +kernel
def planS1431 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1431 : planOK 6 g1431 planS1431 = true := by decide +kernel
def planS1432 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1432 : planOK 6 g1432 planS1432 = true := by decide +kernel
def planS1433 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1433 : planOK 6 g1433 planS1433 = true := by decide +kernel
def planS1434 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1434 : planOK 6 g1434 planS1434 = true := by decide +kernel
def planS1435 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1435 : planOK 6 g1435 planS1435 = true := by decide +kernel
def planS1436 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1436 : planOK 6 g1436 planS1436 = true := by decide +kernel
def planS1437 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1437 : planOK 6 g1437 planS1437 = true := by decide +kernel
def planS1438 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1438 : planOK 6 g1438 planS1438 = true := by decide +kernel
def planS1439 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1439 : planOK 6 g1439 planS1439 = true := by decide +kernel
theorem sym1424 (T : Triangle) : part1424.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1432 (Book.pair 1428 (Book.pair 1426 (Book.pair 1425 (one4 T ok1424) (one4 T ok1425)) (Book.pair 1427 (one4 T ok1426) (one4 T ok1427))) (Book.pair 1430 (Book.pair 1429 (one4 T ok1428) (one4 T ok1429)) (Book.pair 1431 (one4 T ok1430) (one4 T ok1431)))) (Book.pair 1436 (Book.pair 1434 (Book.pair 1433 (one4 T ok1432) (one4 T ok1433)) (Book.pair 1435 (one4 T ok1434) (one4 T ok1435))) (Book.pair 1438 (Book.pair 1437 (one4 T ok1436) (one4 T ok1437)) (Book.pair 1439 (one4 T ok1438) (one4 T ok1439)))))

end MelissenBridge.Graphs.C6
