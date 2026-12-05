import Round2uBatch2333Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2333G144 : Budget r2333Packed 2333 r2333Den 2304 16 3 := by decide +kernel
private theorem r2333G145 : Budget r2333Packed 2333 r2333Den 2320 16 21 := by decide +kernel
private theorem r2333G146 : Budget r2333Packed 2333 r2333Den 2336 16 32 := by decide +kernel
private theorem r2333G147 : Budget r2333Packed 2333 r2333Den 2352 16 12 := by decide +kernel
private theorem r2333G148 : Budget r2333Packed 2333 r2333Den 2368 16 12 := by decide +kernel
private theorem r2333G149 : Budget r2333Packed 2333 r2333Den 2384 16 7 := by decide +kernel
private theorem r2333G150 : Budget r2333Packed 2333 r2333Den 2400 16 6 := by decide +kernel
private theorem r2333G151 : Budget r2333Packed 2333 r2333Den 2416 16 5 := by decide +kernel
private theorem r2333G152 : Budget r2333Packed 2333 r2333Den 2432 16 5 := by decide +kernel
private theorem r2333G153 : Budget r2333Packed 2333 r2333Den 2448 16 4 := by decide +kernel
private theorem r2333G154 : Budget r2333Packed 2333 r2333Den 2464 16 3 := by decide +kernel
private theorem r2333G155 : Budget r2333Packed 2333 r2333Den 2480 16 4 := by decide +kernel
private theorem r2333G156 : Budget r2333Packed 2333 r2333Den 2496 16 4 := by decide +kernel
private theorem r2333G157 : Budget r2333Packed 2333 r2333Den 2512 16 4 := by decide +kernel
private theorem r2333G158 : Budget r2333Packed 2333 r2333Den 2528 16 4 := by decide +kernel
private theorem r2333G159 : Budget r2333Packed 2333 r2333Den 2544 16 7 := by decide +kernel
private theorem r2333G160 : Budget r2333Packed 2333 r2333Den 2560 16 10 := by decide +kernel
private theorem r2333G161 : Budget r2333Packed 2333 r2333Den 2576 16 15 := by decide +kernel
private theorem r2333G162 : Budget r2333Packed 2333 r2333Den 2592 16 17 := by decide +kernel
private theorem r2333G163 : Budget r2333Packed 2333 r2333Den 2608 16 18 := by decide +kernel
private theorem r2333G164 : Budget r2333Packed 2333 r2333Den 2624 16 18 := by decide +kernel
private theorem r2333G165 : Budget r2333Packed 2333 r2333Den 2640 16 27 := by decide +kernel
private theorem r2333G166 : Budget r2333Packed 2333 r2333Den 2656 16 32 := by decide +kernel
private theorem r2333G167 : Budget r2333Packed 2333 r2333Den 2672 16 40 := by decide +kernel
private theorem r2333G168 : Budget r2333Packed 2333 r2333Den 2688 16 2 := by decide +kernel
private theorem r2333G169 : Budget r2333Packed 2333 r2333Den 2704 4 0 := by decide +kernel
private theorem r2333S2304N32 : Budget r2333Packed 2333 r2333Den 2304 32 24 := @join r2333Packed 2333 r2333Den 2304 16 16 3 21 r2333G144 r2333G145
private theorem r2333S2336N32 : Budget r2333Packed 2333 r2333Den 2336 32 44 := @join r2333Packed 2333 r2333Den 2336 16 16 32 12 r2333G146 r2333G147
private theorem r2333S2368N32 : Budget r2333Packed 2333 r2333Den 2368 32 19 := @join r2333Packed 2333 r2333Den 2368 16 16 12 7 r2333G148 r2333G149
private theorem r2333S2400N32 : Budget r2333Packed 2333 r2333Den 2400 32 11 := @join r2333Packed 2333 r2333Den 2400 16 16 6 5 r2333G150 r2333G151
private theorem r2333S2432N32 : Budget r2333Packed 2333 r2333Den 2432 32 9 := @join r2333Packed 2333 r2333Den 2432 16 16 5 4 r2333G152 r2333G153
private theorem r2333S2464N32 : Budget r2333Packed 2333 r2333Den 2464 32 7 := @join r2333Packed 2333 r2333Den 2464 16 16 3 4 r2333G154 r2333G155
private theorem r2333S2496N32 : Budget r2333Packed 2333 r2333Den 2496 32 8 := @join r2333Packed 2333 r2333Den 2496 16 16 4 4 r2333G156 r2333G157
private theorem r2333S2528N32 : Budget r2333Packed 2333 r2333Den 2528 32 11 := @join r2333Packed 2333 r2333Den 2528 16 16 4 7 r2333G158 r2333G159
private theorem r2333S2560N32 : Budget r2333Packed 2333 r2333Den 2560 32 25 := @join r2333Packed 2333 r2333Den 2560 16 16 10 15 r2333G160 r2333G161
private theorem r2333S2592N32 : Budget r2333Packed 2333 r2333Den 2592 32 35 := @join r2333Packed 2333 r2333Den 2592 16 16 17 18 r2333G162 r2333G163
private theorem r2333S2624N32 : Budget r2333Packed 2333 r2333Den 2624 32 45 := @join r2333Packed 2333 r2333Den 2624 16 16 18 27 r2333G164 r2333G165
private theorem r2333S2656N32 : Budget r2333Packed 2333 r2333Den 2656 32 72 := @join r2333Packed 2333 r2333Den 2656 16 16 32 40 r2333G166 r2333G167
private theorem r2333S2688N20 : Budget r2333Packed 2333 r2333Den 2688 20 2 := @join r2333Packed 2333 r2333Den 2688 16 4 2 0 r2333G168 r2333G169
private theorem r2333S2304N64 : Budget r2333Packed 2333 r2333Den 2304 64 68 := @join r2333Packed 2333 r2333Den 2304 32 32 24 44 r2333S2304N32 r2333S2336N32
private theorem r2333S2368N64 : Budget r2333Packed 2333 r2333Den 2368 64 30 := @join r2333Packed 2333 r2333Den 2368 32 32 19 11 r2333S2368N32 r2333S2400N32
private theorem r2333S2432N64 : Budget r2333Packed 2333 r2333Den 2432 64 16 := @join r2333Packed 2333 r2333Den 2432 32 32 9 7 r2333S2432N32 r2333S2464N32
private theorem r2333S2496N64 : Budget r2333Packed 2333 r2333Den 2496 64 19 := @join r2333Packed 2333 r2333Den 2496 32 32 8 11 r2333S2496N32 r2333S2528N32
private theorem r2333S2560N64 : Budget r2333Packed 2333 r2333Den 2560 64 60 := @join r2333Packed 2333 r2333Den 2560 32 32 25 35 r2333S2560N32 r2333S2592N32
private theorem r2333S2624N64 : Budget r2333Packed 2333 r2333Den 2624 64 117 := @join r2333Packed 2333 r2333Den 2624 32 32 45 72 r2333S2624N32 r2333S2656N32
private theorem r2333S2304N128 : Budget r2333Packed 2333 r2333Den 2304 128 98 := @join r2333Packed 2333 r2333Den 2304 64 64 68 30 r2333S2304N64 r2333S2368N64
private theorem r2333S2432N128 : Budget r2333Packed 2333 r2333Den 2432 128 35 := @join r2333Packed 2333 r2333Den 2432 64 64 16 19 r2333S2432N64 r2333S2496N64
private theorem r2333S2560N128 : Budget r2333Packed 2333 r2333Den 2560 128 177 := @join r2333Packed 2333 r2333Den 2560 64 64 60 117 r2333S2560N64 r2333S2624N64
private theorem r2333S2304N256 : Budget r2333Packed 2333 r2333Den 2304 256 133 := @join r2333Packed 2333 r2333Den 2304 128 128 98 35 r2333S2304N128 r2333S2432N128
private theorem r2333S2560N148 : Budget r2333Packed 2333 r2333Den 2560 148 179 := @join r2333Packed 2333 r2333Den 2560 128 20 177 2 r2333S2560N128 r2333S2688N20
private theorem r2333S2304N404 : Budget r2333Packed 2333 r2333Den 2304 404 312 := @join r2333Packed 2333 r2333Den 2304 256 148 133 179 r2333S2304N256 r2333S2560N148
theorem r2333Part3 : Budget r2333Packed 2333 r2333Den 2304 404 312 := r2333S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
