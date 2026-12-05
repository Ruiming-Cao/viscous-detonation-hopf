import Round2uBatch2464Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2464G144 : Budget r2464Packed 2464 r2464Den 2304 16 1 := by decide +kernel
private theorem r2464G145 : Budget r2464Packed 2464 r2464Den 2320 16 1 := by decide +kernel
private theorem r2464G146 : Budget r2464Packed 2464 r2464Den 2336 16 1 := by decide +kernel
private theorem r2464G147 : Budget r2464Packed 2464 r2464Den 2352 16 1 := by decide +kernel
private theorem r2464G148 : Budget r2464Packed 2464 r2464Den 2368 16 2 := by decide +kernel
private theorem r2464G149 : Budget r2464Packed 2464 r2464Den 2384 16 55 := by decide +kernel
private theorem r2464G150 : Budget r2464Packed 2464 r2464Den 2400 16 42 := by decide +kernel
private theorem r2464G151 : Budget r2464Packed 2464 r2464Den 2416 16 39 := by decide +kernel
private theorem r2464G152 : Budget r2464Packed 2464 r2464Den 2432 16 13 := by decide +kernel
private theorem r2464G153 : Budget r2464Packed 2464 r2464Den 2448 16 28 := by decide +kernel
private theorem r2464G154 : Budget r2464Packed 2464 r2464Den 2464 16 12 := by decide +kernel
private theorem r2464G155 : Budget r2464Packed 2464 r2464Den 2480 16 12 := by decide +kernel
private theorem r2464G156 : Budget r2464Packed 2464 r2464Den 2496 16 26 := by decide +kernel
private theorem r2464G157 : Budget r2464Packed 2464 r2464Den 2512 16 21 := by decide +kernel
private theorem r2464G158 : Budget r2464Packed 2464 r2464Den 2528 16 17 := by decide +kernel
private theorem r2464G159 : Budget r2464Packed 2464 r2464Den 2544 16 50 := by decide +kernel
private theorem r2464G160 : Budget r2464Packed 2464 r2464Den 2560 16 44 := by decide +kernel
private theorem r2464G161 : Budget r2464Packed 2464 r2464Den 2576 16 50 := by decide +kernel
private theorem r2464G162 : Budget r2464Packed 2464 r2464Den 2592 16 82 := by decide +kernel
private theorem r2464G163 : Budget r2464Packed 2464 r2464Den 2608 16 92 := by decide +kernel
private theorem r2464G164 : Budget r2464Packed 2464 r2464Den 2624 16 74 := by decide +kernel
private theorem r2464G165 : Budget r2464Packed 2464 r2464Den 2640 16 146 := by decide +kernel
private theorem r2464G166 : Budget r2464Packed 2464 r2464Den 2656 16 163 := by decide +kernel
private theorem r2464G167 : Budget r2464Packed 2464 r2464Den 2672 16 150 := by decide +kernel
private theorem r2464G168 : Budget r2464Packed 2464 r2464Den 2688 16 4 := by decide +kernel
private theorem r2464G169 : Budget r2464Packed 2464 r2464Den 2704 4 0 := by decide +kernel
private theorem r2464S2304N32 : Budget r2464Packed 2464 r2464Den 2304 32 2 := @join r2464Packed 2464 r2464Den 2304 16 16 1 1 r2464G144 r2464G145
private theorem r2464S2336N32 : Budget r2464Packed 2464 r2464Den 2336 32 2 := @join r2464Packed 2464 r2464Den 2336 16 16 1 1 r2464G146 r2464G147
private theorem r2464S2368N32 : Budget r2464Packed 2464 r2464Den 2368 32 57 := @join r2464Packed 2464 r2464Den 2368 16 16 2 55 r2464G148 r2464G149
private theorem r2464S2400N32 : Budget r2464Packed 2464 r2464Den 2400 32 81 := @join r2464Packed 2464 r2464Den 2400 16 16 42 39 r2464G150 r2464G151
private theorem r2464S2432N32 : Budget r2464Packed 2464 r2464Den 2432 32 41 := @join r2464Packed 2464 r2464Den 2432 16 16 13 28 r2464G152 r2464G153
private theorem r2464S2464N32 : Budget r2464Packed 2464 r2464Den 2464 32 24 := @join r2464Packed 2464 r2464Den 2464 16 16 12 12 r2464G154 r2464G155
private theorem r2464S2496N32 : Budget r2464Packed 2464 r2464Den 2496 32 47 := @join r2464Packed 2464 r2464Den 2496 16 16 26 21 r2464G156 r2464G157
private theorem r2464S2528N32 : Budget r2464Packed 2464 r2464Den 2528 32 67 := @join r2464Packed 2464 r2464Den 2528 16 16 17 50 r2464G158 r2464G159
private theorem r2464S2560N32 : Budget r2464Packed 2464 r2464Den 2560 32 94 := @join r2464Packed 2464 r2464Den 2560 16 16 44 50 r2464G160 r2464G161
private theorem r2464S2592N32 : Budget r2464Packed 2464 r2464Den 2592 32 174 := @join r2464Packed 2464 r2464Den 2592 16 16 82 92 r2464G162 r2464G163
private theorem r2464S2624N32 : Budget r2464Packed 2464 r2464Den 2624 32 220 := @join r2464Packed 2464 r2464Den 2624 16 16 74 146 r2464G164 r2464G165
private theorem r2464S2656N32 : Budget r2464Packed 2464 r2464Den 2656 32 313 := @join r2464Packed 2464 r2464Den 2656 16 16 163 150 r2464G166 r2464G167
private theorem r2464S2688N20 : Budget r2464Packed 2464 r2464Den 2688 20 4 := @join r2464Packed 2464 r2464Den 2688 16 4 4 0 r2464G168 r2464G169
private theorem r2464S2304N64 : Budget r2464Packed 2464 r2464Den 2304 64 4 := @join r2464Packed 2464 r2464Den 2304 32 32 2 2 r2464S2304N32 r2464S2336N32
private theorem r2464S2368N64 : Budget r2464Packed 2464 r2464Den 2368 64 138 := @join r2464Packed 2464 r2464Den 2368 32 32 57 81 r2464S2368N32 r2464S2400N32
private theorem r2464S2432N64 : Budget r2464Packed 2464 r2464Den 2432 64 65 := @join r2464Packed 2464 r2464Den 2432 32 32 41 24 r2464S2432N32 r2464S2464N32
private theorem r2464S2496N64 : Budget r2464Packed 2464 r2464Den 2496 64 114 := @join r2464Packed 2464 r2464Den 2496 32 32 47 67 r2464S2496N32 r2464S2528N32
private theorem r2464S2560N64 : Budget r2464Packed 2464 r2464Den 2560 64 268 := @join r2464Packed 2464 r2464Den 2560 32 32 94 174 r2464S2560N32 r2464S2592N32
private theorem r2464S2624N64 : Budget r2464Packed 2464 r2464Den 2624 64 533 := @join r2464Packed 2464 r2464Den 2624 32 32 220 313 r2464S2624N32 r2464S2656N32
private theorem r2464S2304N128 : Budget r2464Packed 2464 r2464Den 2304 128 142 := @join r2464Packed 2464 r2464Den 2304 64 64 4 138 r2464S2304N64 r2464S2368N64
private theorem r2464S2432N128 : Budget r2464Packed 2464 r2464Den 2432 128 179 := @join r2464Packed 2464 r2464Den 2432 64 64 65 114 r2464S2432N64 r2464S2496N64
private theorem r2464S2560N128 : Budget r2464Packed 2464 r2464Den 2560 128 801 := @join r2464Packed 2464 r2464Den 2560 64 64 268 533 r2464S2560N64 r2464S2624N64
private theorem r2464S2304N256 : Budget r2464Packed 2464 r2464Den 2304 256 321 := @join r2464Packed 2464 r2464Den 2304 128 128 142 179 r2464S2304N128 r2464S2432N128
private theorem r2464S2560N148 : Budget r2464Packed 2464 r2464Den 2560 148 805 := @join r2464Packed 2464 r2464Den 2560 128 20 801 4 r2464S2560N128 r2464S2688N20
private theorem r2464S2304N404 : Budget r2464Packed 2464 r2464Den 2304 404 1126 := @join r2464Packed 2464 r2464Den 2304 256 148 321 805 r2464S2304N256 r2464S2560N148
theorem r2464Part3 : Budget r2464Packed 2464 r2464Den 2304 404 1126 := r2464S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
