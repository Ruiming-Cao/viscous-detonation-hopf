import Round2uBatch2504Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2504G144 : Budget r2504Packed 2504 r2504Den 2304 16 1 := by decide +kernel
private theorem r2504G145 : Budget r2504Packed 2504 r2504Den 2320 16 1 := by decide +kernel
private theorem r2504G146 : Budget r2504Packed 2504 r2504Den 2336 16 1 := by decide +kernel
private theorem r2504G147 : Budget r2504Packed 2504 r2504Den 2352 16 1 := by decide +kernel
private theorem r2504G148 : Budget r2504Packed 2504 r2504Den 2368 16 1 := by decide +kernel
private theorem r2504G149 : Budget r2504Packed 2504 r2504Den 2384 16 55 := by decide +kernel
private theorem r2504G150 : Budget r2504Packed 2504 r2504Den 2400 16 22 := by decide +kernel
private theorem r2504G151 : Budget r2504Packed 2504 r2504Den 2416 16 31 := by decide +kernel
private theorem r2504G152 : Budget r2504Packed 2504 r2504Den 2432 16 16 := by decide +kernel
private theorem r2504G153 : Budget r2504Packed 2504 r2504Den 2448 16 18 := by decide +kernel
private theorem r2504G154 : Budget r2504Packed 2504 r2504Den 2464 16 17 := by decide +kernel
private theorem r2504G155 : Budget r2504Packed 2504 r2504Den 2480 16 32 := by decide +kernel
private theorem r2504G156 : Budget r2504Packed 2504 r2504Den 2496 16 29 := by decide +kernel
private theorem r2504G157 : Budget r2504Packed 2504 r2504Den 2512 16 28 := by decide +kernel
private theorem r2504G158 : Budget r2504Packed 2504 r2504Den 2528 16 18 := by decide +kernel
private theorem r2504G159 : Budget r2504Packed 2504 r2504Den 2544 16 45 := by decide +kernel
private theorem r2504G160 : Budget r2504Packed 2504 r2504Den 2560 16 37 := by decide +kernel
private theorem r2504G161 : Budget r2504Packed 2504 r2504Den 2576 16 71 := by decide +kernel
private theorem r2504G162 : Budget r2504Packed 2504 r2504Den 2592 16 73 := by decide +kernel
private theorem r2504G163 : Budget r2504Packed 2504 r2504Den 2608 16 93 := by decide +kernel
private theorem r2504G164 : Budget r2504Packed 2504 r2504Den 2624 16 101 := by decide +kernel
private theorem r2504G165 : Budget r2504Packed 2504 r2504Den 2640 16 136 := by decide +kernel
private theorem r2504G166 : Budget r2504Packed 2504 r2504Den 2656 16 115 := by decide +kernel
private theorem r2504G167 : Budget r2504Packed 2504 r2504Den 2672 16 114 := by decide +kernel
private theorem r2504G168 : Budget r2504Packed 2504 r2504Den 2688 16 5 := by decide +kernel
private theorem r2504G169 : Budget r2504Packed 2504 r2504Den 2704 4 0 := by decide +kernel
private theorem r2504S2304N32 : Budget r2504Packed 2504 r2504Den 2304 32 2 := @join r2504Packed 2504 r2504Den 2304 16 16 1 1 r2504G144 r2504G145
private theorem r2504S2336N32 : Budget r2504Packed 2504 r2504Den 2336 32 2 := @join r2504Packed 2504 r2504Den 2336 16 16 1 1 r2504G146 r2504G147
private theorem r2504S2368N32 : Budget r2504Packed 2504 r2504Den 2368 32 56 := @join r2504Packed 2504 r2504Den 2368 16 16 1 55 r2504G148 r2504G149
private theorem r2504S2400N32 : Budget r2504Packed 2504 r2504Den 2400 32 53 := @join r2504Packed 2504 r2504Den 2400 16 16 22 31 r2504G150 r2504G151
private theorem r2504S2432N32 : Budget r2504Packed 2504 r2504Den 2432 32 34 := @join r2504Packed 2504 r2504Den 2432 16 16 16 18 r2504G152 r2504G153
private theorem r2504S2464N32 : Budget r2504Packed 2504 r2504Den 2464 32 49 := @join r2504Packed 2504 r2504Den 2464 16 16 17 32 r2504G154 r2504G155
private theorem r2504S2496N32 : Budget r2504Packed 2504 r2504Den 2496 32 57 := @join r2504Packed 2504 r2504Den 2496 16 16 29 28 r2504G156 r2504G157
private theorem r2504S2528N32 : Budget r2504Packed 2504 r2504Den 2528 32 63 := @join r2504Packed 2504 r2504Den 2528 16 16 18 45 r2504G158 r2504G159
private theorem r2504S2560N32 : Budget r2504Packed 2504 r2504Den 2560 32 108 := @join r2504Packed 2504 r2504Den 2560 16 16 37 71 r2504G160 r2504G161
private theorem r2504S2592N32 : Budget r2504Packed 2504 r2504Den 2592 32 166 := @join r2504Packed 2504 r2504Den 2592 16 16 73 93 r2504G162 r2504G163
private theorem r2504S2624N32 : Budget r2504Packed 2504 r2504Den 2624 32 237 := @join r2504Packed 2504 r2504Den 2624 16 16 101 136 r2504G164 r2504G165
private theorem r2504S2656N32 : Budget r2504Packed 2504 r2504Den 2656 32 229 := @join r2504Packed 2504 r2504Den 2656 16 16 115 114 r2504G166 r2504G167
private theorem r2504S2688N20 : Budget r2504Packed 2504 r2504Den 2688 20 5 := @join r2504Packed 2504 r2504Den 2688 16 4 5 0 r2504G168 r2504G169
private theorem r2504S2304N64 : Budget r2504Packed 2504 r2504Den 2304 64 4 := @join r2504Packed 2504 r2504Den 2304 32 32 2 2 r2504S2304N32 r2504S2336N32
private theorem r2504S2368N64 : Budget r2504Packed 2504 r2504Den 2368 64 109 := @join r2504Packed 2504 r2504Den 2368 32 32 56 53 r2504S2368N32 r2504S2400N32
private theorem r2504S2432N64 : Budget r2504Packed 2504 r2504Den 2432 64 83 := @join r2504Packed 2504 r2504Den 2432 32 32 34 49 r2504S2432N32 r2504S2464N32
private theorem r2504S2496N64 : Budget r2504Packed 2504 r2504Den 2496 64 120 := @join r2504Packed 2504 r2504Den 2496 32 32 57 63 r2504S2496N32 r2504S2528N32
private theorem r2504S2560N64 : Budget r2504Packed 2504 r2504Den 2560 64 274 := @join r2504Packed 2504 r2504Den 2560 32 32 108 166 r2504S2560N32 r2504S2592N32
private theorem r2504S2624N64 : Budget r2504Packed 2504 r2504Den 2624 64 466 := @join r2504Packed 2504 r2504Den 2624 32 32 237 229 r2504S2624N32 r2504S2656N32
private theorem r2504S2304N128 : Budget r2504Packed 2504 r2504Den 2304 128 113 := @join r2504Packed 2504 r2504Den 2304 64 64 4 109 r2504S2304N64 r2504S2368N64
private theorem r2504S2432N128 : Budget r2504Packed 2504 r2504Den 2432 128 203 := @join r2504Packed 2504 r2504Den 2432 64 64 83 120 r2504S2432N64 r2504S2496N64
private theorem r2504S2560N128 : Budget r2504Packed 2504 r2504Den 2560 128 740 := @join r2504Packed 2504 r2504Den 2560 64 64 274 466 r2504S2560N64 r2504S2624N64
private theorem r2504S2304N256 : Budget r2504Packed 2504 r2504Den 2304 256 316 := @join r2504Packed 2504 r2504Den 2304 128 128 113 203 r2504S2304N128 r2504S2432N128
private theorem r2504S2560N148 : Budget r2504Packed 2504 r2504Den 2560 148 745 := @join r2504Packed 2504 r2504Den 2560 128 20 740 5 r2504S2560N128 r2504S2688N20
private theorem r2504S2304N404 : Budget r2504Packed 2504 r2504Den 2304 404 1061 := @join r2504Packed 2504 r2504Den 2304 256 148 316 745 r2504S2304N256 r2504S2560N148
theorem r2504Part3 : Budget r2504Packed 2504 r2504Den 2304 404 1061 := r2504S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
