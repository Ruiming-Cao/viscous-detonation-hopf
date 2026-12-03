import Round2uBatch0614Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0614G144 : Budget r0614Packed 614 r0614Den 2304 16 1 := by decide +kernel
private theorem r0614G145 : Budget r0614Packed 614 r0614Den 2320 16 1 := by decide +kernel
private theorem r0614G146 : Budget r0614Packed 614 r0614Den 2336 16 1 := by decide +kernel
private theorem r0614G147 : Budget r0614Packed 614 r0614Den 2352 16 1 := by decide +kernel
private theorem r0614G148 : Budget r0614Packed 614 r0614Den 2368 16 1 := by decide +kernel
private theorem r0614G149 : Budget r0614Packed 614 r0614Den 2384 16 1 := by decide +kernel
private theorem r0614G150 : Budget r0614Packed 614 r0614Den 2400 16 1 := by decide +kernel
private theorem r0614G151 : Budget r0614Packed 614 r0614Den 2416 16 1 := by decide +kernel
private theorem r0614G152 : Budget r0614Packed 614 r0614Den 2432 16 1 := by decide +kernel
private theorem r0614G153 : Budget r0614Packed 614 r0614Den 2448 16 1 := by decide +kernel
private theorem r0614G154 : Budget r0614Packed 614 r0614Den 2464 16 1 := by decide +kernel
private theorem r0614G155 : Budget r0614Packed 614 r0614Den 2480 16 1 := by decide +kernel
private theorem r0614G156 : Budget r0614Packed 614 r0614Den 2496 16 1 := by decide +kernel
private theorem r0614G157 : Budget r0614Packed 614 r0614Den 2512 16 1 := by decide +kernel
private theorem r0614G158 : Budget r0614Packed 614 r0614Den 2528 16 1 := by decide +kernel
private theorem r0614G159 : Budget r0614Packed 614 r0614Den 2544 16 1 := by decide +kernel
private theorem r0614G160 : Budget r0614Packed 614 r0614Den 2560 16 1 := by decide +kernel
private theorem r0614G161 : Budget r0614Packed 614 r0614Den 2576 16 1 := by decide +kernel
private theorem r0614G162 : Budget r0614Packed 614 r0614Den 2592 16 1 := by decide +kernel
private theorem r0614G163 : Budget r0614Packed 614 r0614Den 2608 16 1 := by decide +kernel
private theorem r0614G164 : Budget r0614Packed 614 r0614Den 2624 16 1 := by decide +kernel
private theorem r0614G165 : Budget r0614Packed 614 r0614Den 2640 16 1 := by decide +kernel
private theorem r0614G166 : Budget r0614Packed 614 r0614Den 2656 16 1 := by decide +kernel
private theorem r0614G167 : Budget r0614Packed 614 r0614Den 2672 16 1 := by decide +kernel
private theorem r0614G168 : Budget r0614Packed 614 r0614Den 2688 16 1 := by decide +kernel
private theorem r0614G169 : Budget r0614Packed 614 r0614Den 2704 4 0 := by decide +kernel
private theorem r0614S2304N32 : Budget r0614Packed 614 r0614Den 2304 32 2 := @join r0614Packed 614 r0614Den 2304 16 16 1 1 r0614G144 r0614G145
private theorem r0614S2336N32 : Budget r0614Packed 614 r0614Den 2336 32 2 := @join r0614Packed 614 r0614Den 2336 16 16 1 1 r0614G146 r0614G147
private theorem r0614S2368N32 : Budget r0614Packed 614 r0614Den 2368 32 2 := @join r0614Packed 614 r0614Den 2368 16 16 1 1 r0614G148 r0614G149
private theorem r0614S2400N32 : Budget r0614Packed 614 r0614Den 2400 32 2 := @join r0614Packed 614 r0614Den 2400 16 16 1 1 r0614G150 r0614G151
private theorem r0614S2432N32 : Budget r0614Packed 614 r0614Den 2432 32 2 := @join r0614Packed 614 r0614Den 2432 16 16 1 1 r0614G152 r0614G153
private theorem r0614S2464N32 : Budget r0614Packed 614 r0614Den 2464 32 2 := @join r0614Packed 614 r0614Den 2464 16 16 1 1 r0614G154 r0614G155
private theorem r0614S2496N32 : Budget r0614Packed 614 r0614Den 2496 32 2 := @join r0614Packed 614 r0614Den 2496 16 16 1 1 r0614G156 r0614G157
private theorem r0614S2528N32 : Budget r0614Packed 614 r0614Den 2528 32 2 := @join r0614Packed 614 r0614Den 2528 16 16 1 1 r0614G158 r0614G159
private theorem r0614S2560N32 : Budget r0614Packed 614 r0614Den 2560 32 2 := @join r0614Packed 614 r0614Den 2560 16 16 1 1 r0614G160 r0614G161
private theorem r0614S2592N32 : Budget r0614Packed 614 r0614Den 2592 32 2 := @join r0614Packed 614 r0614Den 2592 16 16 1 1 r0614G162 r0614G163
private theorem r0614S2624N32 : Budget r0614Packed 614 r0614Den 2624 32 2 := @join r0614Packed 614 r0614Den 2624 16 16 1 1 r0614G164 r0614G165
private theorem r0614S2656N32 : Budget r0614Packed 614 r0614Den 2656 32 2 := @join r0614Packed 614 r0614Den 2656 16 16 1 1 r0614G166 r0614G167
private theorem r0614S2688N20 : Budget r0614Packed 614 r0614Den 2688 20 1 := @join r0614Packed 614 r0614Den 2688 16 4 1 0 r0614G168 r0614G169
private theorem r0614S2304N64 : Budget r0614Packed 614 r0614Den 2304 64 4 := @join r0614Packed 614 r0614Den 2304 32 32 2 2 r0614S2304N32 r0614S2336N32
private theorem r0614S2368N64 : Budget r0614Packed 614 r0614Den 2368 64 4 := @join r0614Packed 614 r0614Den 2368 32 32 2 2 r0614S2368N32 r0614S2400N32
private theorem r0614S2432N64 : Budget r0614Packed 614 r0614Den 2432 64 4 := @join r0614Packed 614 r0614Den 2432 32 32 2 2 r0614S2432N32 r0614S2464N32
private theorem r0614S2496N64 : Budget r0614Packed 614 r0614Den 2496 64 4 := @join r0614Packed 614 r0614Den 2496 32 32 2 2 r0614S2496N32 r0614S2528N32
private theorem r0614S2560N64 : Budget r0614Packed 614 r0614Den 2560 64 4 := @join r0614Packed 614 r0614Den 2560 32 32 2 2 r0614S2560N32 r0614S2592N32
private theorem r0614S2624N64 : Budget r0614Packed 614 r0614Den 2624 64 4 := @join r0614Packed 614 r0614Den 2624 32 32 2 2 r0614S2624N32 r0614S2656N32
private theorem r0614S2304N128 : Budget r0614Packed 614 r0614Den 2304 128 8 := @join r0614Packed 614 r0614Den 2304 64 64 4 4 r0614S2304N64 r0614S2368N64
private theorem r0614S2432N128 : Budget r0614Packed 614 r0614Den 2432 128 8 := @join r0614Packed 614 r0614Den 2432 64 64 4 4 r0614S2432N64 r0614S2496N64
private theorem r0614S2560N128 : Budget r0614Packed 614 r0614Den 2560 128 8 := @join r0614Packed 614 r0614Den 2560 64 64 4 4 r0614S2560N64 r0614S2624N64
private theorem r0614S2304N256 : Budget r0614Packed 614 r0614Den 2304 256 16 := @join r0614Packed 614 r0614Den 2304 128 128 8 8 r0614S2304N128 r0614S2432N128
private theorem r0614S2560N148 : Budget r0614Packed 614 r0614Den 2560 148 9 := @join r0614Packed 614 r0614Den 2560 128 20 8 1 r0614S2560N128 r0614S2688N20
private theorem r0614S2304N404 : Budget r0614Packed 614 r0614Den 2304 404 25 := @join r0614Packed 614 r0614Den 2304 256 148 16 9 r0614S2304N256 r0614S2560N148
theorem r0614Part3 : Budget r0614Packed 614 r0614Den 2304 404 25 := r0614S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
