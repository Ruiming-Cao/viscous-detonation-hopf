import Round2uBatch2330Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2330G144 : Budget r2330Packed 2330 r2330Den 2304 16 12 := by decide +kernel
private theorem r2330G145 : Budget r2330Packed 2330 r2330Den 2320 16 74 := by decide +kernel
private theorem r2330G146 : Budget r2330Packed 2330 r2330Den 2336 16 26 := by decide +kernel
private theorem r2330G147 : Budget r2330Packed 2330 r2330Den 2352 16 19 := by decide +kernel
private theorem r2330G148 : Budget r2330Packed 2330 r2330Den 2368 16 14 := by decide +kernel
private theorem r2330G149 : Budget r2330Packed 2330 r2330Den 2384 16 13 := by decide +kernel
private theorem r2330G150 : Budget r2330Packed 2330 r2330Den 2400 16 10 := by decide +kernel
private theorem r2330G151 : Budget r2330Packed 2330 r2330Den 2416 16 6 := by decide +kernel
private theorem r2330G152 : Budget r2330Packed 2330 r2330Den 2432 16 10 := by decide +kernel
private theorem r2330G153 : Budget r2330Packed 2330 r2330Den 2448 16 6 := by decide +kernel
private theorem r2330G154 : Budget r2330Packed 2330 r2330Den 2464 16 4 := by decide +kernel
private theorem r2330G155 : Budget r2330Packed 2330 r2330Den 2480 16 3 := by decide +kernel
private theorem r2330G156 : Budget r2330Packed 2330 r2330Den 2496 16 5 := by decide +kernel
private theorem r2330G157 : Budget r2330Packed 2330 r2330Den 2512 16 7 := by decide +kernel
private theorem r2330G158 : Budget r2330Packed 2330 r2330Den 2528 16 7 := by decide +kernel
private theorem r2330G159 : Budget r2330Packed 2330 r2330Den 2544 16 12 := by decide +kernel
private theorem r2330G160 : Budget r2330Packed 2330 r2330Den 2560 16 20 := by decide +kernel
private theorem r2330G161 : Budget r2330Packed 2330 r2330Den 2576 16 15 := by decide +kernel
private theorem r2330G162 : Budget r2330Packed 2330 r2330Den 2592 16 19 := by decide +kernel
private theorem r2330G163 : Budget r2330Packed 2330 r2330Den 2608 16 17 := by decide +kernel
private theorem r2330G164 : Budget r2330Packed 2330 r2330Den 2624 16 27 := by decide +kernel
private theorem r2330G165 : Budget r2330Packed 2330 r2330Den 2640 16 54 := by decide +kernel
private theorem r2330G166 : Budget r2330Packed 2330 r2330Den 2656 16 36 := by decide +kernel
private theorem r2330G167 : Budget r2330Packed 2330 r2330Den 2672 16 20 := by decide +kernel
private theorem r2330G168 : Budget r2330Packed 2330 r2330Den 2688 16 2 := by decide +kernel
private theorem r2330G169 : Budget r2330Packed 2330 r2330Den 2704 4 0 := by decide +kernel
private theorem r2330S2304N32 : Budget r2330Packed 2330 r2330Den 2304 32 86 := @join r2330Packed 2330 r2330Den 2304 16 16 12 74 r2330G144 r2330G145
private theorem r2330S2336N32 : Budget r2330Packed 2330 r2330Den 2336 32 45 := @join r2330Packed 2330 r2330Den 2336 16 16 26 19 r2330G146 r2330G147
private theorem r2330S2368N32 : Budget r2330Packed 2330 r2330Den 2368 32 27 := @join r2330Packed 2330 r2330Den 2368 16 16 14 13 r2330G148 r2330G149
private theorem r2330S2400N32 : Budget r2330Packed 2330 r2330Den 2400 32 16 := @join r2330Packed 2330 r2330Den 2400 16 16 10 6 r2330G150 r2330G151
private theorem r2330S2432N32 : Budget r2330Packed 2330 r2330Den 2432 32 16 := @join r2330Packed 2330 r2330Den 2432 16 16 10 6 r2330G152 r2330G153
private theorem r2330S2464N32 : Budget r2330Packed 2330 r2330Den 2464 32 7 := @join r2330Packed 2330 r2330Den 2464 16 16 4 3 r2330G154 r2330G155
private theorem r2330S2496N32 : Budget r2330Packed 2330 r2330Den 2496 32 12 := @join r2330Packed 2330 r2330Den 2496 16 16 5 7 r2330G156 r2330G157
private theorem r2330S2528N32 : Budget r2330Packed 2330 r2330Den 2528 32 19 := @join r2330Packed 2330 r2330Den 2528 16 16 7 12 r2330G158 r2330G159
private theorem r2330S2560N32 : Budget r2330Packed 2330 r2330Den 2560 32 35 := @join r2330Packed 2330 r2330Den 2560 16 16 20 15 r2330G160 r2330G161
private theorem r2330S2592N32 : Budget r2330Packed 2330 r2330Den 2592 32 36 := @join r2330Packed 2330 r2330Den 2592 16 16 19 17 r2330G162 r2330G163
private theorem r2330S2624N32 : Budget r2330Packed 2330 r2330Den 2624 32 81 := @join r2330Packed 2330 r2330Den 2624 16 16 27 54 r2330G164 r2330G165
private theorem r2330S2656N32 : Budget r2330Packed 2330 r2330Den 2656 32 56 := @join r2330Packed 2330 r2330Den 2656 16 16 36 20 r2330G166 r2330G167
private theorem r2330S2688N20 : Budget r2330Packed 2330 r2330Den 2688 20 2 := @join r2330Packed 2330 r2330Den 2688 16 4 2 0 r2330G168 r2330G169
private theorem r2330S2304N64 : Budget r2330Packed 2330 r2330Den 2304 64 131 := @join r2330Packed 2330 r2330Den 2304 32 32 86 45 r2330S2304N32 r2330S2336N32
private theorem r2330S2368N64 : Budget r2330Packed 2330 r2330Den 2368 64 43 := @join r2330Packed 2330 r2330Den 2368 32 32 27 16 r2330S2368N32 r2330S2400N32
private theorem r2330S2432N64 : Budget r2330Packed 2330 r2330Den 2432 64 23 := @join r2330Packed 2330 r2330Den 2432 32 32 16 7 r2330S2432N32 r2330S2464N32
private theorem r2330S2496N64 : Budget r2330Packed 2330 r2330Den 2496 64 31 := @join r2330Packed 2330 r2330Den 2496 32 32 12 19 r2330S2496N32 r2330S2528N32
private theorem r2330S2560N64 : Budget r2330Packed 2330 r2330Den 2560 64 71 := @join r2330Packed 2330 r2330Den 2560 32 32 35 36 r2330S2560N32 r2330S2592N32
private theorem r2330S2624N64 : Budget r2330Packed 2330 r2330Den 2624 64 137 := @join r2330Packed 2330 r2330Den 2624 32 32 81 56 r2330S2624N32 r2330S2656N32
private theorem r2330S2304N128 : Budget r2330Packed 2330 r2330Den 2304 128 174 := @join r2330Packed 2330 r2330Den 2304 64 64 131 43 r2330S2304N64 r2330S2368N64
private theorem r2330S2432N128 : Budget r2330Packed 2330 r2330Den 2432 128 54 := @join r2330Packed 2330 r2330Den 2432 64 64 23 31 r2330S2432N64 r2330S2496N64
private theorem r2330S2560N128 : Budget r2330Packed 2330 r2330Den 2560 128 208 := @join r2330Packed 2330 r2330Den 2560 64 64 71 137 r2330S2560N64 r2330S2624N64
private theorem r2330S2304N256 : Budget r2330Packed 2330 r2330Den 2304 256 228 := @join r2330Packed 2330 r2330Den 2304 128 128 174 54 r2330S2304N128 r2330S2432N128
private theorem r2330S2560N148 : Budget r2330Packed 2330 r2330Den 2560 148 210 := @join r2330Packed 2330 r2330Den 2560 128 20 208 2 r2330S2560N128 r2330S2688N20
private theorem r2330S2304N404 : Budget r2330Packed 2330 r2330Den 2304 404 438 := @join r2330Packed 2330 r2330Den 2304 256 148 228 210 r2330S2304N256 r2330S2560N148
theorem r2330Part3 : Budget r2330Packed 2330 r2330Den 2304 404 438 := r2330S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
