import Round2uBatch2503Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2503G144 : Budget r2503Packed 2503 r2503Den 2304 16 1 := by decide +kernel
private theorem r2503G145 : Budget r2503Packed 2503 r2503Den 2320 16 1 := by decide +kernel
private theorem r2503G146 : Budget r2503Packed 2503 r2503Den 2336 16 1 := by decide +kernel
private theorem r2503G147 : Budget r2503Packed 2503 r2503Den 2352 16 1 := by decide +kernel
private theorem r2503G148 : Budget r2503Packed 2503 r2503Den 2368 16 1 := by decide +kernel
private theorem r2503G149 : Budget r2503Packed 2503 r2503Den 2384 16 62 := by decide +kernel
private theorem r2503G150 : Budget r2503Packed 2503 r2503Den 2400 16 48 := by decide +kernel
private theorem r2503G151 : Budget r2503Packed 2503 r2503Den 2416 16 35 := by decide +kernel
private theorem r2503G152 : Budget r2503Packed 2503 r2503Den 2432 16 44 := by decide +kernel
private theorem r2503G153 : Budget r2503Packed 2503 r2503Den 2448 16 29 := by decide +kernel
private theorem r2503G154 : Budget r2503Packed 2503 r2503Den 2464 16 38 := by decide +kernel
private theorem r2503G155 : Budget r2503Packed 2503 r2503Den 2480 16 44 := by decide +kernel
private theorem r2503G156 : Budget r2503Packed 2503 r2503Den 2496 16 34 := by decide +kernel
private theorem r2503G157 : Budget r2503Packed 2503 r2503Den 2512 16 35 := by decide +kernel
private theorem r2503G158 : Budget r2503Packed 2503 r2503Den 2528 16 30 := by decide +kernel
private theorem r2503G159 : Budget r2503Packed 2503 r2503Den 2544 16 40 := by decide +kernel
private theorem r2503G160 : Budget r2503Packed 2503 r2503Den 2560 16 39 := by decide +kernel
private theorem r2503G161 : Budget r2503Packed 2503 r2503Den 2576 16 61 := by decide +kernel
private theorem r2503G162 : Budget r2503Packed 2503 r2503Den 2592 16 55 := by decide +kernel
private theorem r2503G163 : Budget r2503Packed 2503 r2503Den 2608 16 131 := by decide +kernel
private theorem r2503G164 : Budget r2503Packed 2503 r2503Den 2624 16 238 := by decide +kernel
private theorem r2503G165 : Budget r2503Packed 2503 r2503Den 2640 16 221 := by decide +kernel
private theorem r2503G166 : Budget r2503Packed 2503 r2503Den 2656 16 176 := by decide +kernel
private theorem r2503G167 : Budget r2503Packed 2503 r2503Den 2672 16 208 := by decide +kernel
private theorem r2503G168 : Budget r2503Packed 2503 r2503Den 2688 16 6 := by decide +kernel
private theorem r2503G169 : Budget r2503Packed 2503 r2503Den 2704 4 0 := by decide +kernel
private theorem r2503S2304N32 : Budget r2503Packed 2503 r2503Den 2304 32 2 := @join r2503Packed 2503 r2503Den 2304 16 16 1 1 r2503G144 r2503G145
private theorem r2503S2336N32 : Budget r2503Packed 2503 r2503Den 2336 32 2 := @join r2503Packed 2503 r2503Den 2336 16 16 1 1 r2503G146 r2503G147
private theorem r2503S2368N32 : Budget r2503Packed 2503 r2503Den 2368 32 63 := @join r2503Packed 2503 r2503Den 2368 16 16 1 62 r2503G148 r2503G149
private theorem r2503S2400N32 : Budget r2503Packed 2503 r2503Den 2400 32 83 := @join r2503Packed 2503 r2503Den 2400 16 16 48 35 r2503G150 r2503G151
private theorem r2503S2432N32 : Budget r2503Packed 2503 r2503Den 2432 32 73 := @join r2503Packed 2503 r2503Den 2432 16 16 44 29 r2503G152 r2503G153
private theorem r2503S2464N32 : Budget r2503Packed 2503 r2503Den 2464 32 82 := @join r2503Packed 2503 r2503Den 2464 16 16 38 44 r2503G154 r2503G155
private theorem r2503S2496N32 : Budget r2503Packed 2503 r2503Den 2496 32 69 := @join r2503Packed 2503 r2503Den 2496 16 16 34 35 r2503G156 r2503G157
private theorem r2503S2528N32 : Budget r2503Packed 2503 r2503Den 2528 32 70 := @join r2503Packed 2503 r2503Den 2528 16 16 30 40 r2503G158 r2503G159
private theorem r2503S2560N32 : Budget r2503Packed 2503 r2503Den 2560 32 100 := @join r2503Packed 2503 r2503Den 2560 16 16 39 61 r2503G160 r2503G161
private theorem r2503S2592N32 : Budget r2503Packed 2503 r2503Den 2592 32 186 := @join r2503Packed 2503 r2503Den 2592 16 16 55 131 r2503G162 r2503G163
private theorem r2503S2624N32 : Budget r2503Packed 2503 r2503Den 2624 32 459 := @join r2503Packed 2503 r2503Den 2624 16 16 238 221 r2503G164 r2503G165
private theorem r2503S2656N32 : Budget r2503Packed 2503 r2503Den 2656 32 384 := @join r2503Packed 2503 r2503Den 2656 16 16 176 208 r2503G166 r2503G167
private theorem r2503S2688N20 : Budget r2503Packed 2503 r2503Den 2688 20 6 := @join r2503Packed 2503 r2503Den 2688 16 4 6 0 r2503G168 r2503G169
private theorem r2503S2304N64 : Budget r2503Packed 2503 r2503Den 2304 64 4 := @join r2503Packed 2503 r2503Den 2304 32 32 2 2 r2503S2304N32 r2503S2336N32
private theorem r2503S2368N64 : Budget r2503Packed 2503 r2503Den 2368 64 146 := @join r2503Packed 2503 r2503Den 2368 32 32 63 83 r2503S2368N32 r2503S2400N32
private theorem r2503S2432N64 : Budget r2503Packed 2503 r2503Den 2432 64 155 := @join r2503Packed 2503 r2503Den 2432 32 32 73 82 r2503S2432N32 r2503S2464N32
private theorem r2503S2496N64 : Budget r2503Packed 2503 r2503Den 2496 64 139 := @join r2503Packed 2503 r2503Den 2496 32 32 69 70 r2503S2496N32 r2503S2528N32
private theorem r2503S2560N64 : Budget r2503Packed 2503 r2503Den 2560 64 286 := @join r2503Packed 2503 r2503Den 2560 32 32 100 186 r2503S2560N32 r2503S2592N32
private theorem r2503S2624N64 : Budget r2503Packed 2503 r2503Den 2624 64 843 := @join r2503Packed 2503 r2503Den 2624 32 32 459 384 r2503S2624N32 r2503S2656N32
private theorem r2503S2304N128 : Budget r2503Packed 2503 r2503Den 2304 128 150 := @join r2503Packed 2503 r2503Den 2304 64 64 4 146 r2503S2304N64 r2503S2368N64
private theorem r2503S2432N128 : Budget r2503Packed 2503 r2503Den 2432 128 294 := @join r2503Packed 2503 r2503Den 2432 64 64 155 139 r2503S2432N64 r2503S2496N64
private theorem r2503S2560N128 : Budget r2503Packed 2503 r2503Den 2560 128 1129 := @join r2503Packed 2503 r2503Den 2560 64 64 286 843 r2503S2560N64 r2503S2624N64
private theorem r2503S2304N256 : Budget r2503Packed 2503 r2503Den 2304 256 444 := @join r2503Packed 2503 r2503Den 2304 128 128 150 294 r2503S2304N128 r2503S2432N128
private theorem r2503S2560N148 : Budget r2503Packed 2503 r2503Den 2560 148 1135 := @join r2503Packed 2503 r2503Den 2560 128 20 1129 6 r2503S2560N128 r2503S2688N20
private theorem r2503S2304N404 : Budget r2503Packed 2503 r2503Den 2304 404 1579 := @join r2503Packed 2503 r2503Den 2304 256 148 444 1135 r2503S2304N256 r2503S2560N148
theorem r2503Part3 : Budget r2503Packed 2503 r2503Den 2304 404 1579 := r2503S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
