import Round2uBatch2296Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2296G144 : Budget r2296Packed 2296 r2296Den 2304 16 8 := by decide +kernel
private theorem r2296G145 : Budget r2296Packed 2296 r2296Den 2320 16 8 := by decide +kernel
private theorem r2296G146 : Budget r2296Packed 2296 r2296Den 2336 16 5 := by decide +kernel
private theorem r2296G147 : Budget r2296Packed 2296 r2296Den 2352 16 2 := by decide +kernel
private theorem r2296G148 : Budget r2296Packed 2296 r2296Den 2368 16 2 := by decide +kernel
private theorem r2296G149 : Budget r2296Packed 2296 r2296Den 2384 16 1 := by decide +kernel
private theorem r2296G150 : Budget r2296Packed 2296 r2296Den 2400 16 2 := by decide +kernel
private theorem r2296G151 : Budget r2296Packed 2296 r2296Den 2416 16 1 := by decide +kernel
private theorem r2296G152 : Budget r2296Packed 2296 r2296Den 2432 16 1 := by decide +kernel
private theorem r2296G153 : Budget r2296Packed 2296 r2296Den 2448 16 1 := by decide +kernel
private theorem r2296G154 : Budget r2296Packed 2296 r2296Den 2464 16 1 := by decide +kernel
private theorem r2296G155 : Budget r2296Packed 2296 r2296Den 2480 16 1 := by decide +kernel
private theorem r2296G156 : Budget r2296Packed 2296 r2296Den 2496 16 1 := by decide +kernel
private theorem r2296G157 : Budget r2296Packed 2296 r2296Den 2512 16 1 := by decide +kernel
private theorem r2296G158 : Budget r2296Packed 2296 r2296Den 2528 16 1 := by decide +kernel
private theorem r2296G159 : Budget r2296Packed 2296 r2296Den 2544 16 2 := by decide +kernel
private theorem r2296G160 : Budget r2296Packed 2296 r2296Den 2560 16 1 := by decide +kernel
private theorem r2296G161 : Budget r2296Packed 2296 r2296Den 2576 16 1 := by decide +kernel
private theorem r2296G162 : Budget r2296Packed 2296 r2296Den 2592 16 2 := by decide +kernel
private theorem r2296G163 : Budget r2296Packed 2296 r2296Den 2608 16 3 := by decide +kernel
private theorem r2296G164 : Budget r2296Packed 2296 r2296Den 2624 16 5 := by decide +kernel
private theorem r2296G165 : Budget r2296Packed 2296 r2296Den 2640 16 6 := by decide +kernel
private theorem r2296G166 : Budget r2296Packed 2296 r2296Den 2656 16 10 := by decide +kernel
private theorem r2296G167 : Budget r2296Packed 2296 r2296Den 2672 16 6 := by decide +kernel
private theorem r2296G168 : Budget r2296Packed 2296 r2296Den 2688 16 1 := by decide +kernel
private theorem r2296G169 : Budget r2296Packed 2296 r2296Den 2704 4 0 := by decide +kernel
private theorem r2296S2304N32 : Budget r2296Packed 2296 r2296Den 2304 32 16 := @join r2296Packed 2296 r2296Den 2304 16 16 8 8 r2296G144 r2296G145
private theorem r2296S2336N32 : Budget r2296Packed 2296 r2296Den 2336 32 7 := @join r2296Packed 2296 r2296Den 2336 16 16 5 2 r2296G146 r2296G147
private theorem r2296S2368N32 : Budget r2296Packed 2296 r2296Den 2368 32 3 := @join r2296Packed 2296 r2296Den 2368 16 16 2 1 r2296G148 r2296G149
private theorem r2296S2400N32 : Budget r2296Packed 2296 r2296Den 2400 32 3 := @join r2296Packed 2296 r2296Den 2400 16 16 2 1 r2296G150 r2296G151
private theorem r2296S2432N32 : Budget r2296Packed 2296 r2296Den 2432 32 2 := @join r2296Packed 2296 r2296Den 2432 16 16 1 1 r2296G152 r2296G153
private theorem r2296S2464N32 : Budget r2296Packed 2296 r2296Den 2464 32 2 := @join r2296Packed 2296 r2296Den 2464 16 16 1 1 r2296G154 r2296G155
private theorem r2296S2496N32 : Budget r2296Packed 2296 r2296Den 2496 32 2 := @join r2296Packed 2296 r2296Den 2496 16 16 1 1 r2296G156 r2296G157
private theorem r2296S2528N32 : Budget r2296Packed 2296 r2296Den 2528 32 3 := @join r2296Packed 2296 r2296Den 2528 16 16 1 2 r2296G158 r2296G159
private theorem r2296S2560N32 : Budget r2296Packed 2296 r2296Den 2560 32 2 := @join r2296Packed 2296 r2296Den 2560 16 16 1 1 r2296G160 r2296G161
private theorem r2296S2592N32 : Budget r2296Packed 2296 r2296Den 2592 32 5 := @join r2296Packed 2296 r2296Den 2592 16 16 2 3 r2296G162 r2296G163
private theorem r2296S2624N32 : Budget r2296Packed 2296 r2296Den 2624 32 11 := @join r2296Packed 2296 r2296Den 2624 16 16 5 6 r2296G164 r2296G165
private theorem r2296S2656N32 : Budget r2296Packed 2296 r2296Den 2656 32 16 := @join r2296Packed 2296 r2296Den 2656 16 16 10 6 r2296G166 r2296G167
private theorem r2296S2688N20 : Budget r2296Packed 2296 r2296Den 2688 20 1 := @join r2296Packed 2296 r2296Den 2688 16 4 1 0 r2296G168 r2296G169
private theorem r2296S2304N64 : Budget r2296Packed 2296 r2296Den 2304 64 23 := @join r2296Packed 2296 r2296Den 2304 32 32 16 7 r2296S2304N32 r2296S2336N32
private theorem r2296S2368N64 : Budget r2296Packed 2296 r2296Den 2368 64 6 := @join r2296Packed 2296 r2296Den 2368 32 32 3 3 r2296S2368N32 r2296S2400N32
private theorem r2296S2432N64 : Budget r2296Packed 2296 r2296Den 2432 64 4 := @join r2296Packed 2296 r2296Den 2432 32 32 2 2 r2296S2432N32 r2296S2464N32
private theorem r2296S2496N64 : Budget r2296Packed 2296 r2296Den 2496 64 5 := @join r2296Packed 2296 r2296Den 2496 32 32 2 3 r2296S2496N32 r2296S2528N32
private theorem r2296S2560N64 : Budget r2296Packed 2296 r2296Den 2560 64 7 := @join r2296Packed 2296 r2296Den 2560 32 32 2 5 r2296S2560N32 r2296S2592N32
private theorem r2296S2624N64 : Budget r2296Packed 2296 r2296Den 2624 64 27 := @join r2296Packed 2296 r2296Den 2624 32 32 11 16 r2296S2624N32 r2296S2656N32
private theorem r2296S2304N128 : Budget r2296Packed 2296 r2296Den 2304 128 29 := @join r2296Packed 2296 r2296Den 2304 64 64 23 6 r2296S2304N64 r2296S2368N64
private theorem r2296S2432N128 : Budget r2296Packed 2296 r2296Den 2432 128 9 := @join r2296Packed 2296 r2296Den 2432 64 64 4 5 r2296S2432N64 r2296S2496N64
private theorem r2296S2560N128 : Budget r2296Packed 2296 r2296Den 2560 128 34 := @join r2296Packed 2296 r2296Den 2560 64 64 7 27 r2296S2560N64 r2296S2624N64
private theorem r2296S2304N256 : Budget r2296Packed 2296 r2296Den 2304 256 38 := @join r2296Packed 2296 r2296Den 2304 128 128 29 9 r2296S2304N128 r2296S2432N128
private theorem r2296S2560N148 : Budget r2296Packed 2296 r2296Den 2560 148 35 := @join r2296Packed 2296 r2296Den 2560 128 20 34 1 r2296S2560N128 r2296S2688N20
private theorem r2296S2304N404 : Budget r2296Packed 2296 r2296Den 2304 404 73 := @join r2296Packed 2296 r2296Den 2304 256 148 38 35 r2296S2304N256 r2296S2560N148
theorem r2296Part3 : Budget r2296Packed 2296 r2296Den 2304 404 73 := r2296S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
