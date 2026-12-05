import Round2uBatch2448Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2448G144 : Budget r2448Packed 2448 r2448Den 2304 16 1 := by decide +kernel
private theorem r2448G145 : Budget r2448Packed 2448 r2448Den 2320 16 1 := by decide +kernel
private theorem r2448G146 : Budget r2448Packed 2448 r2448Den 2336 16 1 := by decide +kernel
private theorem r2448G147 : Budget r2448Packed 2448 r2448Den 2352 16 1 := by decide +kernel
private theorem r2448G148 : Budget r2448Packed 2448 r2448Den 2368 16 1 := by decide +kernel
private theorem r2448G149 : Budget r2448Packed 2448 r2448Den 2384 16 20 := by decide +kernel
private theorem r2448G150 : Budget r2448Packed 2448 r2448Den 2400 16 19 := by decide +kernel
private theorem r2448G151 : Budget r2448Packed 2448 r2448Den 2416 16 19 := by decide +kernel
private theorem r2448G152 : Budget r2448Packed 2448 r2448Den 2432 16 16 := by decide +kernel
private theorem r2448G153 : Budget r2448Packed 2448 r2448Den 2448 16 13 := by decide +kernel
private theorem r2448G154 : Budget r2448Packed 2448 r2448Den 2464 16 18 := by decide +kernel
private theorem r2448G155 : Budget r2448Packed 2448 r2448Den 2480 16 12 := by decide +kernel
private theorem r2448G156 : Budget r2448Packed 2448 r2448Den 2496 16 16 := by decide +kernel
private theorem r2448G157 : Budget r2448Packed 2448 r2448Den 2512 16 16 := by decide +kernel
private theorem r2448G158 : Budget r2448Packed 2448 r2448Den 2528 16 17 := by decide +kernel
private theorem r2448G159 : Budget r2448Packed 2448 r2448Den 2544 16 40 := by decide +kernel
private theorem r2448G160 : Budget r2448Packed 2448 r2448Den 2560 16 17 := by decide +kernel
private theorem r2448G161 : Budget r2448Packed 2448 r2448Den 2576 16 19 := by decide +kernel
private theorem r2448G162 : Budget r2448Packed 2448 r2448Den 2592 16 35 := by decide +kernel
private theorem r2448G163 : Budget r2448Packed 2448 r2448Den 2608 16 102 := by decide +kernel
private theorem r2448G164 : Budget r2448Packed 2448 r2448Den 2624 16 86 := by decide +kernel
private theorem r2448G165 : Budget r2448Packed 2448 r2448Den 2640 16 104 := by decide +kernel
private theorem r2448G166 : Budget r2448Packed 2448 r2448Den 2656 16 132 := by decide +kernel
private theorem r2448G167 : Budget r2448Packed 2448 r2448Den 2672 16 110 := by decide +kernel
private theorem r2448G168 : Budget r2448Packed 2448 r2448Den 2688 16 4 := by decide +kernel
private theorem r2448G169 : Budget r2448Packed 2448 r2448Den 2704 4 0 := by decide +kernel
private theorem r2448S2304N32 : Budget r2448Packed 2448 r2448Den 2304 32 2 := @join r2448Packed 2448 r2448Den 2304 16 16 1 1 r2448G144 r2448G145
private theorem r2448S2336N32 : Budget r2448Packed 2448 r2448Den 2336 32 2 := @join r2448Packed 2448 r2448Den 2336 16 16 1 1 r2448G146 r2448G147
private theorem r2448S2368N32 : Budget r2448Packed 2448 r2448Den 2368 32 21 := @join r2448Packed 2448 r2448Den 2368 16 16 1 20 r2448G148 r2448G149
private theorem r2448S2400N32 : Budget r2448Packed 2448 r2448Den 2400 32 38 := @join r2448Packed 2448 r2448Den 2400 16 16 19 19 r2448G150 r2448G151
private theorem r2448S2432N32 : Budget r2448Packed 2448 r2448Den 2432 32 29 := @join r2448Packed 2448 r2448Den 2432 16 16 16 13 r2448G152 r2448G153
private theorem r2448S2464N32 : Budget r2448Packed 2448 r2448Den 2464 32 30 := @join r2448Packed 2448 r2448Den 2464 16 16 18 12 r2448G154 r2448G155
private theorem r2448S2496N32 : Budget r2448Packed 2448 r2448Den 2496 32 32 := @join r2448Packed 2448 r2448Den 2496 16 16 16 16 r2448G156 r2448G157
private theorem r2448S2528N32 : Budget r2448Packed 2448 r2448Den 2528 32 57 := @join r2448Packed 2448 r2448Den 2528 16 16 17 40 r2448G158 r2448G159
private theorem r2448S2560N32 : Budget r2448Packed 2448 r2448Den 2560 32 36 := @join r2448Packed 2448 r2448Den 2560 16 16 17 19 r2448G160 r2448G161
private theorem r2448S2592N32 : Budget r2448Packed 2448 r2448Den 2592 32 137 := @join r2448Packed 2448 r2448Den 2592 16 16 35 102 r2448G162 r2448G163
private theorem r2448S2624N32 : Budget r2448Packed 2448 r2448Den 2624 32 190 := @join r2448Packed 2448 r2448Den 2624 16 16 86 104 r2448G164 r2448G165
private theorem r2448S2656N32 : Budget r2448Packed 2448 r2448Den 2656 32 242 := @join r2448Packed 2448 r2448Den 2656 16 16 132 110 r2448G166 r2448G167
private theorem r2448S2688N20 : Budget r2448Packed 2448 r2448Den 2688 20 4 := @join r2448Packed 2448 r2448Den 2688 16 4 4 0 r2448G168 r2448G169
private theorem r2448S2304N64 : Budget r2448Packed 2448 r2448Den 2304 64 4 := @join r2448Packed 2448 r2448Den 2304 32 32 2 2 r2448S2304N32 r2448S2336N32
private theorem r2448S2368N64 : Budget r2448Packed 2448 r2448Den 2368 64 59 := @join r2448Packed 2448 r2448Den 2368 32 32 21 38 r2448S2368N32 r2448S2400N32
private theorem r2448S2432N64 : Budget r2448Packed 2448 r2448Den 2432 64 59 := @join r2448Packed 2448 r2448Den 2432 32 32 29 30 r2448S2432N32 r2448S2464N32
private theorem r2448S2496N64 : Budget r2448Packed 2448 r2448Den 2496 64 89 := @join r2448Packed 2448 r2448Den 2496 32 32 32 57 r2448S2496N32 r2448S2528N32
private theorem r2448S2560N64 : Budget r2448Packed 2448 r2448Den 2560 64 173 := @join r2448Packed 2448 r2448Den 2560 32 32 36 137 r2448S2560N32 r2448S2592N32
private theorem r2448S2624N64 : Budget r2448Packed 2448 r2448Den 2624 64 432 := @join r2448Packed 2448 r2448Den 2624 32 32 190 242 r2448S2624N32 r2448S2656N32
private theorem r2448S2304N128 : Budget r2448Packed 2448 r2448Den 2304 128 63 := @join r2448Packed 2448 r2448Den 2304 64 64 4 59 r2448S2304N64 r2448S2368N64
private theorem r2448S2432N128 : Budget r2448Packed 2448 r2448Den 2432 128 148 := @join r2448Packed 2448 r2448Den 2432 64 64 59 89 r2448S2432N64 r2448S2496N64
private theorem r2448S2560N128 : Budget r2448Packed 2448 r2448Den 2560 128 605 := @join r2448Packed 2448 r2448Den 2560 64 64 173 432 r2448S2560N64 r2448S2624N64
private theorem r2448S2304N256 : Budget r2448Packed 2448 r2448Den 2304 256 211 := @join r2448Packed 2448 r2448Den 2304 128 128 63 148 r2448S2304N128 r2448S2432N128
private theorem r2448S2560N148 : Budget r2448Packed 2448 r2448Den 2560 148 609 := @join r2448Packed 2448 r2448Den 2560 128 20 605 4 r2448S2560N128 r2448S2688N20
private theorem r2448S2304N404 : Budget r2448Packed 2448 r2448Den 2304 404 820 := @join r2448Packed 2448 r2448Den 2304 256 148 211 609 r2448S2304N256 r2448S2560N148
theorem r2448Part3 : Budget r2448Packed 2448 r2448Den 2304 404 820 := r2448S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
