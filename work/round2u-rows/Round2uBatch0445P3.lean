import Round2uBatch0445Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0445G144 : Budget r0445Packed 445 r0445Den 2304 16 1 := by decide +kernel
private theorem r0445G145 : Budget r0445Packed 445 r0445Den 2320 16 1 := by decide +kernel
private theorem r0445G146 : Budget r0445Packed 445 r0445Den 2336 16 1 := by decide +kernel
private theorem r0445G147 : Budget r0445Packed 445 r0445Den 2352 16 1 := by decide +kernel
private theorem r0445G148 : Budget r0445Packed 445 r0445Den 2368 16 1 := by decide +kernel
private theorem r0445G149 : Budget r0445Packed 445 r0445Den 2384 16 1 := by decide +kernel
private theorem r0445G150 : Budget r0445Packed 445 r0445Den 2400 16 1 := by decide +kernel
private theorem r0445G151 : Budget r0445Packed 445 r0445Den 2416 16 1 := by decide +kernel
private theorem r0445G152 : Budget r0445Packed 445 r0445Den 2432 16 1 := by decide +kernel
private theorem r0445G153 : Budget r0445Packed 445 r0445Den 2448 16 1 := by decide +kernel
private theorem r0445G154 : Budget r0445Packed 445 r0445Den 2464 16 1 := by decide +kernel
private theorem r0445G155 : Budget r0445Packed 445 r0445Den 2480 16 1 := by decide +kernel
private theorem r0445G156 : Budget r0445Packed 445 r0445Den 2496 16 1 := by decide +kernel
private theorem r0445G157 : Budget r0445Packed 445 r0445Den 2512 16 1 := by decide +kernel
private theorem r0445G158 : Budget r0445Packed 445 r0445Den 2528 16 1 := by decide +kernel
private theorem r0445G159 : Budget r0445Packed 445 r0445Den 2544 16 1 := by decide +kernel
private theorem r0445G160 : Budget r0445Packed 445 r0445Den 2560 16 1 := by decide +kernel
private theorem r0445G161 : Budget r0445Packed 445 r0445Den 2576 16 1 := by decide +kernel
private theorem r0445G162 : Budget r0445Packed 445 r0445Den 2592 16 1 := by decide +kernel
private theorem r0445G163 : Budget r0445Packed 445 r0445Den 2608 16 1 := by decide +kernel
private theorem r0445G164 : Budget r0445Packed 445 r0445Den 2624 16 1 := by decide +kernel
private theorem r0445G165 : Budget r0445Packed 445 r0445Den 2640 16 1 := by decide +kernel
private theorem r0445G166 : Budget r0445Packed 445 r0445Den 2656 16 1 := by decide +kernel
private theorem r0445G167 : Budget r0445Packed 445 r0445Den 2672 16 1 := by decide +kernel
private theorem r0445G168 : Budget r0445Packed 445 r0445Den 2688 16 1 := by decide +kernel
private theorem r0445G169 : Budget r0445Packed 445 r0445Den 2704 4 0 := by decide +kernel
private theorem r0445S2304N32 : Budget r0445Packed 445 r0445Den 2304 32 2 := @join r0445Packed 445 r0445Den 2304 16 16 1 1 r0445G144 r0445G145
private theorem r0445S2336N32 : Budget r0445Packed 445 r0445Den 2336 32 2 := @join r0445Packed 445 r0445Den 2336 16 16 1 1 r0445G146 r0445G147
private theorem r0445S2368N32 : Budget r0445Packed 445 r0445Den 2368 32 2 := @join r0445Packed 445 r0445Den 2368 16 16 1 1 r0445G148 r0445G149
private theorem r0445S2400N32 : Budget r0445Packed 445 r0445Den 2400 32 2 := @join r0445Packed 445 r0445Den 2400 16 16 1 1 r0445G150 r0445G151
private theorem r0445S2432N32 : Budget r0445Packed 445 r0445Den 2432 32 2 := @join r0445Packed 445 r0445Den 2432 16 16 1 1 r0445G152 r0445G153
private theorem r0445S2464N32 : Budget r0445Packed 445 r0445Den 2464 32 2 := @join r0445Packed 445 r0445Den 2464 16 16 1 1 r0445G154 r0445G155
private theorem r0445S2496N32 : Budget r0445Packed 445 r0445Den 2496 32 2 := @join r0445Packed 445 r0445Den 2496 16 16 1 1 r0445G156 r0445G157
private theorem r0445S2528N32 : Budget r0445Packed 445 r0445Den 2528 32 2 := @join r0445Packed 445 r0445Den 2528 16 16 1 1 r0445G158 r0445G159
private theorem r0445S2560N32 : Budget r0445Packed 445 r0445Den 2560 32 2 := @join r0445Packed 445 r0445Den 2560 16 16 1 1 r0445G160 r0445G161
private theorem r0445S2592N32 : Budget r0445Packed 445 r0445Den 2592 32 2 := @join r0445Packed 445 r0445Den 2592 16 16 1 1 r0445G162 r0445G163
private theorem r0445S2624N32 : Budget r0445Packed 445 r0445Den 2624 32 2 := @join r0445Packed 445 r0445Den 2624 16 16 1 1 r0445G164 r0445G165
private theorem r0445S2656N32 : Budget r0445Packed 445 r0445Den 2656 32 2 := @join r0445Packed 445 r0445Den 2656 16 16 1 1 r0445G166 r0445G167
private theorem r0445S2688N20 : Budget r0445Packed 445 r0445Den 2688 20 1 := @join r0445Packed 445 r0445Den 2688 16 4 1 0 r0445G168 r0445G169
private theorem r0445S2304N64 : Budget r0445Packed 445 r0445Den 2304 64 4 := @join r0445Packed 445 r0445Den 2304 32 32 2 2 r0445S2304N32 r0445S2336N32
private theorem r0445S2368N64 : Budget r0445Packed 445 r0445Den 2368 64 4 := @join r0445Packed 445 r0445Den 2368 32 32 2 2 r0445S2368N32 r0445S2400N32
private theorem r0445S2432N64 : Budget r0445Packed 445 r0445Den 2432 64 4 := @join r0445Packed 445 r0445Den 2432 32 32 2 2 r0445S2432N32 r0445S2464N32
private theorem r0445S2496N64 : Budget r0445Packed 445 r0445Den 2496 64 4 := @join r0445Packed 445 r0445Den 2496 32 32 2 2 r0445S2496N32 r0445S2528N32
private theorem r0445S2560N64 : Budget r0445Packed 445 r0445Den 2560 64 4 := @join r0445Packed 445 r0445Den 2560 32 32 2 2 r0445S2560N32 r0445S2592N32
private theorem r0445S2624N64 : Budget r0445Packed 445 r0445Den 2624 64 4 := @join r0445Packed 445 r0445Den 2624 32 32 2 2 r0445S2624N32 r0445S2656N32
private theorem r0445S2304N128 : Budget r0445Packed 445 r0445Den 2304 128 8 := @join r0445Packed 445 r0445Den 2304 64 64 4 4 r0445S2304N64 r0445S2368N64
private theorem r0445S2432N128 : Budget r0445Packed 445 r0445Den 2432 128 8 := @join r0445Packed 445 r0445Den 2432 64 64 4 4 r0445S2432N64 r0445S2496N64
private theorem r0445S2560N128 : Budget r0445Packed 445 r0445Den 2560 128 8 := @join r0445Packed 445 r0445Den 2560 64 64 4 4 r0445S2560N64 r0445S2624N64
private theorem r0445S2304N256 : Budget r0445Packed 445 r0445Den 2304 256 16 := @join r0445Packed 445 r0445Den 2304 128 128 8 8 r0445S2304N128 r0445S2432N128
private theorem r0445S2560N148 : Budget r0445Packed 445 r0445Den 2560 148 9 := @join r0445Packed 445 r0445Den 2560 128 20 8 1 r0445S2560N128 r0445S2688N20
private theorem r0445S2304N404 : Budget r0445Packed 445 r0445Den 2304 404 25 := @join r0445Packed 445 r0445Den 2304 256 148 16 9 r0445S2304N256 r0445S2560N148
theorem r0445Part3 : Budget r0445Packed 445 r0445Den 2304 404 25 := r0445S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
