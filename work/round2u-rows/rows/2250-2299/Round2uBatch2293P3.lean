import Round2uBatch2293Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2293G144 : Budget r2293Packed 2293 r2293Den 2304 16 18 := by decide +kernel
private theorem r2293G145 : Budget r2293Packed 2293 r2293Den 2320 16 8 := by decide +kernel
private theorem r2293G146 : Budget r2293Packed 2293 r2293Den 2336 16 14 := by decide +kernel
private theorem r2293G147 : Budget r2293Packed 2293 r2293Den 2352 16 5 := by decide +kernel
private theorem r2293G148 : Budget r2293Packed 2293 r2293Den 2368 16 5 := by decide +kernel
private theorem r2293G149 : Budget r2293Packed 2293 r2293Den 2384 16 3 := by decide +kernel
private theorem r2293G150 : Budget r2293Packed 2293 r2293Den 2400 16 3 := by decide +kernel
private theorem r2293G151 : Budget r2293Packed 2293 r2293Den 2416 16 2 := by decide +kernel
private theorem r2293G152 : Budget r2293Packed 2293 r2293Den 2432 16 2 := by decide +kernel
private theorem r2293G153 : Budget r2293Packed 2293 r2293Den 2448 16 2 := by decide +kernel
private theorem r2293G154 : Budget r2293Packed 2293 r2293Den 2464 16 2 := by decide +kernel
private theorem r2293G155 : Budget r2293Packed 2293 r2293Den 2480 16 2 := by decide +kernel
private theorem r2293G156 : Budget r2293Packed 2293 r2293Den 2496 16 2 := by decide +kernel
private theorem r2293G157 : Budget r2293Packed 2293 r2293Den 2512 16 2 := by decide +kernel
private theorem r2293G158 : Budget r2293Packed 2293 r2293Den 2528 16 3 := by decide +kernel
private theorem r2293G159 : Budget r2293Packed 2293 r2293Den 2544 16 3 := by decide +kernel
private theorem r2293G160 : Budget r2293Packed 2293 r2293Den 2560 16 4 := by decide +kernel
private theorem r2293G161 : Budget r2293Packed 2293 r2293Den 2576 16 5 := by decide +kernel
private theorem r2293G162 : Budget r2293Packed 2293 r2293Den 2592 16 5 := by decide +kernel
private theorem r2293G163 : Budget r2293Packed 2293 r2293Den 2608 16 8 := by decide +kernel
private theorem r2293G164 : Budget r2293Packed 2293 r2293Den 2624 16 4 := by decide +kernel
private theorem r2293G165 : Budget r2293Packed 2293 r2293Den 2640 16 5 := by decide +kernel
private theorem r2293G166 : Budget r2293Packed 2293 r2293Den 2656 16 7 := by decide +kernel
private theorem r2293G167 : Budget r2293Packed 2293 r2293Den 2672 16 9 := by decide +kernel
private theorem r2293G168 : Budget r2293Packed 2293 r2293Den 2688 16 1 := by decide +kernel
private theorem r2293G169 : Budget r2293Packed 2293 r2293Den 2704 4 0 := by decide +kernel
private theorem r2293S2304N32 : Budget r2293Packed 2293 r2293Den 2304 32 26 := @join r2293Packed 2293 r2293Den 2304 16 16 18 8 r2293G144 r2293G145
private theorem r2293S2336N32 : Budget r2293Packed 2293 r2293Den 2336 32 19 := @join r2293Packed 2293 r2293Den 2336 16 16 14 5 r2293G146 r2293G147
private theorem r2293S2368N32 : Budget r2293Packed 2293 r2293Den 2368 32 8 := @join r2293Packed 2293 r2293Den 2368 16 16 5 3 r2293G148 r2293G149
private theorem r2293S2400N32 : Budget r2293Packed 2293 r2293Den 2400 32 5 := @join r2293Packed 2293 r2293Den 2400 16 16 3 2 r2293G150 r2293G151
private theorem r2293S2432N32 : Budget r2293Packed 2293 r2293Den 2432 32 4 := @join r2293Packed 2293 r2293Den 2432 16 16 2 2 r2293G152 r2293G153
private theorem r2293S2464N32 : Budget r2293Packed 2293 r2293Den 2464 32 4 := @join r2293Packed 2293 r2293Den 2464 16 16 2 2 r2293G154 r2293G155
private theorem r2293S2496N32 : Budget r2293Packed 2293 r2293Den 2496 32 4 := @join r2293Packed 2293 r2293Den 2496 16 16 2 2 r2293G156 r2293G157
private theorem r2293S2528N32 : Budget r2293Packed 2293 r2293Den 2528 32 6 := @join r2293Packed 2293 r2293Den 2528 16 16 3 3 r2293G158 r2293G159
private theorem r2293S2560N32 : Budget r2293Packed 2293 r2293Den 2560 32 9 := @join r2293Packed 2293 r2293Den 2560 16 16 4 5 r2293G160 r2293G161
private theorem r2293S2592N32 : Budget r2293Packed 2293 r2293Den 2592 32 13 := @join r2293Packed 2293 r2293Den 2592 16 16 5 8 r2293G162 r2293G163
private theorem r2293S2624N32 : Budget r2293Packed 2293 r2293Den 2624 32 9 := @join r2293Packed 2293 r2293Den 2624 16 16 4 5 r2293G164 r2293G165
private theorem r2293S2656N32 : Budget r2293Packed 2293 r2293Den 2656 32 16 := @join r2293Packed 2293 r2293Den 2656 16 16 7 9 r2293G166 r2293G167
private theorem r2293S2688N20 : Budget r2293Packed 2293 r2293Den 2688 20 1 := @join r2293Packed 2293 r2293Den 2688 16 4 1 0 r2293G168 r2293G169
private theorem r2293S2304N64 : Budget r2293Packed 2293 r2293Den 2304 64 45 := @join r2293Packed 2293 r2293Den 2304 32 32 26 19 r2293S2304N32 r2293S2336N32
private theorem r2293S2368N64 : Budget r2293Packed 2293 r2293Den 2368 64 13 := @join r2293Packed 2293 r2293Den 2368 32 32 8 5 r2293S2368N32 r2293S2400N32
private theorem r2293S2432N64 : Budget r2293Packed 2293 r2293Den 2432 64 8 := @join r2293Packed 2293 r2293Den 2432 32 32 4 4 r2293S2432N32 r2293S2464N32
private theorem r2293S2496N64 : Budget r2293Packed 2293 r2293Den 2496 64 10 := @join r2293Packed 2293 r2293Den 2496 32 32 4 6 r2293S2496N32 r2293S2528N32
private theorem r2293S2560N64 : Budget r2293Packed 2293 r2293Den 2560 64 22 := @join r2293Packed 2293 r2293Den 2560 32 32 9 13 r2293S2560N32 r2293S2592N32
private theorem r2293S2624N64 : Budget r2293Packed 2293 r2293Den 2624 64 25 := @join r2293Packed 2293 r2293Den 2624 32 32 9 16 r2293S2624N32 r2293S2656N32
private theorem r2293S2304N128 : Budget r2293Packed 2293 r2293Den 2304 128 58 := @join r2293Packed 2293 r2293Den 2304 64 64 45 13 r2293S2304N64 r2293S2368N64
private theorem r2293S2432N128 : Budget r2293Packed 2293 r2293Den 2432 128 18 := @join r2293Packed 2293 r2293Den 2432 64 64 8 10 r2293S2432N64 r2293S2496N64
private theorem r2293S2560N128 : Budget r2293Packed 2293 r2293Den 2560 128 47 := @join r2293Packed 2293 r2293Den 2560 64 64 22 25 r2293S2560N64 r2293S2624N64
private theorem r2293S2304N256 : Budget r2293Packed 2293 r2293Den 2304 256 76 := @join r2293Packed 2293 r2293Den 2304 128 128 58 18 r2293S2304N128 r2293S2432N128
private theorem r2293S2560N148 : Budget r2293Packed 2293 r2293Den 2560 148 48 := @join r2293Packed 2293 r2293Den 2560 128 20 47 1 r2293S2560N128 r2293S2688N20
private theorem r2293S2304N404 : Budget r2293Packed 2293 r2293Den 2304 404 124 := @join r2293Packed 2293 r2293Den 2304 256 148 76 48 r2293S2304N256 r2293S2560N148
theorem r2293Part3 : Budget r2293Packed 2293 r2293Den 2304 404 124 := r2293S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
