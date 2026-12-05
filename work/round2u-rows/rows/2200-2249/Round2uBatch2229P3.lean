import Round2uBatch2229Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2229G144 : Budget r2229Packed 2229 r2229Den 2304 16 3 := by decide +kernel
private theorem r2229G145 : Budget r2229Packed 2229 r2229Den 2320 16 3 := by decide +kernel
private theorem r2229G146 : Budget r2229Packed 2229 r2229Den 2336 16 1 := by decide +kernel
private theorem r2229G147 : Budget r2229Packed 2229 r2229Den 2352 16 2 := by decide +kernel
private theorem r2229G148 : Budget r2229Packed 2229 r2229Den 2368 16 1 := by decide +kernel
private theorem r2229G149 : Budget r2229Packed 2229 r2229Den 2384 16 1 := by decide +kernel
private theorem r2229G150 : Budget r2229Packed 2229 r2229Den 2400 16 1 := by decide +kernel
private theorem r2229G151 : Budget r2229Packed 2229 r2229Den 2416 16 1 := by decide +kernel
private theorem r2229G152 : Budget r2229Packed 2229 r2229Den 2432 16 1 := by decide +kernel
private theorem r2229G153 : Budget r2229Packed 2229 r2229Den 2448 16 1 := by decide +kernel
private theorem r2229G154 : Budget r2229Packed 2229 r2229Den 2464 16 1 := by decide +kernel
private theorem r2229G155 : Budget r2229Packed 2229 r2229Den 2480 16 1 := by decide +kernel
private theorem r2229G156 : Budget r2229Packed 2229 r2229Den 2496 16 1 := by decide +kernel
private theorem r2229G157 : Budget r2229Packed 2229 r2229Den 2512 16 1 := by decide +kernel
private theorem r2229G158 : Budget r2229Packed 2229 r2229Den 2528 16 1 := by decide +kernel
private theorem r2229G159 : Budget r2229Packed 2229 r2229Den 2544 16 1 := by decide +kernel
private theorem r2229G160 : Budget r2229Packed 2229 r2229Den 2560 16 1 := by decide +kernel
private theorem r2229G161 : Budget r2229Packed 2229 r2229Den 2576 16 1 := by decide +kernel
private theorem r2229G162 : Budget r2229Packed 2229 r2229Den 2592 16 1 := by decide +kernel
private theorem r2229G163 : Budget r2229Packed 2229 r2229Den 2608 16 1 := by decide +kernel
private theorem r2229G164 : Budget r2229Packed 2229 r2229Den 2624 16 1 := by decide +kernel
private theorem r2229G165 : Budget r2229Packed 2229 r2229Den 2640 16 2 := by decide +kernel
private theorem r2229G166 : Budget r2229Packed 2229 r2229Den 2656 16 3 := by decide +kernel
private theorem r2229G167 : Budget r2229Packed 2229 r2229Den 2672 16 3 := by decide +kernel
private theorem r2229G168 : Budget r2229Packed 2229 r2229Den 2688 16 1 := by decide +kernel
private theorem r2229G169 : Budget r2229Packed 2229 r2229Den 2704 4 0 := by decide +kernel
private theorem r2229S2304N32 : Budget r2229Packed 2229 r2229Den 2304 32 6 := @join r2229Packed 2229 r2229Den 2304 16 16 3 3 r2229G144 r2229G145
private theorem r2229S2336N32 : Budget r2229Packed 2229 r2229Den 2336 32 3 := @join r2229Packed 2229 r2229Den 2336 16 16 1 2 r2229G146 r2229G147
private theorem r2229S2368N32 : Budget r2229Packed 2229 r2229Den 2368 32 2 := @join r2229Packed 2229 r2229Den 2368 16 16 1 1 r2229G148 r2229G149
private theorem r2229S2400N32 : Budget r2229Packed 2229 r2229Den 2400 32 2 := @join r2229Packed 2229 r2229Den 2400 16 16 1 1 r2229G150 r2229G151
private theorem r2229S2432N32 : Budget r2229Packed 2229 r2229Den 2432 32 2 := @join r2229Packed 2229 r2229Den 2432 16 16 1 1 r2229G152 r2229G153
private theorem r2229S2464N32 : Budget r2229Packed 2229 r2229Den 2464 32 2 := @join r2229Packed 2229 r2229Den 2464 16 16 1 1 r2229G154 r2229G155
private theorem r2229S2496N32 : Budget r2229Packed 2229 r2229Den 2496 32 2 := @join r2229Packed 2229 r2229Den 2496 16 16 1 1 r2229G156 r2229G157
private theorem r2229S2528N32 : Budget r2229Packed 2229 r2229Den 2528 32 2 := @join r2229Packed 2229 r2229Den 2528 16 16 1 1 r2229G158 r2229G159
private theorem r2229S2560N32 : Budget r2229Packed 2229 r2229Den 2560 32 2 := @join r2229Packed 2229 r2229Den 2560 16 16 1 1 r2229G160 r2229G161
private theorem r2229S2592N32 : Budget r2229Packed 2229 r2229Den 2592 32 2 := @join r2229Packed 2229 r2229Den 2592 16 16 1 1 r2229G162 r2229G163
private theorem r2229S2624N32 : Budget r2229Packed 2229 r2229Den 2624 32 3 := @join r2229Packed 2229 r2229Den 2624 16 16 1 2 r2229G164 r2229G165
private theorem r2229S2656N32 : Budget r2229Packed 2229 r2229Den 2656 32 6 := @join r2229Packed 2229 r2229Den 2656 16 16 3 3 r2229G166 r2229G167
private theorem r2229S2688N20 : Budget r2229Packed 2229 r2229Den 2688 20 1 := @join r2229Packed 2229 r2229Den 2688 16 4 1 0 r2229G168 r2229G169
private theorem r2229S2304N64 : Budget r2229Packed 2229 r2229Den 2304 64 9 := @join r2229Packed 2229 r2229Den 2304 32 32 6 3 r2229S2304N32 r2229S2336N32
private theorem r2229S2368N64 : Budget r2229Packed 2229 r2229Den 2368 64 4 := @join r2229Packed 2229 r2229Den 2368 32 32 2 2 r2229S2368N32 r2229S2400N32
private theorem r2229S2432N64 : Budget r2229Packed 2229 r2229Den 2432 64 4 := @join r2229Packed 2229 r2229Den 2432 32 32 2 2 r2229S2432N32 r2229S2464N32
private theorem r2229S2496N64 : Budget r2229Packed 2229 r2229Den 2496 64 4 := @join r2229Packed 2229 r2229Den 2496 32 32 2 2 r2229S2496N32 r2229S2528N32
private theorem r2229S2560N64 : Budget r2229Packed 2229 r2229Den 2560 64 4 := @join r2229Packed 2229 r2229Den 2560 32 32 2 2 r2229S2560N32 r2229S2592N32
private theorem r2229S2624N64 : Budget r2229Packed 2229 r2229Den 2624 64 9 := @join r2229Packed 2229 r2229Den 2624 32 32 3 6 r2229S2624N32 r2229S2656N32
private theorem r2229S2304N128 : Budget r2229Packed 2229 r2229Den 2304 128 13 := @join r2229Packed 2229 r2229Den 2304 64 64 9 4 r2229S2304N64 r2229S2368N64
private theorem r2229S2432N128 : Budget r2229Packed 2229 r2229Den 2432 128 8 := @join r2229Packed 2229 r2229Den 2432 64 64 4 4 r2229S2432N64 r2229S2496N64
private theorem r2229S2560N128 : Budget r2229Packed 2229 r2229Den 2560 128 13 := @join r2229Packed 2229 r2229Den 2560 64 64 4 9 r2229S2560N64 r2229S2624N64
private theorem r2229S2304N256 : Budget r2229Packed 2229 r2229Den 2304 256 21 := @join r2229Packed 2229 r2229Den 2304 128 128 13 8 r2229S2304N128 r2229S2432N128
private theorem r2229S2560N148 : Budget r2229Packed 2229 r2229Den 2560 148 14 := @join r2229Packed 2229 r2229Den 2560 128 20 13 1 r2229S2560N128 r2229S2688N20
private theorem r2229S2304N404 : Budget r2229Packed 2229 r2229Den 2304 404 35 := @join r2229Packed 2229 r2229Den 2304 256 148 21 14 r2229S2304N256 r2229S2560N148
theorem r2229Part3 : Budget r2229Packed 2229 r2229Den 2304 404 35 := r2229S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
