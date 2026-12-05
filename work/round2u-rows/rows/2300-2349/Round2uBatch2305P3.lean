import Round2uBatch2305Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2305G144 : Budget r2305Packed 2305 r2305Den 2304 16 33 := by decide +kernel
private theorem r2305G145 : Budget r2305Packed 2305 r2305Den 2320 16 19 := by decide +kernel
private theorem r2305G146 : Budget r2305Packed 2305 r2305Den 2336 16 10 := by decide +kernel
private theorem r2305G147 : Budget r2305Packed 2305 r2305Den 2352 16 5 := by decide +kernel
private theorem r2305G148 : Budget r2305Packed 2305 r2305Den 2368 16 5 := by decide +kernel
private theorem r2305G149 : Budget r2305Packed 2305 r2305Den 2384 16 3 := by decide +kernel
private theorem r2305G150 : Budget r2305Packed 2305 r2305Den 2400 16 3 := by decide +kernel
private theorem r2305G151 : Budget r2305Packed 2305 r2305Den 2416 16 2 := by decide +kernel
private theorem r2305G152 : Budget r2305Packed 2305 r2305Den 2432 16 2 := by decide +kernel
private theorem r2305G153 : Budget r2305Packed 2305 r2305Den 2448 16 3 := by decide +kernel
private theorem r2305G154 : Budget r2305Packed 2305 r2305Den 2464 16 2 := by decide +kernel
private theorem r2305G155 : Budget r2305Packed 2305 r2305Den 2480 16 2 := by decide +kernel
private theorem r2305G156 : Budget r2305Packed 2305 r2305Den 2496 16 2 := by decide +kernel
private theorem r2305G157 : Budget r2305Packed 2305 r2305Den 2512 16 3 := by decide +kernel
private theorem r2305G158 : Budget r2305Packed 2305 r2305Den 2528 16 3 := by decide +kernel
private theorem r2305G159 : Budget r2305Packed 2305 r2305Den 2544 16 4 := by decide +kernel
private theorem r2305G160 : Budget r2305Packed 2305 r2305Den 2560 16 4 := by decide +kernel
private theorem r2305G161 : Budget r2305Packed 2305 r2305Den 2576 16 5 := by decide +kernel
private theorem r2305G162 : Budget r2305Packed 2305 r2305Den 2592 16 8 := by decide +kernel
private theorem r2305G163 : Budget r2305Packed 2305 r2305Den 2608 16 6 := by decide +kernel
private theorem r2305G164 : Budget r2305Packed 2305 r2305Den 2624 16 8 := by decide +kernel
private theorem r2305G165 : Budget r2305Packed 2305 r2305Den 2640 16 11 := by decide +kernel
private theorem r2305G166 : Budget r2305Packed 2305 r2305Den 2656 16 25 := by decide +kernel
private theorem r2305G167 : Budget r2305Packed 2305 r2305Den 2672 16 8 := by decide +kernel
private theorem r2305G168 : Budget r2305Packed 2305 r2305Den 2688 16 1 := by decide +kernel
private theorem r2305G169 : Budget r2305Packed 2305 r2305Den 2704 4 0 := by decide +kernel
private theorem r2305S2304N32 : Budget r2305Packed 2305 r2305Den 2304 32 52 := @join r2305Packed 2305 r2305Den 2304 16 16 33 19 r2305G144 r2305G145
private theorem r2305S2336N32 : Budget r2305Packed 2305 r2305Den 2336 32 15 := @join r2305Packed 2305 r2305Den 2336 16 16 10 5 r2305G146 r2305G147
private theorem r2305S2368N32 : Budget r2305Packed 2305 r2305Den 2368 32 8 := @join r2305Packed 2305 r2305Den 2368 16 16 5 3 r2305G148 r2305G149
private theorem r2305S2400N32 : Budget r2305Packed 2305 r2305Den 2400 32 5 := @join r2305Packed 2305 r2305Den 2400 16 16 3 2 r2305G150 r2305G151
private theorem r2305S2432N32 : Budget r2305Packed 2305 r2305Den 2432 32 5 := @join r2305Packed 2305 r2305Den 2432 16 16 2 3 r2305G152 r2305G153
private theorem r2305S2464N32 : Budget r2305Packed 2305 r2305Den 2464 32 4 := @join r2305Packed 2305 r2305Den 2464 16 16 2 2 r2305G154 r2305G155
private theorem r2305S2496N32 : Budget r2305Packed 2305 r2305Den 2496 32 5 := @join r2305Packed 2305 r2305Den 2496 16 16 2 3 r2305G156 r2305G157
private theorem r2305S2528N32 : Budget r2305Packed 2305 r2305Den 2528 32 7 := @join r2305Packed 2305 r2305Den 2528 16 16 3 4 r2305G158 r2305G159
private theorem r2305S2560N32 : Budget r2305Packed 2305 r2305Den 2560 32 9 := @join r2305Packed 2305 r2305Den 2560 16 16 4 5 r2305G160 r2305G161
private theorem r2305S2592N32 : Budget r2305Packed 2305 r2305Den 2592 32 14 := @join r2305Packed 2305 r2305Den 2592 16 16 8 6 r2305G162 r2305G163
private theorem r2305S2624N32 : Budget r2305Packed 2305 r2305Den 2624 32 19 := @join r2305Packed 2305 r2305Den 2624 16 16 8 11 r2305G164 r2305G165
private theorem r2305S2656N32 : Budget r2305Packed 2305 r2305Den 2656 32 33 := @join r2305Packed 2305 r2305Den 2656 16 16 25 8 r2305G166 r2305G167
private theorem r2305S2688N20 : Budget r2305Packed 2305 r2305Den 2688 20 1 := @join r2305Packed 2305 r2305Den 2688 16 4 1 0 r2305G168 r2305G169
private theorem r2305S2304N64 : Budget r2305Packed 2305 r2305Den 2304 64 67 := @join r2305Packed 2305 r2305Den 2304 32 32 52 15 r2305S2304N32 r2305S2336N32
private theorem r2305S2368N64 : Budget r2305Packed 2305 r2305Den 2368 64 13 := @join r2305Packed 2305 r2305Den 2368 32 32 8 5 r2305S2368N32 r2305S2400N32
private theorem r2305S2432N64 : Budget r2305Packed 2305 r2305Den 2432 64 9 := @join r2305Packed 2305 r2305Den 2432 32 32 5 4 r2305S2432N32 r2305S2464N32
private theorem r2305S2496N64 : Budget r2305Packed 2305 r2305Den 2496 64 12 := @join r2305Packed 2305 r2305Den 2496 32 32 5 7 r2305S2496N32 r2305S2528N32
private theorem r2305S2560N64 : Budget r2305Packed 2305 r2305Den 2560 64 23 := @join r2305Packed 2305 r2305Den 2560 32 32 9 14 r2305S2560N32 r2305S2592N32
private theorem r2305S2624N64 : Budget r2305Packed 2305 r2305Den 2624 64 52 := @join r2305Packed 2305 r2305Den 2624 32 32 19 33 r2305S2624N32 r2305S2656N32
private theorem r2305S2304N128 : Budget r2305Packed 2305 r2305Den 2304 128 80 := @join r2305Packed 2305 r2305Den 2304 64 64 67 13 r2305S2304N64 r2305S2368N64
private theorem r2305S2432N128 : Budget r2305Packed 2305 r2305Den 2432 128 21 := @join r2305Packed 2305 r2305Den 2432 64 64 9 12 r2305S2432N64 r2305S2496N64
private theorem r2305S2560N128 : Budget r2305Packed 2305 r2305Den 2560 128 75 := @join r2305Packed 2305 r2305Den 2560 64 64 23 52 r2305S2560N64 r2305S2624N64
private theorem r2305S2304N256 : Budget r2305Packed 2305 r2305Den 2304 256 101 := @join r2305Packed 2305 r2305Den 2304 128 128 80 21 r2305S2304N128 r2305S2432N128
private theorem r2305S2560N148 : Budget r2305Packed 2305 r2305Den 2560 148 76 := @join r2305Packed 2305 r2305Den 2560 128 20 75 1 r2305S2560N128 r2305S2688N20
private theorem r2305S2304N404 : Budget r2305Packed 2305 r2305Den 2304 404 177 := @join r2305Packed 2305 r2305Den 2304 256 148 101 76 r2305S2304N256 r2305S2560N148
theorem r2305Part3 : Budget r2305Packed 2305 r2305Den 2304 404 177 := r2305S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
