import Round2uBatch2388Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2388G144 : Budget r2388Packed 2388 r2388Den 2304 16 1 := by decide +kernel
private theorem r2388G145 : Budget r2388Packed 2388 r2388Den 2320 16 1 := by decide +kernel
private theorem r2388G146 : Budget r2388Packed 2388 r2388Den 2336 16 1 := by decide +kernel
private theorem r2388G147 : Budget r2388Packed 2388 r2388Den 2352 16 1 := by decide +kernel
private theorem r2388G148 : Budget r2388Packed 2388 r2388Den 2368 16 1 := by decide +kernel
private theorem r2388G149 : Budget r2388Packed 2388 r2388Den 2384 16 12 := by decide +kernel
private theorem r2388G150 : Budget r2388Packed 2388 r2388Den 2400 16 9 := by decide +kernel
private theorem r2388G151 : Budget r2388Packed 2388 r2388Den 2416 16 9 := by decide +kernel
private theorem r2388G152 : Budget r2388Packed 2388 r2388Den 2432 16 8 := by decide +kernel
private theorem r2388G153 : Budget r2388Packed 2388 r2388Den 2448 16 4 := by decide +kernel
private theorem r2388G154 : Budget r2388Packed 2388 r2388Den 2464 16 9 := by decide +kernel
private theorem r2388G155 : Budget r2388Packed 2388 r2388Den 2480 16 4 := by decide +kernel
private theorem r2388G156 : Budget r2388Packed 2388 r2388Den 2496 16 7 := by decide +kernel
private theorem r2388G157 : Budget r2388Packed 2388 r2388Den 2512 16 7 := by decide +kernel
private theorem r2388G158 : Budget r2388Packed 2388 r2388Den 2528 16 4 := by decide +kernel
private theorem r2388G159 : Budget r2388Packed 2388 r2388Den 2544 16 12 := by decide +kernel
private theorem r2388G160 : Budget r2388Packed 2388 r2388Den 2560 16 12 := by decide +kernel
private theorem r2388G161 : Budget r2388Packed 2388 r2388Den 2576 16 12 := by decide +kernel
private theorem r2388G162 : Budget r2388Packed 2388 r2388Den 2592 16 21 := by decide +kernel
private theorem r2388G163 : Budget r2388Packed 2388 r2388Den 2608 16 18 := by decide +kernel
private theorem r2388G164 : Budget r2388Packed 2388 r2388Den 2624 16 26 := by decide +kernel
private theorem r2388G165 : Budget r2388Packed 2388 r2388Den 2640 16 51 := by decide +kernel
private theorem r2388G166 : Budget r2388Packed 2388 r2388Den 2656 16 53 := by decide +kernel
private theorem r2388G167 : Budget r2388Packed 2388 r2388Den 2672 16 33 := by decide +kernel
private theorem r2388G168 : Budget r2388Packed 2388 r2388Den 2688 16 1 := by decide +kernel
private theorem r2388G169 : Budget r2388Packed 2388 r2388Den 2704 4 0 := by decide +kernel
private theorem r2388S2304N32 : Budget r2388Packed 2388 r2388Den 2304 32 2 := @join r2388Packed 2388 r2388Den 2304 16 16 1 1 r2388G144 r2388G145
private theorem r2388S2336N32 : Budget r2388Packed 2388 r2388Den 2336 32 2 := @join r2388Packed 2388 r2388Den 2336 16 16 1 1 r2388G146 r2388G147
private theorem r2388S2368N32 : Budget r2388Packed 2388 r2388Den 2368 32 13 := @join r2388Packed 2388 r2388Den 2368 16 16 1 12 r2388G148 r2388G149
private theorem r2388S2400N32 : Budget r2388Packed 2388 r2388Den 2400 32 18 := @join r2388Packed 2388 r2388Den 2400 16 16 9 9 r2388G150 r2388G151
private theorem r2388S2432N32 : Budget r2388Packed 2388 r2388Den 2432 32 12 := @join r2388Packed 2388 r2388Den 2432 16 16 8 4 r2388G152 r2388G153
private theorem r2388S2464N32 : Budget r2388Packed 2388 r2388Den 2464 32 13 := @join r2388Packed 2388 r2388Den 2464 16 16 9 4 r2388G154 r2388G155
private theorem r2388S2496N32 : Budget r2388Packed 2388 r2388Den 2496 32 14 := @join r2388Packed 2388 r2388Den 2496 16 16 7 7 r2388G156 r2388G157
private theorem r2388S2528N32 : Budget r2388Packed 2388 r2388Den 2528 32 16 := @join r2388Packed 2388 r2388Den 2528 16 16 4 12 r2388G158 r2388G159
private theorem r2388S2560N32 : Budget r2388Packed 2388 r2388Den 2560 32 24 := @join r2388Packed 2388 r2388Den 2560 16 16 12 12 r2388G160 r2388G161
private theorem r2388S2592N32 : Budget r2388Packed 2388 r2388Den 2592 32 39 := @join r2388Packed 2388 r2388Den 2592 16 16 21 18 r2388G162 r2388G163
private theorem r2388S2624N32 : Budget r2388Packed 2388 r2388Den 2624 32 77 := @join r2388Packed 2388 r2388Den 2624 16 16 26 51 r2388G164 r2388G165
private theorem r2388S2656N32 : Budget r2388Packed 2388 r2388Den 2656 32 86 := @join r2388Packed 2388 r2388Den 2656 16 16 53 33 r2388G166 r2388G167
private theorem r2388S2688N20 : Budget r2388Packed 2388 r2388Den 2688 20 1 := @join r2388Packed 2388 r2388Den 2688 16 4 1 0 r2388G168 r2388G169
private theorem r2388S2304N64 : Budget r2388Packed 2388 r2388Den 2304 64 4 := @join r2388Packed 2388 r2388Den 2304 32 32 2 2 r2388S2304N32 r2388S2336N32
private theorem r2388S2368N64 : Budget r2388Packed 2388 r2388Den 2368 64 31 := @join r2388Packed 2388 r2388Den 2368 32 32 13 18 r2388S2368N32 r2388S2400N32
private theorem r2388S2432N64 : Budget r2388Packed 2388 r2388Den 2432 64 25 := @join r2388Packed 2388 r2388Den 2432 32 32 12 13 r2388S2432N32 r2388S2464N32
private theorem r2388S2496N64 : Budget r2388Packed 2388 r2388Den 2496 64 30 := @join r2388Packed 2388 r2388Den 2496 32 32 14 16 r2388S2496N32 r2388S2528N32
private theorem r2388S2560N64 : Budget r2388Packed 2388 r2388Den 2560 64 63 := @join r2388Packed 2388 r2388Den 2560 32 32 24 39 r2388S2560N32 r2388S2592N32
private theorem r2388S2624N64 : Budget r2388Packed 2388 r2388Den 2624 64 163 := @join r2388Packed 2388 r2388Den 2624 32 32 77 86 r2388S2624N32 r2388S2656N32
private theorem r2388S2304N128 : Budget r2388Packed 2388 r2388Den 2304 128 35 := @join r2388Packed 2388 r2388Den 2304 64 64 4 31 r2388S2304N64 r2388S2368N64
private theorem r2388S2432N128 : Budget r2388Packed 2388 r2388Den 2432 128 55 := @join r2388Packed 2388 r2388Den 2432 64 64 25 30 r2388S2432N64 r2388S2496N64
private theorem r2388S2560N128 : Budget r2388Packed 2388 r2388Den 2560 128 226 := @join r2388Packed 2388 r2388Den 2560 64 64 63 163 r2388S2560N64 r2388S2624N64
private theorem r2388S2304N256 : Budget r2388Packed 2388 r2388Den 2304 256 90 := @join r2388Packed 2388 r2388Den 2304 128 128 35 55 r2388S2304N128 r2388S2432N128
private theorem r2388S2560N148 : Budget r2388Packed 2388 r2388Den 2560 148 227 := @join r2388Packed 2388 r2388Den 2560 128 20 226 1 r2388S2560N128 r2388S2688N20
private theorem r2388S2304N404 : Budget r2388Packed 2388 r2388Den 2304 404 317 := @join r2388Packed 2388 r2388Den 2304 256 148 90 227 r2388S2304N256 r2388S2560N148
theorem r2388Part3 : Budget r2388Packed 2388 r2388Den 2304 404 317 := r2388S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
