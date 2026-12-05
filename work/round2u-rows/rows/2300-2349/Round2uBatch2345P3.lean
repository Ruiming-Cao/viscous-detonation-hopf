import Round2uBatch2345Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2345G144 : Budget r2345Packed 2345 r2345Den 2304 16 1 := by decide +kernel
private theorem r2345G145 : Budget r2345Packed 2345 r2345Den 2320 16 3 := by decide +kernel
private theorem r2345G146 : Budget r2345Packed 2345 r2345Den 2336 16 30 := by decide +kernel
private theorem r2345G147 : Budget r2345Packed 2345 r2345Den 2352 16 14 := by decide +kernel
private theorem r2345G148 : Budget r2345Packed 2345 r2345Den 2368 16 17 := by decide +kernel
private theorem r2345G149 : Budget r2345Packed 2345 r2345Den 2384 16 7 := by decide +kernel
private theorem r2345G150 : Budget r2345Packed 2345 r2345Den 2400 16 8 := by decide +kernel
private theorem r2345G151 : Budget r2345Packed 2345 r2345Den 2416 16 6 := by decide +kernel
private theorem r2345G152 : Budget r2345Packed 2345 r2345Den 2432 16 8 := by decide +kernel
private theorem r2345G153 : Budget r2345Packed 2345 r2345Den 2448 16 6 := by decide +kernel
private theorem r2345G154 : Budget r2345Packed 2345 r2345Den 2464 16 3 := by decide +kernel
private theorem r2345G155 : Budget r2345Packed 2345 r2345Den 2480 16 3 := by decide +kernel
private theorem r2345G156 : Budget r2345Packed 2345 r2345Den 2496 16 5 := by decide +kernel
private theorem r2345G157 : Budget r2345Packed 2345 r2345Den 2512 16 5 := by decide +kernel
private theorem r2345G158 : Budget r2345Packed 2345 r2345Den 2528 16 8 := by decide +kernel
private theorem r2345G159 : Budget r2345Packed 2345 r2345Den 2544 16 12 := by decide +kernel
private theorem r2345G160 : Budget r2345Packed 2345 r2345Den 2560 16 8 := by decide +kernel
private theorem r2345G161 : Budget r2345Packed 2345 r2345Den 2576 16 9 := by decide +kernel
private theorem r2345G162 : Budget r2345Packed 2345 r2345Den 2592 16 25 := by decide +kernel
private theorem r2345G163 : Budget r2345Packed 2345 r2345Den 2608 16 35 := by decide +kernel
private theorem r2345G164 : Budget r2345Packed 2345 r2345Den 2624 16 28 := by decide +kernel
private theorem r2345G165 : Budget r2345Packed 2345 r2345Den 2640 16 43 := by decide +kernel
private theorem r2345G166 : Budget r2345Packed 2345 r2345Den 2656 16 37 := by decide +kernel
private theorem r2345G167 : Budget r2345Packed 2345 r2345Den 2672 16 46 := by decide +kernel
private theorem r2345G168 : Budget r2345Packed 2345 r2345Den 2688 16 2 := by decide +kernel
private theorem r2345G169 : Budget r2345Packed 2345 r2345Den 2704 4 0 := by decide +kernel
private theorem r2345S2304N32 : Budget r2345Packed 2345 r2345Den 2304 32 4 := @join r2345Packed 2345 r2345Den 2304 16 16 1 3 r2345G144 r2345G145
private theorem r2345S2336N32 : Budget r2345Packed 2345 r2345Den 2336 32 44 := @join r2345Packed 2345 r2345Den 2336 16 16 30 14 r2345G146 r2345G147
private theorem r2345S2368N32 : Budget r2345Packed 2345 r2345Den 2368 32 24 := @join r2345Packed 2345 r2345Den 2368 16 16 17 7 r2345G148 r2345G149
private theorem r2345S2400N32 : Budget r2345Packed 2345 r2345Den 2400 32 14 := @join r2345Packed 2345 r2345Den 2400 16 16 8 6 r2345G150 r2345G151
private theorem r2345S2432N32 : Budget r2345Packed 2345 r2345Den 2432 32 14 := @join r2345Packed 2345 r2345Den 2432 16 16 8 6 r2345G152 r2345G153
private theorem r2345S2464N32 : Budget r2345Packed 2345 r2345Den 2464 32 6 := @join r2345Packed 2345 r2345Den 2464 16 16 3 3 r2345G154 r2345G155
private theorem r2345S2496N32 : Budget r2345Packed 2345 r2345Den 2496 32 10 := @join r2345Packed 2345 r2345Den 2496 16 16 5 5 r2345G156 r2345G157
private theorem r2345S2528N32 : Budget r2345Packed 2345 r2345Den 2528 32 20 := @join r2345Packed 2345 r2345Den 2528 16 16 8 12 r2345G158 r2345G159
private theorem r2345S2560N32 : Budget r2345Packed 2345 r2345Den 2560 32 17 := @join r2345Packed 2345 r2345Den 2560 16 16 8 9 r2345G160 r2345G161
private theorem r2345S2592N32 : Budget r2345Packed 2345 r2345Den 2592 32 60 := @join r2345Packed 2345 r2345Den 2592 16 16 25 35 r2345G162 r2345G163
private theorem r2345S2624N32 : Budget r2345Packed 2345 r2345Den 2624 32 71 := @join r2345Packed 2345 r2345Den 2624 16 16 28 43 r2345G164 r2345G165
private theorem r2345S2656N32 : Budget r2345Packed 2345 r2345Den 2656 32 83 := @join r2345Packed 2345 r2345Den 2656 16 16 37 46 r2345G166 r2345G167
private theorem r2345S2688N20 : Budget r2345Packed 2345 r2345Den 2688 20 2 := @join r2345Packed 2345 r2345Den 2688 16 4 2 0 r2345G168 r2345G169
private theorem r2345S2304N64 : Budget r2345Packed 2345 r2345Den 2304 64 48 := @join r2345Packed 2345 r2345Den 2304 32 32 4 44 r2345S2304N32 r2345S2336N32
private theorem r2345S2368N64 : Budget r2345Packed 2345 r2345Den 2368 64 38 := @join r2345Packed 2345 r2345Den 2368 32 32 24 14 r2345S2368N32 r2345S2400N32
private theorem r2345S2432N64 : Budget r2345Packed 2345 r2345Den 2432 64 20 := @join r2345Packed 2345 r2345Den 2432 32 32 14 6 r2345S2432N32 r2345S2464N32
private theorem r2345S2496N64 : Budget r2345Packed 2345 r2345Den 2496 64 30 := @join r2345Packed 2345 r2345Den 2496 32 32 10 20 r2345S2496N32 r2345S2528N32
private theorem r2345S2560N64 : Budget r2345Packed 2345 r2345Den 2560 64 77 := @join r2345Packed 2345 r2345Den 2560 32 32 17 60 r2345S2560N32 r2345S2592N32
private theorem r2345S2624N64 : Budget r2345Packed 2345 r2345Den 2624 64 154 := @join r2345Packed 2345 r2345Den 2624 32 32 71 83 r2345S2624N32 r2345S2656N32
private theorem r2345S2304N128 : Budget r2345Packed 2345 r2345Den 2304 128 86 := @join r2345Packed 2345 r2345Den 2304 64 64 48 38 r2345S2304N64 r2345S2368N64
private theorem r2345S2432N128 : Budget r2345Packed 2345 r2345Den 2432 128 50 := @join r2345Packed 2345 r2345Den 2432 64 64 20 30 r2345S2432N64 r2345S2496N64
private theorem r2345S2560N128 : Budget r2345Packed 2345 r2345Den 2560 128 231 := @join r2345Packed 2345 r2345Den 2560 64 64 77 154 r2345S2560N64 r2345S2624N64
private theorem r2345S2304N256 : Budget r2345Packed 2345 r2345Den 2304 256 136 := @join r2345Packed 2345 r2345Den 2304 128 128 86 50 r2345S2304N128 r2345S2432N128
private theorem r2345S2560N148 : Budget r2345Packed 2345 r2345Den 2560 148 233 := @join r2345Packed 2345 r2345Den 2560 128 20 231 2 r2345S2560N128 r2345S2688N20
private theorem r2345S2304N404 : Budget r2345Packed 2345 r2345Den 2304 404 369 := @join r2345Packed 2345 r2345Den 2304 256 148 136 233 r2345S2304N256 r2345S2560N148
theorem r2345Part3 : Budget r2345Packed 2345 r2345Den 2304 404 369 := r2345S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
