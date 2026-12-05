import Round2uBatch2524Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2524G144 : Budget r2524Packed 2524 r2524Den 2304 16 1 := by decide +kernel
private theorem r2524G145 : Budget r2524Packed 2524 r2524Den 2320 16 1 := by decide +kernel
private theorem r2524G146 : Budget r2524Packed 2524 r2524Den 2336 16 1 := by decide +kernel
private theorem r2524G147 : Budget r2524Packed 2524 r2524Den 2352 16 1 := by decide +kernel
private theorem r2524G148 : Budget r2524Packed 2524 r2524Den 2368 16 1 := by decide +kernel
private theorem r2524G149 : Budget r2524Packed 2524 r2524Den 2384 16 31 := by decide +kernel
private theorem r2524G150 : Budget r2524Packed 2524 r2524Den 2400 16 25 := by decide +kernel
private theorem r2524G151 : Budget r2524Packed 2524 r2524Den 2416 16 36 := by decide +kernel
private theorem r2524G152 : Budget r2524Packed 2524 r2524Den 2432 16 24 := by decide +kernel
private theorem r2524G153 : Budget r2524Packed 2524 r2524Den 2448 16 24 := by decide +kernel
private theorem r2524G154 : Budget r2524Packed 2524 r2524Den 2464 16 17 := by decide +kernel
private theorem r2524G155 : Budget r2524Packed 2524 r2524Den 2480 16 15 := by decide +kernel
private theorem r2524G156 : Budget r2524Packed 2524 r2524Den 2496 16 24 := by decide +kernel
private theorem r2524G157 : Budget r2524Packed 2524 r2524Den 2512 16 20 := by decide +kernel
private theorem r2524G158 : Budget r2524Packed 2524 r2524Den 2528 16 21 := by decide +kernel
private theorem r2524G159 : Budget r2524Packed 2524 r2524Den 2544 16 31 := by decide +kernel
private theorem r2524G160 : Budget r2524Packed 2524 r2524Den 2560 16 44 := by decide +kernel
private theorem r2524G161 : Budget r2524Packed 2524 r2524Den 2576 16 28 := by decide +kernel
private theorem r2524G162 : Budget r2524Packed 2524 r2524Den 2592 16 99 := by decide +kernel
private theorem r2524G163 : Budget r2524Packed 2524 r2524Den 2608 16 104 := by decide +kernel
private theorem r2524G164 : Budget r2524Packed 2524 r2524Den 2624 16 85 := by decide +kernel
private theorem r2524G165 : Budget r2524Packed 2524 r2524Den 2640 16 145 := by decide +kernel
private theorem r2524G166 : Budget r2524Packed 2524 r2524Den 2656 16 140 := by decide +kernel
private theorem r2524G167 : Budget r2524Packed 2524 r2524Den 2672 16 215 := by decide +kernel
private theorem r2524G168 : Budget r2524Packed 2524 r2524Den 2688 16 5 := by decide +kernel
private theorem r2524G169 : Budget r2524Packed 2524 r2524Den 2704 4 0 := by decide +kernel
private theorem r2524S2304N32 : Budget r2524Packed 2524 r2524Den 2304 32 2 := @join r2524Packed 2524 r2524Den 2304 16 16 1 1 r2524G144 r2524G145
private theorem r2524S2336N32 : Budget r2524Packed 2524 r2524Den 2336 32 2 := @join r2524Packed 2524 r2524Den 2336 16 16 1 1 r2524G146 r2524G147
private theorem r2524S2368N32 : Budget r2524Packed 2524 r2524Den 2368 32 32 := @join r2524Packed 2524 r2524Den 2368 16 16 1 31 r2524G148 r2524G149
private theorem r2524S2400N32 : Budget r2524Packed 2524 r2524Den 2400 32 61 := @join r2524Packed 2524 r2524Den 2400 16 16 25 36 r2524G150 r2524G151
private theorem r2524S2432N32 : Budget r2524Packed 2524 r2524Den 2432 32 48 := @join r2524Packed 2524 r2524Den 2432 16 16 24 24 r2524G152 r2524G153
private theorem r2524S2464N32 : Budget r2524Packed 2524 r2524Den 2464 32 32 := @join r2524Packed 2524 r2524Den 2464 16 16 17 15 r2524G154 r2524G155
private theorem r2524S2496N32 : Budget r2524Packed 2524 r2524Den 2496 32 44 := @join r2524Packed 2524 r2524Den 2496 16 16 24 20 r2524G156 r2524G157
private theorem r2524S2528N32 : Budget r2524Packed 2524 r2524Den 2528 32 52 := @join r2524Packed 2524 r2524Den 2528 16 16 21 31 r2524G158 r2524G159
private theorem r2524S2560N32 : Budget r2524Packed 2524 r2524Den 2560 32 72 := @join r2524Packed 2524 r2524Den 2560 16 16 44 28 r2524G160 r2524G161
private theorem r2524S2592N32 : Budget r2524Packed 2524 r2524Den 2592 32 203 := @join r2524Packed 2524 r2524Den 2592 16 16 99 104 r2524G162 r2524G163
private theorem r2524S2624N32 : Budget r2524Packed 2524 r2524Den 2624 32 230 := @join r2524Packed 2524 r2524Den 2624 16 16 85 145 r2524G164 r2524G165
private theorem r2524S2656N32 : Budget r2524Packed 2524 r2524Den 2656 32 355 := @join r2524Packed 2524 r2524Den 2656 16 16 140 215 r2524G166 r2524G167
private theorem r2524S2688N20 : Budget r2524Packed 2524 r2524Den 2688 20 5 := @join r2524Packed 2524 r2524Den 2688 16 4 5 0 r2524G168 r2524G169
private theorem r2524S2304N64 : Budget r2524Packed 2524 r2524Den 2304 64 4 := @join r2524Packed 2524 r2524Den 2304 32 32 2 2 r2524S2304N32 r2524S2336N32
private theorem r2524S2368N64 : Budget r2524Packed 2524 r2524Den 2368 64 93 := @join r2524Packed 2524 r2524Den 2368 32 32 32 61 r2524S2368N32 r2524S2400N32
private theorem r2524S2432N64 : Budget r2524Packed 2524 r2524Den 2432 64 80 := @join r2524Packed 2524 r2524Den 2432 32 32 48 32 r2524S2432N32 r2524S2464N32
private theorem r2524S2496N64 : Budget r2524Packed 2524 r2524Den 2496 64 96 := @join r2524Packed 2524 r2524Den 2496 32 32 44 52 r2524S2496N32 r2524S2528N32
private theorem r2524S2560N64 : Budget r2524Packed 2524 r2524Den 2560 64 275 := @join r2524Packed 2524 r2524Den 2560 32 32 72 203 r2524S2560N32 r2524S2592N32
private theorem r2524S2624N64 : Budget r2524Packed 2524 r2524Den 2624 64 585 := @join r2524Packed 2524 r2524Den 2624 32 32 230 355 r2524S2624N32 r2524S2656N32
private theorem r2524S2304N128 : Budget r2524Packed 2524 r2524Den 2304 128 97 := @join r2524Packed 2524 r2524Den 2304 64 64 4 93 r2524S2304N64 r2524S2368N64
private theorem r2524S2432N128 : Budget r2524Packed 2524 r2524Den 2432 128 176 := @join r2524Packed 2524 r2524Den 2432 64 64 80 96 r2524S2432N64 r2524S2496N64
private theorem r2524S2560N128 : Budget r2524Packed 2524 r2524Den 2560 128 860 := @join r2524Packed 2524 r2524Den 2560 64 64 275 585 r2524S2560N64 r2524S2624N64
private theorem r2524S2304N256 : Budget r2524Packed 2524 r2524Den 2304 256 273 := @join r2524Packed 2524 r2524Den 2304 128 128 97 176 r2524S2304N128 r2524S2432N128
private theorem r2524S2560N148 : Budget r2524Packed 2524 r2524Den 2560 148 865 := @join r2524Packed 2524 r2524Den 2560 128 20 860 5 r2524S2560N128 r2524S2688N20
private theorem r2524S2304N404 : Budget r2524Packed 2524 r2524Den 2304 404 1138 := @join r2524Packed 2524 r2524Den 2304 256 148 273 865 r2524S2304N256 r2524S2560N148
theorem r2524Part3 : Budget r2524Packed 2524 r2524Den 2304 404 1138 := r2524S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
