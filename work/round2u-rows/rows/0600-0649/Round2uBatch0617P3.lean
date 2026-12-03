import Round2uBatch0617Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0617G144 : Budget r0617Packed 617 r0617Den 2304 16 1 := by decide +kernel
private theorem r0617G145 : Budget r0617Packed 617 r0617Den 2320 16 1 := by decide +kernel
private theorem r0617G146 : Budget r0617Packed 617 r0617Den 2336 16 1 := by decide +kernel
private theorem r0617G147 : Budget r0617Packed 617 r0617Den 2352 16 1 := by decide +kernel
private theorem r0617G148 : Budget r0617Packed 617 r0617Den 2368 16 1 := by decide +kernel
private theorem r0617G149 : Budget r0617Packed 617 r0617Den 2384 16 1 := by decide +kernel
private theorem r0617G150 : Budget r0617Packed 617 r0617Den 2400 16 1 := by decide +kernel
private theorem r0617G151 : Budget r0617Packed 617 r0617Den 2416 16 1 := by decide +kernel
private theorem r0617G152 : Budget r0617Packed 617 r0617Den 2432 16 1 := by decide +kernel
private theorem r0617G153 : Budget r0617Packed 617 r0617Den 2448 16 1 := by decide +kernel
private theorem r0617G154 : Budget r0617Packed 617 r0617Den 2464 16 1 := by decide +kernel
private theorem r0617G155 : Budget r0617Packed 617 r0617Den 2480 16 1 := by decide +kernel
private theorem r0617G156 : Budget r0617Packed 617 r0617Den 2496 16 1 := by decide +kernel
private theorem r0617G157 : Budget r0617Packed 617 r0617Den 2512 16 1 := by decide +kernel
private theorem r0617G158 : Budget r0617Packed 617 r0617Den 2528 16 1 := by decide +kernel
private theorem r0617G159 : Budget r0617Packed 617 r0617Den 2544 16 1 := by decide +kernel
private theorem r0617G160 : Budget r0617Packed 617 r0617Den 2560 16 1 := by decide +kernel
private theorem r0617G161 : Budget r0617Packed 617 r0617Den 2576 16 1 := by decide +kernel
private theorem r0617G162 : Budget r0617Packed 617 r0617Den 2592 16 1 := by decide +kernel
private theorem r0617G163 : Budget r0617Packed 617 r0617Den 2608 16 1 := by decide +kernel
private theorem r0617G164 : Budget r0617Packed 617 r0617Den 2624 16 1 := by decide +kernel
private theorem r0617G165 : Budget r0617Packed 617 r0617Den 2640 16 1 := by decide +kernel
private theorem r0617G166 : Budget r0617Packed 617 r0617Den 2656 16 1 := by decide +kernel
private theorem r0617G167 : Budget r0617Packed 617 r0617Den 2672 16 1 := by decide +kernel
private theorem r0617G168 : Budget r0617Packed 617 r0617Den 2688 16 1 := by decide +kernel
private theorem r0617G169 : Budget r0617Packed 617 r0617Den 2704 4 0 := by decide +kernel
private theorem r0617S2304N32 : Budget r0617Packed 617 r0617Den 2304 32 2 := @join r0617Packed 617 r0617Den 2304 16 16 1 1 r0617G144 r0617G145
private theorem r0617S2336N32 : Budget r0617Packed 617 r0617Den 2336 32 2 := @join r0617Packed 617 r0617Den 2336 16 16 1 1 r0617G146 r0617G147
private theorem r0617S2368N32 : Budget r0617Packed 617 r0617Den 2368 32 2 := @join r0617Packed 617 r0617Den 2368 16 16 1 1 r0617G148 r0617G149
private theorem r0617S2400N32 : Budget r0617Packed 617 r0617Den 2400 32 2 := @join r0617Packed 617 r0617Den 2400 16 16 1 1 r0617G150 r0617G151
private theorem r0617S2432N32 : Budget r0617Packed 617 r0617Den 2432 32 2 := @join r0617Packed 617 r0617Den 2432 16 16 1 1 r0617G152 r0617G153
private theorem r0617S2464N32 : Budget r0617Packed 617 r0617Den 2464 32 2 := @join r0617Packed 617 r0617Den 2464 16 16 1 1 r0617G154 r0617G155
private theorem r0617S2496N32 : Budget r0617Packed 617 r0617Den 2496 32 2 := @join r0617Packed 617 r0617Den 2496 16 16 1 1 r0617G156 r0617G157
private theorem r0617S2528N32 : Budget r0617Packed 617 r0617Den 2528 32 2 := @join r0617Packed 617 r0617Den 2528 16 16 1 1 r0617G158 r0617G159
private theorem r0617S2560N32 : Budget r0617Packed 617 r0617Den 2560 32 2 := @join r0617Packed 617 r0617Den 2560 16 16 1 1 r0617G160 r0617G161
private theorem r0617S2592N32 : Budget r0617Packed 617 r0617Den 2592 32 2 := @join r0617Packed 617 r0617Den 2592 16 16 1 1 r0617G162 r0617G163
private theorem r0617S2624N32 : Budget r0617Packed 617 r0617Den 2624 32 2 := @join r0617Packed 617 r0617Den 2624 16 16 1 1 r0617G164 r0617G165
private theorem r0617S2656N32 : Budget r0617Packed 617 r0617Den 2656 32 2 := @join r0617Packed 617 r0617Den 2656 16 16 1 1 r0617G166 r0617G167
private theorem r0617S2688N20 : Budget r0617Packed 617 r0617Den 2688 20 1 := @join r0617Packed 617 r0617Den 2688 16 4 1 0 r0617G168 r0617G169
private theorem r0617S2304N64 : Budget r0617Packed 617 r0617Den 2304 64 4 := @join r0617Packed 617 r0617Den 2304 32 32 2 2 r0617S2304N32 r0617S2336N32
private theorem r0617S2368N64 : Budget r0617Packed 617 r0617Den 2368 64 4 := @join r0617Packed 617 r0617Den 2368 32 32 2 2 r0617S2368N32 r0617S2400N32
private theorem r0617S2432N64 : Budget r0617Packed 617 r0617Den 2432 64 4 := @join r0617Packed 617 r0617Den 2432 32 32 2 2 r0617S2432N32 r0617S2464N32
private theorem r0617S2496N64 : Budget r0617Packed 617 r0617Den 2496 64 4 := @join r0617Packed 617 r0617Den 2496 32 32 2 2 r0617S2496N32 r0617S2528N32
private theorem r0617S2560N64 : Budget r0617Packed 617 r0617Den 2560 64 4 := @join r0617Packed 617 r0617Den 2560 32 32 2 2 r0617S2560N32 r0617S2592N32
private theorem r0617S2624N64 : Budget r0617Packed 617 r0617Den 2624 64 4 := @join r0617Packed 617 r0617Den 2624 32 32 2 2 r0617S2624N32 r0617S2656N32
private theorem r0617S2304N128 : Budget r0617Packed 617 r0617Den 2304 128 8 := @join r0617Packed 617 r0617Den 2304 64 64 4 4 r0617S2304N64 r0617S2368N64
private theorem r0617S2432N128 : Budget r0617Packed 617 r0617Den 2432 128 8 := @join r0617Packed 617 r0617Den 2432 64 64 4 4 r0617S2432N64 r0617S2496N64
private theorem r0617S2560N128 : Budget r0617Packed 617 r0617Den 2560 128 8 := @join r0617Packed 617 r0617Den 2560 64 64 4 4 r0617S2560N64 r0617S2624N64
private theorem r0617S2304N256 : Budget r0617Packed 617 r0617Den 2304 256 16 := @join r0617Packed 617 r0617Den 2304 128 128 8 8 r0617S2304N128 r0617S2432N128
private theorem r0617S2560N148 : Budget r0617Packed 617 r0617Den 2560 148 9 := @join r0617Packed 617 r0617Den 2560 128 20 8 1 r0617S2560N128 r0617S2688N20
private theorem r0617S2304N404 : Budget r0617Packed 617 r0617Den 2304 404 25 := @join r0617Packed 617 r0617Den 2304 256 148 16 9 r0617S2304N256 r0617S2560N148
theorem r0617Part3 : Budget r0617Packed 617 r0617Den 2304 404 25 := r0617S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
