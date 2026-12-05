import Round2uBatch0795Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0795G144 : Budget r0795Packed 795 r0795Den 2304 16 1 := by decide +kernel
private theorem r0795G145 : Budget r0795Packed 795 r0795Den 2320 16 1 := by decide +kernel
private theorem r0795G146 : Budget r0795Packed 795 r0795Den 2336 16 1 := by decide +kernel
private theorem r0795G147 : Budget r0795Packed 795 r0795Den 2352 16 1 := by decide +kernel
private theorem r0795G148 : Budget r0795Packed 795 r0795Den 2368 16 1 := by decide +kernel
private theorem r0795G149 : Budget r0795Packed 795 r0795Den 2384 16 1 := by decide +kernel
private theorem r0795G150 : Budget r0795Packed 795 r0795Den 2400 16 1 := by decide +kernel
private theorem r0795G151 : Budget r0795Packed 795 r0795Den 2416 16 1 := by decide +kernel
private theorem r0795G152 : Budget r0795Packed 795 r0795Den 2432 16 1 := by decide +kernel
private theorem r0795G153 : Budget r0795Packed 795 r0795Den 2448 16 1 := by decide +kernel
private theorem r0795G154 : Budget r0795Packed 795 r0795Den 2464 16 1 := by decide +kernel
private theorem r0795G155 : Budget r0795Packed 795 r0795Den 2480 16 1 := by decide +kernel
private theorem r0795G156 : Budget r0795Packed 795 r0795Den 2496 16 1 := by decide +kernel
private theorem r0795G157 : Budget r0795Packed 795 r0795Den 2512 16 1 := by decide +kernel
private theorem r0795G158 : Budget r0795Packed 795 r0795Den 2528 16 1 := by decide +kernel
private theorem r0795G159 : Budget r0795Packed 795 r0795Den 2544 16 1 := by decide +kernel
private theorem r0795G160 : Budget r0795Packed 795 r0795Den 2560 16 1 := by decide +kernel
private theorem r0795G161 : Budget r0795Packed 795 r0795Den 2576 16 1 := by decide +kernel
private theorem r0795G162 : Budget r0795Packed 795 r0795Den 2592 16 1 := by decide +kernel
private theorem r0795G163 : Budget r0795Packed 795 r0795Den 2608 16 1 := by decide +kernel
private theorem r0795G164 : Budget r0795Packed 795 r0795Den 2624 16 1 := by decide +kernel
private theorem r0795G165 : Budget r0795Packed 795 r0795Den 2640 16 1 := by decide +kernel
private theorem r0795G166 : Budget r0795Packed 795 r0795Den 2656 16 1 := by decide +kernel
private theorem r0795G167 : Budget r0795Packed 795 r0795Den 2672 16 1 := by decide +kernel
private theorem r0795G168 : Budget r0795Packed 795 r0795Den 2688 16 1 := by decide +kernel
private theorem r0795G169 : Budget r0795Packed 795 r0795Den 2704 4 0 := by decide +kernel
private theorem r0795S2304N32 : Budget r0795Packed 795 r0795Den 2304 32 2 := @join r0795Packed 795 r0795Den 2304 16 16 1 1 r0795G144 r0795G145
private theorem r0795S2336N32 : Budget r0795Packed 795 r0795Den 2336 32 2 := @join r0795Packed 795 r0795Den 2336 16 16 1 1 r0795G146 r0795G147
private theorem r0795S2368N32 : Budget r0795Packed 795 r0795Den 2368 32 2 := @join r0795Packed 795 r0795Den 2368 16 16 1 1 r0795G148 r0795G149
private theorem r0795S2400N32 : Budget r0795Packed 795 r0795Den 2400 32 2 := @join r0795Packed 795 r0795Den 2400 16 16 1 1 r0795G150 r0795G151
private theorem r0795S2432N32 : Budget r0795Packed 795 r0795Den 2432 32 2 := @join r0795Packed 795 r0795Den 2432 16 16 1 1 r0795G152 r0795G153
private theorem r0795S2464N32 : Budget r0795Packed 795 r0795Den 2464 32 2 := @join r0795Packed 795 r0795Den 2464 16 16 1 1 r0795G154 r0795G155
private theorem r0795S2496N32 : Budget r0795Packed 795 r0795Den 2496 32 2 := @join r0795Packed 795 r0795Den 2496 16 16 1 1 r0795G156 r0795G157
private theorem r0795S2528N32 : Budget r0795Packed 795 r0795Den 2528 32 2 := @join r0795Packed 795 r0795Den 2528 16 16 1 1 r0795G158 r0795G159
private theorem r0795S2560N32 : Budget r0795Packed 795 r0795Den 2560 32 2 := @join r0795Packed 795 r0795Den 2560 16 16 1 1 r0795G160 r0795G161
private theorem r0795S2592N32 : Budget r0795Packed 795 r0795Den 2592 32 2 := @join r0795Packed 795 r0795Den 2592 16 16 1 1 r0795G162 r0795G163
private theorem r0795S2624N32 : Budget r0795Packed 795 r0795Den 2624 32 2 := @join r0795Packed 795 r0795Den 2624 16 16 1 1 r0795G164 r0795G165
private theorem r0795S2656N32 : Budget r0795Packed 795 r0795Den 2656 32 2 := @join r0795Packed 795 r0795Den 2656 16 16 1 1 r0795G166 r0795G167
private theorem r0795S2688N20 : Budget r0795Packed 795 r0795Den 2688 20 1 := @join r0795Packed 795 r0795Den 2688 16 4 1 0 r0795G168 r0795G169
private theorem r0795S2304N64 : Budget r0795Packed 795 r0795Den 2304 64 4 := @join r0795Packed 795 r0795Den 2304 32 32 2 2 r0795S2304N32 r0795S2336N32
private theorem r0795S2368N64 : Budget r0795Packed 795 r0795Den 2368 64 4 := @join r0795Packed 795 r0795Den 2368 32 32 2 2 r0795S2368N32 r0795S2400N32
private theorem r0795S2432N64 : Budget r0795Packed 795 r0795Den 2432 64 4 := @join r0795Packed 795 r0795Den 2432 32 32 2 2 r0795S2432N32 r0795S2464N32
private theorem r0795S2496N64 : Budget r0795Packed 795 r0795Den 2496 64 4 := @join r0795Packed 795 r0795Den 2496 32 32 2 2 r0795S2496N32 r0795S2528N32
private theorem r0795S2560N64 : Budget r0795Packed 795 r0795Den 2560 64 4 := @join r0795Packed 795 r0795Den 2560 32 32 2 2 r0795S2560N32 r0795S2592N32
private theorem r0795S2624N64 : Budget r0795Packed 795 r0795Den 2624 64 4 := @join r0795Packed 795 r0795Den 2624 32 32 2 2 r0795S2624N32 r0795S2656N32
private theorem r0795S2304N128 : Budget r0795Packed 795 r0795Den 2304 128 8 := @join r0795Packed 795 r0795Den 2304 64 64 4 4 r0795S2304N64 r0795S2368N64
private theorem r0795S2432N128 : Budget r0795Packed 795 r0795Den 2432 128 8 := @join r0795Packed 795 r0795Den 2432 64 64 4 4 r0795S2432N64 r0795S2496N64
private theorem r0795S2560N128 : Budget r0795Packed 795 r0795Den 2560 128 8 := @join r0795Packed 795 r0795Den 2560 64 64 4 4 r0795S2560N64 r0795S2624N64
private theorem r0795S2304N256 : Budget r0795Packed 795 r0795Den 2304 256 16 := @join r0795Packed 795 r0795Den 2304 128 128 8 8 r0795S2304N128 r0795S2432N128
private theorem r0795S2560N148 : Budget r0795Packed 795 r0795Den 2560 148 9 := @join r0795Packed 795 r0795Den 2560 128 20 8 1 r0795S2560N128 r0795S2688N20
private theorem r0795S2304N404 : Budget r0795Packed 795 r0795Den 2304 404 25 := @join r0795Packed 795 r0795Den 2304 256 148 16 9 r0795S2304N256 r0795S2560N148
theorem r0795Part3 : Budget r0795Packed 795 r0795Den 2304 404 25 := r0795S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
