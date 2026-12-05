import Round2uBatch2664Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2664G144 : Budget r2664Packed 2664 r2664Den 2304 16 1 := by decide +kernel
private theorem r2664G145 : Budget r2664Packed 2664 r2664Den 2320 16 1 := by decide +kernel
private theorem r2664G146 : Budget r2664Packed 2664 r2664Den 2336 16 1 := by decide +kernel
private theorem r2664G147 : Budget r2664Packed 2664 r2664Den 2352 16 1 := by decide +kernel
private theorem r2664G148 : Budget r2664Packed 2664 r2664Den 2368 16 1 := by decide +kernel
private theorem r2664G149 : Budget r2664Packed 2664 r2664Den 2384 16 11 := by decide +kernel
private theorem r2664G150 : Budget r2664Packed 2664 r2664Den 2400 16 8 := by decide +kernel
private theorem r2664G151 : Budget r2664Packed 2664 r2664Den 2416 16 6 := by decide +kernel
private theorem r2664G152 : Budget r2664Packed 2664 r2664Den 2432 16 6 := by decide +kernel
private theorem r2664G153 : Budget r2664Packed 2664 r2664Den 2448 16 3 := by decide +kernel
private theorem r2664G154 : Budget r2664Packed 2664 r2664Den 2464 16 5 := by decide +kernel
private theorem r2664G155 : Budget r2664Packed 2664 r2664Den 2480 16 4 := by decide +kernel
private theorem r2664G156 : Budget r2664Packed 2664 r2664Den 2496 16 5 := by decide +kernel
private theorem r2664G157 : Budget r2664Packed 2664 r2664Den 2512 16 4 := by decide +kernel
private theorem r2664G158 : Budget r2664Packed 2664 r2664Den 2528 16 7 := by decide +kernel
private theorem r2664G159 : Budget r2664Packed 2664 r2664Den 2544 16 16 := by decide +kernel
private theorem r2664G160 : Budget r2664Packed 2664 r2664Den 2560 16 8 := by decide +kernel
private theorem r2664G161 : Budget r2664Packed 2664 r2664Den 2576 16 12 := by decide +kernel
private theorem r2664G162 : Budget r2664Packed 2664 r2664Den 2592 16 20 := by decide +kernel
private theorem r2664G163 : Budget r2664Packed 2664 r2664Den 2608 16 14 := by decide +kernel
private theorem r2664G164 : Budget r2664Packed 2664 r2664Den 2624 16 36 := by decide +kernel
private theorem r2664G165 : Budget r2664Packed 2664 r2664Den 2640 16 35 := by decide +kernel
private theorem r2664G166 : Budget r2664Packed 2664 r2664Den 2656 16 34 := by decide +kernel
private theorem r2664G167 : Budget r2664Packed 2664 r2664Den 2672 16 32 := by decide +kernel
private theorem r2664G168 : Budget r2664Packed 2664 r2664Den 2688 16 1 := by decide +kernel
private theorem r2664G169 : Budget r2664Packed 2664 r2664Den 2704 4 0 := by decide +kernel
private theorem r2664S2304N32 : Budget r2664Packed 2664 r2664Den 2304 32 2 := @join r2664Packed 2664 r2664Den 2304 16 16 1 1 r2664G144 r2664G145
private theorem r2664S2336N32 : Budget r2664Packed 2664 r2664Den 2336 32 2 := @join r2664Packed 2664 r2664Den 2336 16 16 1 1 r2664G146 r2664G147
private theorem r2664S2368N32 : Budget r2664Packed 2664 r2664Den 2368 32 12 := @join r2664Packed 2664 r2664Den 2368 16 16 1 11 r2664G148 r2664G149
private theorem r2664S2400N32 : Budget r2664Packed 2664 r2664Den 2400 32 14 := @join r2664Packed 2664 r2664Den 2400 16 16 8 6 r2664G150 r2664G151
private theorem r2664S2432N32 : Budget r2664Packed 2664 r2664Den 2432 32 9 := @join r2664Packed 2664 r2664Den 2432 16 16 6 3 r2664G152 r2664G153
private theorem r2664S2464N32 : Budget r2664Packed 2664 r2664Den 2464 32 9 := @join r2664Packed 2664 r2664Den 2464 16 16 5 4 r2664G154 r2664G155
private theorem r2664S2496N32 : Budget r2664Packed 2664 r2664Den 2496 32 9 := @join r2664Packed 2664 r2664Den 2496 16 16 5 4 r2664G156 r2664G157
private theorem r2664S2528N32 : Budget r2664Packed 2664 r2664Den 2528 32 23 := @join r2664Packed 2664 r2664Den 2528 16 16 7 16 r2664G158 r2664G159
private theorem r2664S2560N32 : Budget r2664Packed 2664 r2664Den 2560 32 20 := @join r2664Packed 2664 r2664Den 2560 16 16 8 12 r2664G160 r2664G161
private theorem r2664S2592N32 : Budget r2664Packed 2664 r2664Den 2592 32 34 := @join r2664Packed 2664 r2664Den 2592 16 16 20 14 r2664G162 r2664G163
private theorem r2664S2624N32 : Budget r2664Packed 2664 r2664Den 2624 32 71 := @join r2664Packed 2664 r2664Den 2624 16 16 36 35 r2664G164 r2664G165
private theorem r2664S2656N32 : Budget r2664Packed 2664 r2664Den 2656 32 66 := @join r2664Packed 2664 r2664Den 2656 16 16 34 32 r2664G166 r2664G167
private theorem r2664S2688N20 : Budget r2664Packed 2664 r2664Den 2688 20 1 := @join r2664Packed 2664 r2664Den 2688 16 4 1 0 r2664G168 r2664G169
private theorem r2664S2304N64 : Budget r2664Packed 2664 r2664Den 2304 64 4 := @join r2664Packed 2664 r2664Den 2304 32 32 2 2 r2664S2304N32 r2664S2336N32
private theorem r2664S2368N64 : Budget r2664Packed 2664 r2664Den 2368 64 26 := @join r2664Packed 2664 r2664Den 2368 32 32 12 14 r2664S2368N32 r2664S2400N32
private theorem r2664S2432N64 : Budget r2664Packed 2664 r2664Den 2432 64 18 := @join r2664Packed 2664 r2664Den 2432 32 32 9 9 r2664S2432N32 r2664S2464N32
private theorem r2664S2496N64 : Budget r2664Packed 2664 r2664Den 2496 64 32 := @join r2664Packed 2664 r2664Den 2496 32 32 9 23 r2664S2496N32 r2664S2528N32
private theorem r2664S2560N64 : Budget r2664Packed 2664 r2664Den 2560 64 54 := @join r2664Packed 2664 r2664Den 2560 32 32 20 34 r2664S2560N32 r2664S2592N32
private theorem r2664S2624N64 : Budget r2664Packed 2664 r2664Den 2624 64 137 := @join r2664Packed 2664 r2664Den 2624 32 32 71 66 r2664S2624N32 r2664S2656N32
private theorem r2664S2304N128 : Budget r2664Packed 2664 r2664Den 2304 128 30 := @join r2664Packed 2664 r2664Den 2304 64 64 4 26 r2664S2304N64 r2664S2368N64
private theorem r2664S2432N128 : Budget r2664Packed 2664 r2664Den 2432 128 50 := @join r2664Packed 2664 r2664Den 2432 64 64 18 32 r2664S2432N64 r2664S2496N64
private theorem r2664S2560N128 : Budget r2664Packed 2664 r2664Den 2560 128 191 := @join r2664Packed 2664 r2664Den 2560 64 64 54 137 r2664S2560N64 r2664S2624N64
private theorem r2664S2304N256 : Budget r2664Packed 2664 r2664Den 2304 256 80 := @join r2664Packed 2664 r2664Den 2304 128 128 30 50 r2664S2304N128 r2664S2432N128
private theorem r2664S2560N148 : Budget r2664Packed 2664 r2664Den 2560 148 192 := @join r2664Packed 2664 r2664Den 2560 128 20 191 1 r2664S2560N128 r2664S2688N20
private theorem r2664S2304N404 : Budget r2664Packed 2664 r2664Den 2304 404 272 := @join r2664Packed 2664 r2664Den 2304 256 148 80 192 r2664S2304N256 r2664S2560N148
theorem r2664Part3 : Budget r2664Packed 2664 r2664Den 2304 404 272 := r2664S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
