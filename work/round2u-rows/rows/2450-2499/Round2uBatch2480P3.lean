import Round2uBatch2480Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2480G144 : Budget r2480Packed 2480 r2480Den 2304 16 1 := by decide +kernel
private theorem r2480G145 : Budget r2480Packed 2480 r2480Den 2320 16 1 := by decide +kernel
private theorem r2480G146 : Budget r2480Packed 2480 r2480Den 2336 16 1 := by decide +kernel
private theorem r2480G147 : Budget r2480Packed 2480 r2480Den 2352 16 1 := by decide +kernel
private theorem r2480G148 : Budget r2480Packed 2480 r2480Den 2368 16 2 := by decide +kernel
private theorem r2480G149 : Budget r2480Packed 2480 r2480Den 2384 16 49 := by decide +kernel
private theorem r2480G150 : Budget r2480Packed 2480 r2480Den 2400 16 17 := by decide +kernel
private theorem r2480G151 : Budget r2480Packed 2480 r2480Den 2416 16 29 := by decide +kernel
private theorem r2480G152 : Budget r2480Packed 2480 r2480Den 2432 16 21 := by decide +kernel
private theorem r2480G153 : Budget r2480Packed 2480 r2480Den 2448 16 20 := by decide +kernel
private theorem r2480G154 : Budget r2480Packed 2480 r2480Den 2464 16 19 := by decide +kernel
private theorem r2480G155 : Budget r2480Packed 2480 r2480Den 2480 16 8 := by decide +kernel
private theorem r2480G156 : Budget r2480Packed 2480 r2480Den 2496 16 25 := by decide +kernel
private theorem r2480G157 : Budget r2480Packed 2480 r2480Den 2512 16 18 := by decide +kernel
private theorem r2480G158 : Budget r2480Packed 2480 r2480Den 2528 16 41 := by decide +kernel
private theorem r2480G159 : Budget r2480Packed 2480 r2480Den 2544 16 43 := by decide +kernel
private theorem r2480G160 : Budget r2480Packed 2480 r2480Den 2560 16 51 := by decide +kernel
private theorem r2480G161 : Budget r2480Packed 2480 r2480Den 2576 16 61 := by decide +kernel
private theorem r2480G162 : Budget r2480Packed 2480 r2480Den 2592 16 55 := by decide +kernel
private theorem r2480G163 : Budget r2480Packed 2480 r2480Den 2608 16 64 := by decide +kernel
private theorem r2480G164 : Budget r2480Packed 2480 r2480Den 2624 16 121 := by decide +kernel
private theorem r2480G165 : Budget r2480Packed 2480 r2480Den 2640 16 112 := by decide +kernel
private theorem r2480G166 : Budget r2480Packed 2480 r2480Den 2656 16 279 := by decide +kernel
private theorem r2480G167 : Budget r2480Packed 2480 r2480Den 2672 16 221 := by decide +kernel
private theorem r2480G168 : Budget r2480Packed 2480 r2480Den 2688 16 5 := by decide +kernel
private theorem r2480G169 : Budget r2480Packed 2480 r2480Den 2704 4 0 := by decide +kernel
private theorem r2480S2304N32 : Budget r2480Packed 2480 r2480Den 2304 32 2 := @join r2480Packed 2480 r2480Den 2304 16 16 1 1 r2480G144 r2480G145
private theorem r2480S2336N32 : Budget r2480Packed 2480 r2480Den 2336 32 2 := @join r2480Packed 2480 r2480Den 2336 16 16 1 1 r2480G146 r2480G147
private theorem r2480S2368N32 : Budget r2480Packed 2480 r2480Den 2368 32 51 := @join r2480Packed 2480 r2480Den 2368 16 16 2 49 r2480G148 r2480G149
private theorem r2480S2400N32 : Budget r2480Packed 2480 r2480Den 2400 32 46 := @join r2480Packed 2480 r2480Den 2400 16 16 17 29 r2480G150 r2480G151
private theorem r2480S2432N32 : Budget r2480Packed 2480 r2480Den 2432 32 41 := @join r2480Packed 2480 r2480Den 2432 16 16 21 20 r2480G152 r2480G153
private theorem r2480S2464N32 : Budget r2480Packed 2480 r2480Den 2464 32 27 := @join r2480Packed 2480 r2480Den 2464 16 16 19 8 r2480G154 r2480G155
private theorem r2480S2496N32 : Budget r2480Packed 2480 r2480Den 2496 32 43 := @join r2480Packed 2480 r2480Den 2496 16 16 25 18 r2480G156 r2480G157
private theorem r2480S2528N32 : Budget r2480Packed 2480 r2480Den 2528 32 84 := @join r2480Packed 2480 r2480Den 2528 16 16 41 43 r2480G158 r2480G159
private theorem r2480S2560N32 : Budget r2480Packed 2480 r2480Den 2560 32 112 := @join r2480Packed 2480 r2480Den 2560 16 16 51 61 r2480G160 r2480G161
private theorem r2480S2592N32 : Budget r2480Packed 2480 r2480Den 2592 32 119 := @join r2480Packed 2480 r2480Den 2592 16 16 55 64 r2480G162 r2480G163
private theorem r2480S2624N32 : Budget r2480Packed 2480 r2480Den 2624 32 233 := @join r2480Packed 2480 r2480Den 2624 16 16 121 112 r2480G164 r2480G165
private theorem r2480S2656N32 : Budget r2480Packed 2480 r2480Den 2656 32 500 := @join r2480Packed 2480 r2480Den 2656 16 16 279 221 r2480G166 r2480G167
private theorem r2480S2688N20 : Budget r2480Packed 2480 r2480Den 2688 20 5 := @join r2480Packed 2480 r2480Den 2688 16 4 5 0 r2480G168 r2480G169
private theorem r2480S2304N64 : Budget r2480Packed 2480 r2480Den 2304 64 4 := @join r2480Packed 2480 r2480Den 2304 32 32 2 2 r2480S2304N32 r2480S2336N32
private theorem r2480S2368N64 : Budget r2480Packed 2480 r2480Den 2368 64 97 := @join r2480Packed 2480 r2480Den 2368 32 32 51 46 r2480S2368N32 r2480S2400N32
private theorem r2480S2432N64 : Budget r2480Packed 2480 r2480Den 2432 64 68 := @join r2480Packed 2480 r2480Den 2432 32 32 41 27 r2480S2432N32 r2480S2464N32
private theorem r2480S2496N64 : Budget r2480Packed 2480 r2480Den 2496 64 127 := @join r2480Packed 2480 r2480Den 2496 32 32 43 84 r2480S2496N32 r2480S2528N32
private theorem r2480S2560N64 : Budget r2480Packed 2480 r2480Den 2560 64 231 := @join r2480Packed 2480 r2480Den 2560 32 32 112 119 r2480S2560N32 r2480S2592N32
private theorem r2480S2624N64 : Budget r2480Packed 2480 r2480Den 2624 64 733 := @join r2480Packed 2480 r2480Den 2624 32 32 233 500 r2480S2624N32 r2480S2656N32
private theorem r2480S2304N128 : Budget r2480Packed 2480 r2480Den 2304 128 101 := @join r2480Packed 2480 r2480Den 2304 64 64 4 97 r2480S2304N64 r2480S2368N64
private theorem r2480S2432N128 : Budget r2480Packed 2480 r2480Den 2432 128 195 := @join r2480Packed 2480 r2480Den 2432 64 64 68 127 r2480S2432N64 r2480S2496N64
private theorem r2480S2560N128 : Budget r2480Packed 2480 r2480Den 2560 128 964 := @join r2480Packed 2480 r2480Den 2560 64 64 231 733 r2480S2560N64 r2480S2624N64
private theorem r2480S2304N256 : Budget r2480Packed 2480 r2480Den 2304 256 296 := @join r2480Packed 2480 r2480Den 2304 128 128 101 195 r2480S2304N128 r2480S2432N128
private theorem r2480S2560N148 : Budget r2480Packed 2480 r2480Den 2560 148 969 := @join r2480Packed 2480 r2480Den 2560 128 20 964 5 r2480S2560N128 r2480S2688N20
private theorem r2480S2304N404 : Budget r2480Packed 2480 r2480Den 2304 404 1265 := @join r2480Packed 2480 r2480Den 2304 256 148 296 969 r2480S2304N256 r2480S2560N148
theorem r2480Part3 : Budget r2480Packed 2480 r2480Den 2304 404 1265 := r2480S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
