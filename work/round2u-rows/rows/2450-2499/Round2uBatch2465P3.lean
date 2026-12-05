import Round2uBatch2465Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2465G144 : Budget r2465Packed 2465 r2465Den 2304 16 1 := by decide +kernel
private theorem r2465G145 : Budget r2465Packed 2465 r2465Den 2320 16 1 := by decide +kernel
private theorem r2465G146 : Budget r2465Packed 2465 r2465Den 2336 16 1 := by decide +kernel
private theorem r2465G147 : Budget r2465Packed 2465 r2465Den 2352 16 1 := by decide +kernel
private theorem r2465G148 : Budget r2465Packed 2465 r2465Den 2368 16 3 := by decide +kernel
private theorem r2465G149 : Budget r2465Packed 2465 r2465Den 2384 16 158 := by decide +kernel
private theorem r2465G150 : Budget r2465Packed 2465 r2465Den 2400 16 94 := by decide +kernel
private theorem r2465G151 : Budget r2465Packed 2465 r2465Den 2416 16 165 := by decide +kernel
private theorem r2465G152 : Budget r2465Packed 2465 r2465Den 2432 16 102 := by decide +kernel
private theorem r2465G153 : Budget r2465Packed 2465 r2465Den 2448 16 38 := by decide +kernel
private theorem r2465G154 : Budget r2465Packed 2465 r2465Den 2464 16 33 := by decide +kernel
private theorem r2465G155 : Budget r2465Packed 2465 r2465Den 2480 16 53 := by decide +kernel
private theorem r2465G156 : Budget r2465Packed 2465 r2465Den 2496 16 47 := by decide +kernel
private theorem r2465G157 : Budget r2465Packed 2465 r2465Den 2512 16 54 := by decide +kernel
private theorem r2465G158 : Budget r2465Packed 2465 r2465Den 2528 16 68 := by decide +kernel
private theorem r2465G159 : Budget r2465Packed 2465 r2465Den 2544 16 79 := by decide +kernel
private theorem r2465G160 : Budget r2465Packed 2465 r2465Den 2560 16 91 := by decide +kernel
private theorem r2465G161 : Budget r2465Packed 2465 r2465Den 2576 16 187 := by decide +kernel
private theorem r2465G162 : Budget r2465Packed 2465 r2465Den 2592 16 145 := by decide +kernel
private theorem r2465G163 : Budget r2465Packed 2465 r2465Den 2608 16 333 := by decide +kernel
private theorem r2465G164 : Budget r2465Packed 2465 r2465Den 2624 16 392 := by decide +kernel
private theorem r2465G165 : Budget r2465Packed 2465 r2465Den 2640 16 287 := by decide +kernel
private theorem r2465G166 : Budget r2465Packed 2465 r2465Den 2656 16 412 := by decide +kernel
private theorem r2465G167 : Budget r2465Packed 2465 r2465Den 2672 16 416 := by decide +kernel
private theorem r2465G168 : Budget r2465Packed 2465 r2465Den 2688 16 13 := by decide +kernel
private theorem r2465G169 : Budget r2465Packed 2465 r2465Den 2704 4 0 := by decide +kernel
private theorem r2465S2304N32 : Budget r2465Packed 2465 r2465Den 2304 32 2 := @join r2465Packed 2465 r2465Den 2304 16 16 1 1 r2465G144 r2465G145
private theorem r2465S2336N32 : Budget r2465Packed 2465 r2465Den 2336 32 2 := @join r2465Packed 2465 r2465Den 2336 16 16 1 1 r2465G146 r2465G147
private theorem r2465S2368N32 : Budget r2465Packed 2465 r2465Den 2368 32 161 := @join r2465Packed 2465 r2465Den 2368 16 16 3 158 r2465G148 r2465G149
private theorem r2465S2400N32 : Budget r2465Packed 2465 r2465Den 2400 32 259 := @join r2465Packed 2465 r2465Den 2400 16 16 94 165 r2465G150 r2465G151
private theorem r2465S2432N32 : Budget r2465Packed 2465 r2465Den 2432 32 140 := @join r2465Packed 2465 r2465Den 2432 16 16 102 38 r2465G152 r2465G153
private theorem r2465S2464N32 : Budget r2465Packed 2465 r2465Den 2464 32 86 := @join r2465Packed 2465 r2465Den 2464 16 16 33 53 r2465G154 r2465G155
private theorem r2465S2496N32 : Budget r2465Packed 2465 r2465Den 2496 32 101 := @join r2465Packed 2465 r2465Den 2496 16 16 47 54 r2465G156 r2465G157
private theorem r2465S2528N32 : Budget r2465Packed 2465 r2465Den 2528 32 147 := @join r2465Packed 2465 r2465Den 2528 16 16 68 79 r2465G158 r2465G159
private theorem r2465S2560N32 : Budget r2465Packed 2465 r2465Den 2560 32 278 := @join r2465Packed 2465 r2465Den 2560 16 16 91 187 r2465G160 r2465G161
private theorem r2465S2592N32 : Budget r2465Packed 2465 r2465Den 2592 32 478 := @join r2465Packed 2465 r2465Den 2592 16 16 145 333 r2465G162 r2465G163
private theorem r2465S2624N32 : Budget r2465Packed 2465 r2465Den 2624 32 679 := @join r2465Packed 2465 r2465Den 2624 16 16 392 287 r2465G164 r2465G165
private theorem r2465S2656N32 : Budget r2465Packed 2465 r2465Den 2656 32 828 := @join r2465Packed 2465 r2465Den 2656 16 16 412 416 r2465G166 r2465G167
private theorem r2465S2688N20 : Budget r2465Packed 2465 r2465Den 2688 20 13 := @join r2465Packed 2465 r2465Den 2688 16 4 13 0 r2465G168 r2465G169
private theorem r2465S2304N64 : Budget r2465Packed 2465 r2465Den 2304 64 4 := @join r2465Packed 2465 r2465Den 2304 32 32 2 2 r2465S2304N32 r2465S2336N32
private theorem r2465S2368N64 : Budget r2465Packed 2465 r2465Den 2368 64 420 := @join r2465Packed 2465 r2465Den 2368 32 32 161 259 r2465S2368N32 r2465S2400N32
private theorem r2465S2432N64 : Budget r2465Packed 2465 r2465Den 2432 64 226 := @join r2465Packed 2465 r2465Den 2432 32 32 140 86 r2465S2432N32 r2465S2464N32
private theorem r2465S2496N64 : Budget r2465Packed 2465 r2465Den 2496 64 248 := @join r2465Packed 2465 r2465Den 2496 32 32 101 147 r2465S2496N32 r2465S2528N32
private theorem r2465S2560N64 : Budget r2465Packed 2465 r2465Den 2560 64 756 := @join r2465Packed 2465 r2465Den 2560 32 32 278 478 r2465S2560N32 r2465S2592N32
private theorem r2465S2624N64 : Budget r2465Packed 2465 r2465Den 2624 64 1507 := @join r2465Packed 2465 r2465Den 2624 32 32 679 828 r2465S2624N32 r2465S2656N32
private theorem r2465S2304N128 : Budget r2465Packed 2465 r2465Den 2304 128 424 := @join r2465Packed 2465 r2465Den 2304 64 64 4 420 r2465S2304N64 r2465S2368N64
private theorem r2465S2432N128 : Budget r2465Packed 2465 r2465Den 2432 128 474 := @join r2465Packed 2465 r2465Den 2432 64 64 226 248 r2465S2432N64 r2465S2496N64
private theorem r2465S2560N128 : Budget r2465Packed 2465 r2465Den 2560 128 2263 := @join r2465Packed 2465 r2465Den 2560 64 64 756 1507 r2465S2560N64 r2465S2624N64
private theorem r2465S2304N256 : Budget r2465Packed 2465 r2465Den 2304 256 898 := @join r2465Packed 2465 r2465Den 2304 128 128 424 474 r2465S2304N128 r2465S2432N128
private theorem r2465S2560N148 : Budget r2465Packed 2465 r2465Den 2560 148 2276 := @join r2465Packed 2465 r2465Den 2560 128 20 2263 13 r2465S2560N128 r2465S2688N20
private theorem r2465S2304N404 : Budget r2465Packed 2465 r2465Den 2304 404 3174 := @join r2465Packed 2465 r2465Den 2304 256 148 898 2276 r2465S2304N256 r2465S2560N148
theorem r2465Part3 : Budget r2465Packed 2465 r2465Den 2304 404 3174 := r2465S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
