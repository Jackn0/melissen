import T.Bills
import T.Tab7.Book

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7
open Malfatti Coding Coding.Tab7
open MelissenBridge.Model MelissenBridge.Further
private def label1152 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 2 0 false]
private def right1152 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 2 0 false]
private theorem ok1152 : backed 7 g1152 label1152 right1152 = true := by decide +kernel
private def label1153 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1153 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1153 : backed 7 g1153 label1153 right1153 = true := by decide +kernel
private def label1154 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 2 0 false]
private def right1154 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 2 0 false]
private theorem ok1154 : backed 7 g1154 label1154 right1154 = true := by decide +kernel
private def label1155 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]
private def right1155 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1155 : backed 7 g1155 label1155 right1155 = true := by decide +kernel
private def label1156 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true,.aux 0 0 true]
private def right1156 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1156 : backed 7 g1156 label1156 right1156 = true := by decide +kernel
private def label1157 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 false,.aux 1 0 false]
private def right1157 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1157 : backed 7 g1157 label1157 right1157 = true := by decide +kernel
private def label1158 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true,.aux 0 0 true]
private def right1158 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1158 : backed 7 g1158 label1158 right1158 = true := by decide +kernel
private def label1159 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 false,.aux 1 0 false]
private def right1159 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1159 : backed 7 g1159 label1159 right1159 = true := by decide +kernel
private def label1160 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true,.aux 0 0 true]
private def right1160 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1160 : backed 7 g1160 label1160 right1160 = true := by decide +kernel
private def label1161 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 false,.aux 1 0 false]
private def right1161 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1161 : backed 7 g1161 label1161 right1161 = true := by decide +kernel
private def label1162 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1]
private def right1162 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1]
private theorem ok1162 : backed 7 g1162 label1162 right1162 = true := by decide +kernel
private def label1163 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false]
private def right1163 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true]
private theorem ok1163 : backed 7 g1163 label1163 right1163 = true := by decide +kernel
private def label1164 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false]
private def right1164 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok1164 : backed 7 g1164 label1164 right1164 = true := by decide +kernel
private def label1165 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right1165 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok1165 : backed 7 g1165 label1165 right1165 = true := by decide +kernel
private def label1166 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]
private def right1166 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1166 : backed 7 g1166 label1166 right1166 = true := by decide +kernel
private def label1167 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1167 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1167 : backed 7 g1167 label1167 right1167 = true := by decide +kernel
theorem sym1152 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1152.done (Solved 7 T B) :=
  (Book.pair 1160 (Book.pair 1156 (Book.pair 1154 (Book.pair 1153 (by_marks (by decide) h ok1152) (by_marks (by decide) h ok1153)) (Book.pair 1155 (by_marks (by decide) h ok1154) (by_marks (by decide) h ok1155))) (Book.pair 1158 (Book.pair 1157 (by_marks (by decide) h ok1156) (by_marks (by decide) h ok1157)) (Book.pair 1159 (by_marks (by decide) h ok1158) (by_marks (by decide) h ok1159)))) (Book.pair 1164 (Book.pair 1162 (Book.pair 1161 (by_marks (by decide) h ok1160) (by_marks (by decide) h ok1161)) (Book.pair 1163 (by_marks (by decide) h ok1162) (by_marks (by decide) h ok1163))) (Book.pair 1166 (Book.pair 1165 (by_marks (by decide) h ok1164) (by_marks (by decide) h ok1165)) (Book.pair 1167 (by_marks (by decide) h ok1166) (by_marks (by decide) h ok1167)))))
private def label1168 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false]
private def right1168 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1168 : backed 7 g1168 label1168 right1168 = true := by decide +kernel
private def label1169 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1169 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1169 : backed 7 g1169 label1169 right1169 = true := by decide +kernel
private def label1170 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]
private def right1170 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1170 : backed 7 g1170 label1170 right1170 = true := by decide +kernel
private def label1171 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1]
private def right1171 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1]
private theorem ok1171 : backed 7 g1171 label1171 right1171 = true := by decide +kernel
private def label1172 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false]
private def right1172 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true]
private theorem ok1172 : backed 7 g1172 label1172 right1172 = true := by decide +kernel
private def label1173 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false]
private def right1173 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok1173 : backed 7 g1173 label1173 right1173 = true := by decide +kernel
private def label1174 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right1174 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok1174 : backed 7 g1174 label1174 right1174 = true := by decide +kernel
private def label1175 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]
private def right1175 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1175 : backed 7 g1175 label1175 right1175 = true := by decide +kernel
private def label1176 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1176 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1176 : backed 7 g1176 label1176 right1176 = true := by decide +kernel
private def label1177 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false]
private def right1177 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1177 : backed 7 g1177 label1177 right1177 = true := by decide +kernel
private def label1178 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1178 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1178 : backed 7 g1178 label1178 right1178 = true := by decide +kernel
private def label1179 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]
private def right1179 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1179 : backed 7 g1179 label1179 right1179 = true := by decide +kernel
private def label1180 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true]
private def right1180 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true]
private theorem ok1180 : backed 7 g1180 label1180 right1180 = true := by decide +kernel
private def label1181 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 false]
private def right1181 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 true]
private theorem ok1181 : backed 7 g1181 label1181 right1181 = true := by decide +kernel
private def label1182 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 1 false]
private def right1182 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 true]
private theorem ok1182 : backed 7 g1182 label1182 right1182 = true := by decide +kernel
private def label1183 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true]
private def right1183 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok1183 : backed 7 g1183 label1183 right1183 = true := by decide +kernel
theorem sym1168 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1168.done (Solved 7 T B) :=
  (Book.pair 1176 (Book.pair 1172 (Book.pair 1170 (Book.pair 1169 (by_marks (by decide) h ok1168) (by_marks (by decide) h ok1169)) (Book.pair 1171 (by_marks (by decide) h ok1170) (by_marks (by decide) h ok1171))) (Book.pair 1174 (Book.pair 1173 (by_marks (by decide) h ok1172) (by_marks (by decide) h ok1173)) (Book.pair 1175 (by_marks (by decide) h ok1174) (by_marks (by decide) h ok1175)))) (Book.pair 1180 (Book.pair 1178 (Book.pair 1177 (by_marks (by decide) h ok1176) (by_marks (by decide) h ok1177)) (Book.pair 1179 (by_marks (by decide) h ok1178) (by_marks (by decide) h ok1179))) (Book.pair 1182 (Book.pair 1181 (by_marks (by decide) h ok1180) (by_marks (by decide) h ok1181)) (Book.pair 1183 (by_marks (by decide) h ok1182) (by_marks (by decide) h ok1183)))))
private def label1184 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right1184 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok1184 : backed 7 g1184 label1184 right1184 = true := by decide +kernel
private def label1185 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 1 0 false]
private def right1185 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok1185 : backed 7 g1185 label1185 right1185 = true := by decide +kernel
private def label1186 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right1186 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1186 : backed 7 g1186 label1186 right1186 = true := by decide +kernel
private def label1187 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 1 1 false]
private def right1187 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok1187 : backed 7 g1187 label1187 right1187 = true := by decide +kernel
private def label1188 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true]
private def right1188 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1188 : backed 7 g1188 label1188 right1188 = true := by decide +kernel
private def label1189 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 1 0 false]
private def right1189 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok1189 : backed 7 g1189 label1189 right1189 = true := by decide +kernel
private def label1190 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true]
private def right1190 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1190 : backed 7 g1190 label1190 right1190 = true := by decide +kernel
private def label1191 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 1 1 false]
private def right1191 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok1191 : backed 7 g1191 label1191 right1191 = true := by decide +kernel
private def label1192 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 true]
private def right1192 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1192 : backed 7 g1192 label1192 right1192 = true := by decide +kernel
private def label1193 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1193 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1193 : backed 7 g1193 label1193 right1193 = true := by decide +kernel
private def label1194 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]
private def right1194 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1194 : backed 7 g1194 label1194 right1194 = true := by decide +kernel
private def label1195 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 1 0 false]
private def right1195 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false,.aux 1 0 true]
private theorem ok1195 : backed 7 g1195 label1195 right1195 = true := by decide +kernel
private def label1196 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 1 1 false]
private def right1196 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false,.aux 1 0 true]
private theorem ok1196 : backed 7 g1196 label1196 right1196 = true := by decide +kernel
private def label1197 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 1 0 false]
private def right1197 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false,.aux 1 0 true]
private theorem ok1197 : backed 7 g1197 label1197 right1197 = true := by decide +kernel
private def label1198 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 1 1 false]
private def right1198 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false,.aux 1 0 true]
private theorem ok1198 : backed 7 g1198 label1198 right1198 = true := by decide +kernel
private def label1199 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true]
private def right1199 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true]
private theorem ok1199 : backed 7 g1199 label1199 right1199 = true := by decide +kernel
theorem sym1184 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1184.done (Solved 7 T B) :=
  (Book.pair 1192 (Book.pair 1188 (Book.pair 1186 (Book.pair 1185 (by_marks (by decide) h ok1184) (by_marks (by decide) h ok1185)) (Book.pair 1187 (by_marks (by decide) h ok1186) (by_marks (by decide) h ok1187))) (Book.pair 1190 (Book.pair 1189 (by_marks (by decide) h ok1188) (by_marks (by decide) h ok1189)) (Book.pair 1191 (by_marks (by decide) h ok1190) (by_marks (by decide) h ok1191)))) (Book.pair 1196 (Book.pair 1194 (Book.pair 1193 (by_marks (by decide) h ok1192) (by_marks (by decide) h ok1193)) (Book.pair 1195 (by_marks (by decide) h ok1194) (by_marks (by decide) h ok1195))) (Book.pair 1198 (Book.pair 1197 (by_marks (by decide) h ok1196) (by_marks (by decide) h ok1197)) (Book.pair 1199 (by_marks (by decide) h ok1198) (by_marks (by decide) h ok1199)))))
private def label1200 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 false]
private def right1200 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 false]
private theorem ok1200 : backed 7 g1200 label1200 right1200 = true := by decide +kernel
private def label1201 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true]
private def right1201 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok1201 : backed 7 g1201 label1201 right1201 = true := by decide +kernel
private def label1202 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right1202 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok1202 : backed 7 g1202 label1202 right1202 = true := by decide +kernel
private def label1203 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 true]
private def right1203 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 false]
private theorem ok1203 : backed 7 g1203 label1203 right1203 = true := by decide +kernel
private def label1204 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 1 0 false]
private def right1204 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok1204 : backed 7 g1204 label1204 right1204 = true := by decide +kernel
private def label1205 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right1205 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1205 : backed 7 g1205 label1205 right1205 = true := by decide +kernel
private def label1206 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true]
private def right1206 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1206 : backed 7 g1206 label1206 right1206 = true := by decide +kernel
private def label1207 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 1 0 false]
private def right1207 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok1207 : backed 7 g1207 label1207 right1207 = true := by decide +kernel
private def label1208 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true]
private def right1208 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1208 : backed 7 g1208 label1208 right1208 = true := by decide +kernel
private def label1209 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 true]
private def right1209 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1209 : backed 7 g1209 label1209 right1209 = true := by decide +kernel
private def label1210 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 1 0 true]
private def right1210 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok1210 : backed 7 g1210 label1210 right1210 = true := by decide +kernel
private def label1211 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1211 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1211 : backed 7 g1211 label1211 right1211 = true := by decide +kernel
private def label1212 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 1 0 true]
private def right1212 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok1212 : backed 7 g1212 label1212 right1212 = true := by decide +kernel
private def label1213 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]
private def right1213 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1213 : backed 7 g1213 label1213 right1213 = true := by decide +kernel
private def label1214 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 0 1,.stem 0 0,.aux 1 1 false,.aux 1 1 false]
private def right1214 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok1214 : backed 7 g1214 label1214 right1214 = true := by decide +kernel
private def label1215 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]
private def right1215 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1215 : backed 7 g1215 label1215 right1215 = true := by decide +kernel
theorem sym1200 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1200.done (Solved 7 T B) :=
  (Book.pair 1208 (Book.pair 1204 (Book.pair 1202 (Book.pair 1201 (by_marks (by decide) h ok1200) (by_marks (by decide) h ok1201)) (Book.pair 1203 (by_marks (by decide) h ok1202) (by_marks (by decide) h ok1203))) (Book.pair 1206 (Book.pair 1205 (by_marks (by decide) h ok1204) (by_marks (by decide) h ok1205)) (Book.pair 1207 (by_marks (by decide) h ok1206) (by_marks (by decide) h ok1207)))) (Book.pair 1212 (Book.pair 1210 (Book.pair 1209 (by_marks (by decide) h ok1208) (by_marks (by decide) h ok1209)) (Book.pair 1211 (by_marks (by decide) h ok1210) (by_marks (by decide) h ok1211))) (Book.pair 1214 (Book.pair 1213 (by_marks (by decide) h ok1212) (by_marks (by decide) h ok1213)) (Book.pair 1215 (by_marks (by decide) h ok1214) (by_marks (by decide) h ok1215)))))
private def label1216 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private def right1216 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 0 0 true]
private theorem ok1216 : backed 7 g1216 label1216 right1216 = true := by decide +kernel
private def label1217 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right1217 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok1217 : backed 7 g1217 label1217 right1217 = true := by decide +kernel
private def label1218 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1218 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1218 : backed 7 g1218 label1218 right1218 = true := by decide +kernel
private def label1219 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 1 1 false]
private def right1219 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok1219 : backed 7 g1219 label1219 right1219 = true := by decide +kernel
private def label1220 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 1 false]
private def right1220 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok1220 : backed 7 g1220 label1220 right1220 = true := by decide +kernel
private def label1221 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 1 true]
private def right1221 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 0 0 true]
private theorem ok1221 : backed 7 g1221 label1221 right1221 = true := by decide +kernel
private def label1222 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true]
private def right1222 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1222 : backed 7 g1222 label1222 right1222 = true := by decide +kernel
private def label1223 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right1223 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok1223 : backed 7 g1223 label1223 right1223 = true := by decide +kernel
private def label1224 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1224 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1224 : backed 7 g1224 label1224 right1224 = true := by decide +kernel
private def label1225 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 1 false,.aux 0 1 true]
private def right1225 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 0 0 true]
private theorem ok1225 : backed 7 g1225 label1225 right1225 = true := by decide +kernel
private def label1226 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 1 false,.aux 1 1 false]
private def right1226 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok1226 : backed 7 g1226 label1226 right1226 = true := by decide +kernel
private def label1227 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]
private def right1227 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1227 : backed 7 g1227 label1227 right1227 = true := by decide +kernel
private def label1228 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right1228 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok1228 : backed 7 g1228 label1228 right1228 = true := by decide +kernel
private def label1229 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1229 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1229 : backed 7 g1229 label1229 right1229 = true := by decide +kernel
private def label1230 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 1 false,.aux 1 1 false]
private def right1230 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok1230 : backed 7 g1230 label1230 right1230 = true := by decide +kernel
private def label1231 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]
private def right1231 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1231 : backed 7 g1231 label1231 right1231 = true := by decide +kernel
theorem sym1216 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1216.done (Solved 7 T B) :=
  (Book.pair 1224 (Book.pair 1220 (Book.pair 1218 (Book.pair 1217 (by_marks (by decide) h ok1216) (by_marks (by decide) h ok1217)) (Book.pair 1219 (by_marks (by decide) h ok1218) (by_marks (by decide) h ok1219))) (Book.pair 1222 (Book.pair 1221 (by_marks (by decide) h ok1220) (by_marks (by decide) h ok1221)) (Book.pair 1223 (by_marks (by decide) h ok1222) (by_marks (by decide) h ok1223)))) (Book.pair 1228 (Book.pair 1226 (Book.pair 1225 (by_marks (by decide) h ok1224) (by_marks (by decide) h ok1225)) (Book.pair 1227 (by_marks (by decide) h ok1226) (by_marks (by decide) h ok1227))) (Book.pair 1230 (Book.pair 1229 (by_marks (by decide) h ok1228) (by_marks (by decide) h ok1229)) (Book.pair 1231 (by_marks (by decide) h ok1230) (by_marks (by decide) h ok1231)))))
private def label1232 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 false,.aux 1 1 false,.aux 1 1 false]
private def right1232 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1232 : backed 7 g1232 label1232 right1232 = true := by decide +kernel
private def label1233 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 0 0 true]
private def right1233 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 0 0 false]
private theorem ok1233 : backed 7 g1233 label1233 right1233 = true := by decide +kernel
private def label1234 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 1 0 false]
private def right1234 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1234 : backed 7 g1234 label1234 right1234 = true := by decide +kernel
private def label1235 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 1 1 false]
private def right1235 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1235 : backed 7 g1235 label1235 right1235 = true := by decide +kernel
private def label1236 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 1 1 false]
private def right1236 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false,.aux 1 0 true]
private theorem ok1236 : backed 7 g1236 label1236 right1236 = true := by decide +kernel
private def label1237 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 1 0 false]
private def right1237 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1237 : backed 7 g1237 label1237 right1237 = true := by decide +kernel
private def label1238 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 1 false,.aux 1 1 false]
private def right1238 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1238 : backed 7 g1238 label1238 right1238 = true := by decide +kernel
private def label1239 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 1 0 false]
private def right1239 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1239 : backed 7 g1239 label1239 right1239 = true := by decide +kernel
private def label1240 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 0 0 false]
private def right1240 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 0 0 false]
private theorem ok1240 : backed 7 g1240 label1240 right1240 = true := by decide +kernel
private def label1241 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 1 false,.aux 0 0 false]
private def right1241 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 0 0 false]
private theorem ok1241 : backed 7 g1241 label1241 right1241 = true := by decide +kernel
private def label1242 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 1 false,.aux 1 1 false]
private def right1242 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1242 : backed 7 g1242 label1242 right1242 = true := by decide +kernel
private def label1243 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]
private def right1243 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1243 : backed 7 g1243 label1243 right1243 = true := by decide +kernel
private def label1244 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private def right1244 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private theorem ok1244 : backed 7 g1244 label1244 right1244 = true := by decide +kernel
private def label1245 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1245 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1245 : backed 7 g1245 label1245 right1245 = true := by decide +kernel
private def label1246 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 1 true]
private def right1246 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private theorem ok1246 : backed 7 g1246 label1246 right1246 = true := by decide +kernel
private def label1247 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true]
private def right1247 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1247 : backed 7 g1247 label1247 right1247 = true := by decide +kernel
theorem sym1232 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1232.done (Solved 7 T B) :=
  (Book.pair 1240 (Book.pair 1236 (Book.pair 1234 (Book.pair 1233 (by_marks (by decide) h ok1232) (by_marks (by decide) h ok1233)) (Book.pair 1235 (by_marks (by decide) h ok1234) (by_marks (by decide) h ok1235))) (Book.pair 1238 (Book.pair 1237 (by_marks (by decide) h ok1236) (by_marks (by decide) h ok1237)) (Book.pair 1239 (by_marks (by decide) h ok1238) (by_marks (by decide) h ok1239)))) (Book.pair 1244 (Book.pair 1242 (Book.pair 1241 (by_marks (by decide) h ok1240) (by_marks (by decide) h ok1241)) (Book.pair 1243 (by_marks (by decide) h ok1242) (by_marks (by decide) h ok1243))) (Book.pair 1246 (Book.pair 1245 (by_marks (by decide) h ok1244) (by_marks (by decide) h ok1245)) (Book.pair 1247 (by_marks (by decide) h ok1246) (by_marks (by decide) h ok1247)))))
private def label1248 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1248 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1248 : backed 7 g1248 label1248 right1248 = true := by decide +kernel
private def label1249 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]
private def right1249 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1249 : backed 7 g1249 label1249 right1249 = true := by decide +kernel
private def label1250 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private def right1250 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok1250 : backed 7 g1250 label1250 right1250 = true := by decide +kernel
private def label1251 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1251 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1251 : backed 7 g1251 label1251 right1251 = true := by decide +kernel
private def label1252 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 1 0 true]
private def right1252 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok1252 : backed 7 g1252 label1252 right1252 = true := by decide +kernel
private def label1253 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]
private def right1253 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1253 : backed 7 g1253 label1253 right1253 = true := by decide +kernel
private def label1254 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 1 1 false,.aux 1 1 false]
private def right1254 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1254 : backed 7 g1254 label1254 right1254 = true := by decide +kernel
private def label1255 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true,.aux 0 0 true]
private def right1255 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1255 : backed 7 g1255 label1255 right1255 = true := by decide +kernel
private def label1256 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 false,.aux 1 0 false]
private def right1256 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1256 : backed 7 g1256 label1256 right1256 = true := by decide +kernel
private def label1257 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true,.aux 1 1 false]
private def right1257 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 1 0 false]
private theorem ok1257 : backed 7 g1257 label1257 right1257 = true := by decide +kernel
private def label1258 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 1 false,.aux 0 0 true]
private def right1258 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 0 0 false]
private theorem ok1258 : backed 7 g1258 label1258 right1258 = true := by decide +kernel
private def label1259 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true,.aux 0 0 true]
private def right1259 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1259 : backed 7 g1259 label1259 right1259 = true := by decide +kernel
private def label1260 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 false,.aux 1 0 false]
private def right1260 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1260 : backed 7 g1260 label1260 right1260 = true := by decide +kernel
private def label1261 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 1 false,.aux 1 1 false]
private def right1261 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1261 : backed 7 g1261 label1261 right1261 = true := by decide +kernel
private def label1262 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 1 false,.aux 0 0 true,.aux 0 0 true]
private def right1262 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1262 : backed 7 g1262 label1262 right1262 = true := by decide +kernel
private def label1263 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true,.aux 0 0 true]
private def right1263 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1263 : backed 7 g1263 label1263 right1263 = true := by decide +kernel
theorem sym1248 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1248.done (Solved 7 T B) :=
  (Book.pair 1256 (Book.pair 1252 (Book.pair 1250 (Book.pair 1249 (by_marks (by decide) h ok1248) (by_marks (by decide) h ok1249)) (Book.pair 1251 (by_marks (by decide) h ok1250) (by_marks (by decide) h ok1251))) (Book.pair 1254 (Book.pair 1253 (by_marks (by decide) h ok1252) (by_marks (by decide) h ok1253)) (Book.pair 1255 (by_marks (by decide) h ok1254) (by_marks (by decide) h ok1255)))) (Book.pair 1260 (Book.pair 1258 (Book.pair 1257 (by_marks (by decide) h ok1256) (by_marks (by decide) h ok1257)) (Book.pair 1259 (by_marks (by decide) h ok1258) (by_marks (by decide) h ok1259))) (Book.pair 1262 (Book.pair 1261 (by_marks (by decide) h ok1260) (by_marks (by decide) h ok1261)) (Book.pair 1263 (by_marks (by decide) h ok1262) (by_marks (by decide) h ok1263)))))
private def label1264 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 false,.aux 1 0 false]
private def right1264 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1264 : backed 7 g1264 label1264 right1264 = true := by decide +kernel
private def label1265 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 1 false,.aux 1 1 false]
private def right1265 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1265 : backed 7 g1265 label1265 right1265 = true := by decide +kernel
private def label1266 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 1 false,.aux 0 0 true,.aux 0 0 true]
private def right1266 : List Mark := [.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1266 : backed 7 g1266 label1266 right1266 = true := by decide +kernel
private def label1267 : List Mark := [.root,.stem 2 0,.stem 0 4,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2]
private def right1267 : List Mark := [.root,.stem 2 0,.stem 0 4,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2]
private theorem ok1267 : backed 7 g1267 label1267 right1267 = true := by decide +kernel
private def label1268 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 3 false]
private def right1268 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 0 true]
private theorem ok1268 : backed 7 g1268 label1268 right1268 = true := by decide +kernel
private def label1269 : List Mark := [.root,.stem 2 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 2 0 true]
private def right1269 : List Mark := [.root,.stem 2 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 2 0 true]
private theorem ok1269 : backed 7 g1269 label1269 right1269 = true := by decide +kernel
private def label1270 : List Mark := [.root,.stem 2 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false]
private def right1270 : List Mark := [.root,.stem 2 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true]
private theorem ok1270 : backed 7 g1270 label1270 right1270 = true := by decide +kernel
private def label1271 : List Mark := [.root,.stem 2 0,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false]
private def right1271 : List Mark := [.root,.stem 2 0,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok1271 : backed 7 g1271 label1271 right1271 = true := by decide +kernel
private def label1272 : List Mark := [.root,.stem 2 0,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right1272 : List Mark := [.root,.stem 2 0,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok1272 : backed 7 g1272 label1272 right1272 = true := by decide +kernel
private def label1273 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 2 0 true,.aux 0 2 false]
private def right1273 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 2 0 true,.aux 0 0 true]
private theorem ok1273 : backed 7 g1273 label1273 right1273 = true := by decide +kernel
private def label1274 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 1,.stem 0 2,.aux 0 2 false,.aux 0 2 false]
private def right1274 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 1,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1274 : backed 7 g1274 label1274 right1274 = true := by decide +kernel
private def label1275 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false,.aux 0 2 false]
private def right1275 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1275 : backed 7 g1275 label1275 right1275 = true := by decide +kernel
private def label1276 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true,.aux 2 0 true]
private def right1276 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok1276 : backed 7 g1276 label1276 right1276 = true := by decide +kernel
private def label1277 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true,.aux 0 1 false]
private def right1277 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true,.aux 0 0 true]
private theorem ok1277 : backed 7 g1277 label1277 right1277 = true := by decide +kernel
private def label1278 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 false,.aux 0 2 false]
private def right1278 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1278 : backed 7 g1278 label1278 right1278 = true := by decide +kernel
private def label1279 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true,.aux 2 0 true]
private def right1279 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok1279 : backed 7 g1279 label1279 right1279 = true := by decide +kernel
theorem sym1264 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1264.done (Solved 7 T B) :=
  (Book.pair 1272 (Book.pair 1268 (Book.pair 1266 (Book.pair 1265 (by_marks (by decide) h ok1264) (by_marks (by decide) h ok1265)) (Book.pair 1267 (by_marks (by decide) h ok1266) (by_marks (by decide) h ok1267))) (Book.pair 1270 (Book.pair 1269 (by_marks (by decide) h ok1268) (by_marks (by decide) h ok1269)) (Book.pair 1271 (by_marks (by decide) h ok1270) (by_marks (by decide) h ok1271)))) (Book.pair 1276 (Book.pair 1274 (Book.pair 1273 (by_marks (by decide) h ok1272) (by_marks (by decide) h ok1273)) (Book.pair 1275 (by_marks (by decide) h ok1274) (by_marks (by decide) h ok1275))) (Book.pair 1278 (Book.pair 1277 (by_marks (by decide) h ok1276) (by_marks (by decide) h ok1277)) (Book.pair 1279 (by_marks (by decide) h ok1278) (by_marks (by decide) h ok1279)))))
private def label1280 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 2 false,.aux 0 1 false]
private def right1280 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1280 : backed 7 g1280 label1280 right1280 = true := by decide +kernel
private def label1281 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]
private def right1281 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1281 : backed 7 g1281 label1281 right1281 = true := by decide +kernel
private def label1282 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 false]
private def right1282 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok1282 : backed 7 g1282 label1282 right1282 = true := by decide +kernel
private def label1283 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1283 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1283 : backed 7 g1283 label1283 right1283 = true := by decide +kernel
private def label1284 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false]
private def right1284 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1284 : backed 7 g1284 label1284 right1284 = true := by decide +kernel
private def label1285 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1285 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1285 : backed 7 g1285 label1285 right1285 = true := by decide +kernel
private def label1286 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]
private def right1286 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1286 : backed 7 g1286 label1286 right1286 = true := by decide +kernel
private def label1287 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 1,.aux 2 0 true,.aux 0 1 false,.aux 0 1 false]
private def right1287 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 1,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1287 : backed 7 g1287 label1287 right1287 = true := by decide +kernel
private def label1288 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 false]
private def right1288 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1288 : backed 7 g1288 label1288 right1288 = true := by decide +kernel
private def label1289 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 2 0 true,.aux 2 0 true]
private def right1289 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok1289 : backed 7 g1289 label1289 right1289 = true := by decide +kernel
private def label1290 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 1 false]
private def right1290 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1290 : backed 7 g1290 label1290 right1290 = true := by decide +kernel
private def label1291 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 false]
private def right1291 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1291 : backed 7 g1291 label1291 right1291 = true := by decide +kernel
private def label1292 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 2 0 true,.aux 2 0 true]
private def right1292 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok1292 : backed 7 g1292 label1292 right1292 = true := by decide +kernel
private def label1293 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 false,.aux 2 0 true]
private def right1293 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 2 0 false]
private theorem ok1293 : backed 7 g1293 label1293 right1293 = true := by decide +kernel
private def label1294 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 false,.aux 0 1 false]
private def right1294 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1294 : backed 7 g1294 label1294 right1294 = true := by decide +kernel
private def label1295 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 false,.aux 2 0 true]
private def right1295 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 2 0 false]
private theorem ok1295 : backed 7 g1295 label1295 right1295 = true := by decide +kernel
theorem sym1280 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1280.done (Solved 7 T B) :=
  (Book.pair 1288 (Book.pair 1284 (Book.pair 1282 (Book.pair 1281 (by_marks (by decide) h ok1280) (by_marks (by decide) h ok1281)) (Book.pair 1283 (by_marks (by decide) h ok1282) (by_marks (by decide) h ok1283))) (Book.pair 1286 (Book.pair 1285 (by_marks (by decide) h ok1284) (by_marks (by decide) h ok1285)) (Book.pair 1287 (by_marks (by decide) h ok1286) (by_marks (by decide) h ok1287)))) (Book.pair 1292 (Book.pair 1290 (Book.pair 1289 (by_marks (by decide) h ok1288) (by_marks (by decide) h ok1289)) (Book.pair 1291 (by_marks (by decide) h ok1290) (by_marks (by decide) h ok1291))) (Book.pair 1294 (Book.pair 1293 (by_marks (by decide) h ok1292) (by_marks (by decide) h ok1293)) (Book.pair 1295 (by_marks (by decide) h ok1294) (by_marks (by decide) h ok1295)))))
private def label1296 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 3 true]
private def right1296 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 0 true]
private theorem ok1296 : backed 7 g1296 label1296 right1296 = true := by decide +kernel
private def label1297 : List Mark := [.root,.stem 2 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true]
private def right1297 : List Mark := [.root,.stem 2 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true]
private theorem ok1297 : backed 7 g1297 label1297 right1297 = true := by decide +kernel
private def label1298 : List Mark := [.root,.stem 2 0,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true]
private def right1298 : List Mark := [.root,.stem 2 0,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok1298 : backed 7 g1298 label1298 right1298 = true := by decide +kernel
private def label1299 : List Mark := [.root,.stem 2 0,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right1299 : List Mark := [.root,.stem 2 0,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok1299 : backed 7 g1299 label1299 right1299 = true := by decide +kernel
private def label1300 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 2 0 true,.aux 0 2 true]
private def right1300 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 2 0 true,.aux 0 0 true]
private theorem ok1300 : backed 7 g1300 label1300 right1300 = true := by decide +kernel
private def label1301 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false,.aux 0 2 true]
private def right1301 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1301 : backed 7 g1301 label1301 right1301 = true := by decide +kernel
private def label1302 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true,.aux 0 1 true]
private def right1302 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true,.aux 0 0 true]
private theorem ok1302 : backed 7 g1302 label1302 right1302 = true := by decide +kernel
private def label1303 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 false,.aux 0 2 true]
private def right1303 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1303 : backed 7 g1303 label1303 right1303 = true := by decide +kernel
private def label1304 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 2 false,.aux 0 0 true]
private def right1304 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1304 : backed 7 g1304 label1304 right1304 = true := by decide +kernel
private def label1305 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 2 false,.aux 0 1 true]
private def right1305 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1305 : backed 7 g1305 label1305 right1305 = true := by decide +kernel
private def label1306 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 2 true]
private def right1306 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1306 : backed 7 g1306 label1306 right1306 = true := by decide +kernel
private def label1307 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 true]
private def right1307 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1307 : backed 7 g1307 label1307 right1307 = true := by decide +kernel
private def label1308 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private def right1308 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok1308 : backed 7 g1308 label1308 right1308 = true := by decide +kernel
private def label1309 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right1309 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1309 : backed 7 g1309 label1309 right1309 = true := by decide +kernel
private def label1310 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true]
private def right1310 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1310 : backed 7 g1310 label1310 right1310 = true := by decide +kernel
private def label1311 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true]
private def right1311 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1311 : backed 7 g1311 label1311 right1311 = true := by decide +kernel
theorem sym1296 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1296.done (Solved 7 T B) :=
  (Book.pair 1304 (Book.pair 1300 (Book.pair 1298 (Book.pair 1297 (by_marks (by decide) h ok1296) (by_marks (by decide) h ok1297)) (Book.pair 1299 (by_marks (by decide) h ok1298) (by_marks (by decide) h ok1299))) (Book.pair 1302 (Book.pair 1301 (by_marks (by decide) h ok1300) (by_marks (by decide) h ok1301)) (Book.pair 1303 (by_marks (by decide) h ok1302) (by_marks (by decide) h ok1303)))) (Book.pair 1308 (Book.pair 1306 (Book.pair 1305 (by_marks (by decide) h ok1304) (by_marks (by decide) h ok1305)) (Book.pair 1307 (by_marks (by decide) h ok1306) (by_marks (by decide) h ok1307))) (Book.pair 1310 (Book.pair 1309 (by_marks (by decide) h ok1308) (by_marks (by decide) h ok1309)) (Book.pair 1311 (by_marks (by decide) h ok1310) (by_marks (by decide) h ok1311)))))
private def label1312 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false,.aux 0 2 false]
private def right1312 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1312 : backed 7 g1312 label1312 right1312 = true := by decide +kernel
private def label1313 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true,.aux 2 0 true]
private def right1313 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok1313 : backed 7 g1313 label1313 right1313 = true := by decide +kernel
private def label1314 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]
private def right1314 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1314 : backed 7 g1314 label1314 right1314 = true := by decide +kernel
private def label1315 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1315 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1315 : backed 7 g1315 label1315 right1315 = true := by decide +kernel
private def label1316 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 true]
private def right1316 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1316 : backed 7 g1316 label1316 right1316 = true := by decide +kernel
private def label1317 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 0 0 true]
private def right1317 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false,.aux 0 0 true]
private theorem ok1317 : backed 7 g1317 label1317 right1317 = true := by decide +kernel
private def label1318 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 1 true]
private def right1318 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1318 : backed 7 g1318 label1318 right1318 = true := by decide +kernel
private def label1319 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 0 1 true]
private def right1319 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false,.aux 0 0 true]
private theorem ok1319 : backed 7 g1319 label1319 right1319 = true := by decide +kernel
private def label1320 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 false,.aux 0 0 true]
private def right1320 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1320 : backed 7 g1320 label1320 right1320 = true := by decide +kernel
private def label1321 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 false,.aux 0 1 true]
private def right1321 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1321 : backed 7 g1321 label1321 right1321 = true := by decide +kernel
private def label1322 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 0 0 true]
private def right1322 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false,.aux 0 0 true]
private theorem ok1322 : backed 7 g1322 label1322 right1322 = true := by decide +kernel
private def label1323 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 0 1 true]
private def right1323 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false,.aux 0 0 true]
private theorem ok1323 : backed 7 g1323 label1323 right1323 = true := by decide +kernel
private def label1324 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 false]
private def right1324 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1324 : backed 7 g1324 label1324 right1324 = true := by decide +kernel
private def label1325 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 2 0 true,.aux 2 0 true]
private def right1325 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok1325 : backed 7 g1325 label1325 right1325 = true := by decide +kernel
private def label1326 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 false,.aux 0 1 false]
private def right1326 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1326 : backed 7 g1326 label1326 right1326 = true := by decide +kernel
private def label1327 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 2 0 true,.aux 2 0 true]
private def right1327 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok1327 : backed 7 g1327 label1327 right1327 = true := by decide +kernel
theorem sym1312 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1312.done (Solved 7 T B) :=
  (Book.pair 1320 (Book.pair 1316 (Book.pair 1314 (Book.pair 1313 (by_marks (by decide) h ok1312) (by_marks (by decide) h ok1313)) (Book.pair 1315 (by_marks (by decide) h ok1314) (by_marks (by decide) h ok1315))) (Book.pair 1318 (Book.pair 1317 (by_marks (by decide) h ok1316) (by_marks (by decide) h ok1317)) (Book.pair 1319 (by_marks (by decide) h ok1318) (by_marks (by decide) h ok1319)))) (Book.pair 1324 (Book.pair 1322 (Book.pair 1321 (by_marks (by decide) h ok1320) (by_marks (by decide) h ok1321)) (Book.pair 1323 (by_marks (by decide) h ok1322) (by_marks (by decide) h ok1323))) (Book.pair 1326 (Book.pair 1325 (by_marks (by decide) h ok1324) (by_marks (by decide) h ok1325)) (Book.pair 1327 (by_marks (by decide) h ok1326) (by_marks (by decide) h ok1327)))))
private def label1328 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 1,.stem 0 2,.aux 0 2 true,.aux 0 2 true]
private def right1328 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 1,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1328 : backed 7 g1328 label1328 right1328 = true := by decide +kernel
private def label1329 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true,.aux 0 2 true]
private def right1329 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1329 : backed 7 g1329 label1329 right1329 = true := by decide +kernel
private def label1330 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 2 true]
private def right1330 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1330 : backed 7 g1330 label1330 right1330 = true := by decide +kernel
private def label1331 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 2 true,.aux 0 1 true]
private def right1331 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1331 : backed 7 g1331 label1331 right1331 = true := by decide +kernel
private def label1332 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]
private def right1332 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1332 : backed 7 g1332 label1332 right1332 = true := by decide +kernel
private def label1333 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1333 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1333 : backed 7 g1333 label1333 right1333 = true := by decide +kernel
private def label1334 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true]
private def right1334 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1334 : backed 7 g1334 label1334 right1334 = true := by decide +kernel
private def label1335 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1335 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1335 : backed 7 g1335 label1335 right1335 = true := by decide +kernel
private def label1336 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]
private def right1336 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1336 : backed 7 g1336 label1336 right1336 = true := by decide +kernel
private def label1337 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true,.aux 0 2 true]
private def right1337 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1337 : backed 7 g1337 label1337 right1337 = true := by decide +kernel
private def label1338 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]
private def right1338 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1338 : backed 7 g1338 label1338 right1338 = true := by decide +kernel
private def label1339 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1339 : List Mark := [.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1339 : backed 7 g1339 label1339 right1339 = true := by decide +kernel
private def label1340 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 1,.aux 2 0 true,.aux 0 1 true,.aux 0 1 true]
private def right1340 : List Mark := [.root,.stem 2 0,.stem 0 0,.stem 0 1,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1340 : backed 7 g1340 label1340 right1340 = true := by decide +kernel
private def label1341 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 true]
private def right1341 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1341 : backed 7 g1341 label1341 right1341 = true := by decide +kernel
private def label1342 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 1 true]
private def right1342 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1342 : backed 7 g1342 label1342 right1342 = true := by decide +kernel
private def label1343 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 true]
private def right1343 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1343 : backed 7 g1343 label1343 right1343 = true := by decide +kernel
theorem sym1328 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1328.done (Solved 7 T B) :=
  (Book.pair 1336 (Book.pair 1332 (Book.pair 1330 (Book.pair 1329 (by_marks (by decide) h ok1328) (by_marks (by decide) h ok1329)) (Book.pair 1331 (by_marks (by decide) h ok1330) (by_marks (by decide) h ok1331))) (Book.pair 1334 (Book.pair 1333 (by_marks (by decide) h ok1332) (by_marks (by decide) h ok1333)) (Book.pair 1335 (by_marks (by decide) h ok1334) (by_marks (by decide) h ok1335)))) (Book.pair 1340 (Book.pair 1338 (Book.pair 1337 (by_marks (by decide) h ok1336) (by_marks (by decide) h ok1337)) (Book.pair 1339 (by_marks (by decide) h ok1338) (by_marks (by decide) h ok1339))) (Book.pair 1342 (Book.pair 1341 (by_marks (by decide) h ok1340) (by_marks (by decide) h ok1341)) (Book.pair 1343 (by_marks (by decide) h ok1342) (by_marks (by decide) h ok1343)))))

end MelissenBridge.Graphs.C7
