import Round2uBatch2299Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2299G144 : Budget r2299Packed 2299 r2299Den 2304 16 10 := by decide +kernel
private theorem r2299G145 : Budget r2299Packed 2299 r2299Den 2320 16 8 := by decide +kernel
private theorem r2299G146 : Budget r2299Packed 2299 r2299Den 2336 16 5 := by decide +kernel
private theorem r2299G147 : Budget r2299Packed 2299 r2299Den 2352 16 5 := by decide +kernel
private theorem r2299G148 : Budget r2299Packed 2299 r2299Den 2368 16 2 := by decide +kernel
private theorem r2299G149 : Budget r2299Packed 2299 r2299Den 2384 16 2 := by decide +kernel
private theorem r2299G150 : Budget r2299Packed 2299 r2299Den 2400 16 1 := by decide +kernel
private theorem r2299G151 : Budget r2299Packed 2299 r2299Den 2416 16 2 := by decide +kernel
private theorem r2299G152 : Budget r2299Packed 2299 r2299Den 2432 16 1 := by decide +kernel
private theorem r2299G153 : Budget r2299Packed 2299 r2299Den 2448 16 1 := by decide +kernel
private theorem r2299G154 : Budget r2299Packed 2299 r2299Den 2464 16 1 := by decide +kernel
private theorem r2299G155 : Budget r2299Packed 2299 r2299Den 2480 16 1 := by decide +kernel
private theorem r2299G156 : Budget r2299Packed 2299 r2299Den 2496 16 1 := by decide +kernel
private theorem r2299G157 : Budget r2299Packed 2299 r2299Den 2512 16 2 := by decide +kernel
private theorem r2299G158 : Budget r2299Packed 2299 r2299Den 2528 16 1 := by decide +kernel
private theorem r2299G159 : Budget r2299Packed 2299 r2299Den 2544 16 2 := by decide +kernel
private theorem r2299G160 : Budget r2299Packed 2299 r2299Den 2560 16 2 := by decide +kernel
private theorem r2299G161 : Budget r2299Packed 2299 r2299Den 2576 16 2 := by decide +kernel
private theorem r2299G162 : Budget r2299Packed 2299 r2299Den 2592 16 4 := by decide +kernel
private theorem r2299G163 : Budget r2299Packed 2299 r2299Den 2608 16 4 := by decide +kernel
private theorem r2299G164 : Budget r2299Packed 2299 r2299Den 2624 16 5 := by decide +kernel
private theorem r2299G165 : Budget r2299Packed 2299 r2299Den 2640 16 8 := by decide +kernel
private theorem r2299G166 : Budget r2299Packed 2299 r2299Den 2656 16 9 := by decide +kernel
private theorem r2299G167 : Budget r2299Packed 2299 r2299Den 2672 16 5 := by decide +kernel
private theorem r2299G168 : Budget r2299Packed 2299 r2299Den 2688 16 1 := by decide +kernel
private theorem r2299G169 : Budget r2299Packed 2299 r2299Den 2704 4 0 := by decide +kernel
private theorem r2299S2304N32 : Budget r2299Packed 2299 r2299Den 2304 32 18 := @join r2299Packed 2299 r2299Den 2304 16 16 10 8 r2299G144 r2299G145
private theorem r2299S2336N32 : Budget r2299Packed 2299 r2299Den 2336 32 10 := @join r2299Packed 2299 r2299Den 2336 16 16 5 5 r2299G146 r2299G147
private theorem r2299S2368N32 : Budget r2299Packed 2299 r2299Den 2368 32 4 := @join r2299Packed 2299 r2299Den 2368 16 16 2 2 r2299G148 r2299G149
private theorem r2299S2400N32 : Budget r2299Packed 2299 r2299Den 2400 32 3 := @join r2299Packed 2299 r2299Den 2400 16 16 1 2 r2299G150 r2299G151
private theorem r2299S2432N32 : Budget r2299Packed 2299 r2299Den 2432 32 2 := @join r2299Packed 2299 r2299Den 2432 16 16 1 1 r2299G152 r2299G153
private theorem r2299S2464N32 : Budget r2299Packed 2299 r2299Den 2464 32 2 := @join r2299Packed 2299 r2299Den 2464 16 16 1 1 r2299G154 r2299G155
private theorem r2299S2496N32 : Budget r2299Packed 2299 r2299Den 2496 32 3 := @join r2299Packed 2299 r2299Den 2496 16 16 1 2 r2299G156 r2299G157
private theorem r2299S2528N32 : Budget r2299Packed 2299 r2299Den 2528 32 3 := @join r2299Packed 2299 r2299Den 2528 16 16 1 2 r2299G158 r2299G159
private theorem r2299S2560N32 : Budget r2299Packed 2299 r2299Den 2560 32 4 := @join r2299Packed 2299 r2299Den 2560 16 16 2 2 r2299G160 r2299G161
private theorem r2299S2592N32 : Budget r2299Packed 2299 r2299Den 2592 32 8 := @join r2299Packed 2299 r2299Den 2592 16 16 4 4 r2299G162 r2299G163
private theorem r2299S2624N32 : Budget r2299Packed 2299 r2299Den 2624 32 13 := @join r2299Packed 2299 r2299Den 2624 16 16 5 8 r2299G164 r2299G165
private theorem r2299S2656N32 : Budget r2299Packed 2299 r2299Den 2656 32 14 := @join r2299Packed 2299 r2299Den 2656 16 16 9 5 r2299G166 r2299G167
private theorem r2299S2688N20 : Budget r2299Packed 2299 r2299Den 2688 20 1 := @join r2299Packed 2299 r2299Den 2688 16 4 1 0 r2299G168 r2299G169
private theorem r2299S2304N64 : Budget r2299Packed 2299 r2299Den 2304 64 28 := @join r2299Packed 2299 r2299Den 2304 32 32 18 10 r2299S2304N32 r2299S2336N32
private theorem r2299S2368N64 : Budget r2299Packed 2299 r2299Den 2368 64 7 := @join r2299Packed 2299 r2299Den 2368 32 32 4 3 r2299S2368N32 r2299S2400N32
private theorem r2299S2432N64 : Budget r2299Packed 2299 r2299Den 2432 64 4 := @join r2299Packed 2299 r2299Den 2432 32 32 2 2 r2299S2432N32 r2299S2464N32
private theorem r2299S2496N64 : Budget r2299Packed 2299 r2299Den 2496 64 6 := @join r2299Packed 2299 r2299Den 2496 32 32 3 3 r2299S2496N32 r2299S2528N32
private theorem r2299S2560N64 : Budget r2299Packed 2299 r2299Den 2560 64 12 := @join r2299Packed 2299 r2299Den 2560 32 32 4 8 r2299S2560N32 r2299S2592N32
private theorem r2299S2624N64 : Budget r2299Packed 2299 r2299Den 2624 64 27 := @join r2299Packed 2299 r2299Den 2624 32 32 13 14 r2299S2624N32 r2299S2656N32
private theorem r2299S2304N128 : Budget r2299Packed 2299 r2299Den 2304 128 35 := @join r2299Packed 2299 r2299Den 2304 64 64 28 7 r2299S2304N64 r2299S2368N64
private theorem r2299S2432N128 : Budget r2299Packed 2299 r2299Den 2432 128 10 := @join r2299Packed 2299 r2299Den 2432 64 64 4 6 r2299S2432N64 r2299S2496N64
private theorem r2299S2560N128 : Budget r2299Packed 2299 r2299Den 2560 128 39 := @join r2299Packed 2299 r2299Den 2560 64 64 12 27 r2299S2560N64 r2299S2624N64
private theorem r2299S2304N256 : Budget r2299Packed 2299 r2299Den 2304 256 45 := @join r2299Packed 2299 r2299Den 2304 128 128 35 10 r2299S2304N128 r2299S2432N128
private theorem r2299S2560N148 : Budget r2299Packed 2299 r2299Den 2560 148 40 := @join r2299Packed 2299 r2299Den 2560 128 20 39 1 r2299S2560N128 r2299S2688N20
private theorem r2299S2304N404 : Budget r2299Packed 2299 r2299Den 2304 404 85 := @join r2299Packed 2299 r2299Den 2304 256 148 45 40 r2299S2304N256 r2299S2560N148
theorem r2299Part3 : Budget r2299Packed 2299 r2299Den 2304 404 85 := r2299S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
