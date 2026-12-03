import Round2uBatch0298Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0298G144 : Budget r0298Packed 298 r0298Den 2304 16 1 := by decide +kernel
private theorem r0298G145 : Budget r0298Packed 298 r0298Den 2320 16 1 := by decide +kernel
private theorem r0298G146 : Budget r0298Packed 298 r0298Den 2336 16 1 := by decide +kernel
private theorem r0298G147 : Budget r0298Packed 298 r0298Den 2352 16 1 := by decide +kernel
private theorem r0298G148 : Budget r0298Packed 298 r0298Den 2368 16 1 := by decide +kernel
private theorem r0298G149 : Budget r0298Packed 298 r0298Den 2384 16 1 := by decide +kernel
private theorem r0298G150 : Budget r0298Packed 298 r0298Den 2400 16 1 := by decide +kernel
private theorem r0298G151 : Budget r0298Packed 298 r0298Den 2416 16 1 := by decide +kernel
private theorem r0298G152 : Budget r0298Packed 298 r0298Den 2432 16 1 := by decide +kernel
private theorem r0298G153 : Budget r0298Packed 298 r0298Den 2448 16 1 := by decide +kernel
private theorem r0298G154 : Budget r0298Packed 298 r0298Den 2464 16 1 := by decide +kernel
private theorem r0298G155 : Budget r0298Packed 298 r0298Den 2480 16 1 := by decide +kernel
private theorem r0298G156 : Budget r0298Packed 298 r0298Den 2496 16 1 := by decide +kernel
private theorem r0298G157 : Budget r0298Packed 298 r0298Den 2512 16 1 := by decide +kernel
private theorem r0298G158 : Budget r0298Packed 298 r0298Den 2528 16 1 := by decide +kernel
private theorem r0298G159 : Budget r0298Packed 298 r0298Den 2544 16 1 := by decide +kernel
private theorem r0298G160 : Budget r0298Packed 298 r0298Den 2560 16 1 := by decide +kernel
private theorem r0298G161 : Budget r0298Packed 298 r0298Den 2576 16 1 := by decide +kernel
private theorem r0298G162 : Budget r0298Packed 298 r0298Den 2592 16 1 := by decide +kernel
private theorem r0298G163 : Budget r0298Packed 298 r0298Den 2608 16 1 := by decide +kernel
private theorem r0298G164 : Budget r0298Packed 298 r0298Den 2624 16 1 := by decide +kernel
private theorem r0298G165 : Budget r0298Packed 298 r0298Den 2640 16 1 := by decide +kernel
private theorem r0298G166 : Budget r0298Packed 298 r0298Den 2656 16 1 := by decide +kernel
private theorem r0298G167 : Budget r0298Packed 298 r0298Den 2672 16 1 := by decide +kernel
private theorem r0298G168 : Budget r0298Packed 298 r0298Den 2688 16 1 := by decide +kernel
private theorem r0298G169 : Budget r0298Packed 298 r0298Den 2704 4 0 := by decide +kernel
private theorem r0298S2304N32 : Budget r0298Packed 298 r0298Den 2304 32 2 := @join r0298Packed 298 r0298Den 2304 16 16 1 1 r0298G144 r0298G145
private theorem r0298S2336N32 : Budget r0298Packed 298 r0298Den 2336 32 2 := @join r0298Packed 298 r0298Den 2336 16 16 1 1 r0298G146 r0298G147
private theorem r0298S2368N32 : Budget r0298Packed 298 r0298Den 2368 32 2 := @join r0298Packed 298 r0298Den 2368 16 16 1 1 r0298G148 r0298G149
private theorem r0298S2400N32 : Budget r0298Packed 298 r0298Den 2400 32 2 := @join r0298Packed 298 r0298Den 2400 16 16 1 1 r0298G150 r0298G151
private theorem r0298S2432N32 : Budget r0298Packed 298 r0298Den 2432 32 2 := @join r0298Packed 298 r0298Den 2432 16 16 1 1 r0298G152 r0298G153
private theorem r0298S2464N32 : Budget r0298Packed 298 r0298Den 2464 32 2 := @join r0298Packed 298 r0298Den 2464 16 16 1 1 r0298G154 r0298G155
private theorem r0298S2496N32 : Budget r0298Packed 298 r0298Den 2496 32 2 := @join r0298Packed 298 r0298Den 2496 16 16 1 1 r0298G156 r0298G157
private theorem r0298S2528N32 : Budget r0298Packed 298 r0298Den 2528 32 2 := @join r0298Packed 298 r0298Den 2528 16 16 1 1 r0298G158 r0298G159
private theorem r0298S2560N32 : Budget r0298Packed 298 r0298Den 2560 32 2 := @join r0298Packed 298 r0298Den 2560 16 16 1 1 r0298G160 r0298G161
private theorem r0298S2592N32 : Budget r0298Packed 298 r0298Den 2592 32 2 := @join r0298Packed 298 r0298Den 2592 16 16 1 1 r0298G162 r0298G163
private theorem r0298S2624N32 : Budget r0298Packed 298 r0298Den 2624 32 2 := @join r0298Packed 298 r0298Den 2624 16 16 1 1 r0298G164 r0298G165
private theorem r0298S2656N32 : Budget r0298Packed 298 r0298Den 2656 32 2 := @join r0298Packed 298 r0298Den 2656 16 16 1 1 r0298G166 r0298G167
private theorem r0298S2688N20 : Budget r0298Packed 298 r0298Den 2688 20 1 := @join r0298Packed 298 r0298Den 2688 16 4 1 0 r0298G168 r0298G169
private theorem r0298S2304N64 : Budget r0298Packed 298 r0298Den 2304 64 4 := @join r0298Packed 298 r0298Den 2304 32 32 2 2 r0298S2304N32 r0298S2336N32
private theorem r0298S2368N64 : Budget r0298Packed 298 r0298Den 2368 64 4 := @join r0298Packed 298 r0298Den 2368 32 32 2 2 r0298S2368N32 r0298S2400N32
private theorem r0298S2432N64 : Budget r0298Packed 298 r0298Den 2432 64 4 := @join r0298Packed 298 r0298Den 2432 32 32 2 2 r0298S2432N32 r0298S2464N32
private theorem r0298S2496N64 : Budget r0298Packed 298 r0298Den 2496 64 4 := @join r0298Packed 298 r0298Den 2496 32 32 2 2 r0298S2496N32 r0298S2528N32
private theorem r0298S2560N64 : Budget r0298Packed 298 r0298Den 2560 64 4 := @join r0298Packed 298 r0298Den 2560 32 32 2 2 r0298S2560N32 r0298S2592N32
private theorem r0298S2624N64 : Budget r0298Packed 298 r0298Den 2624 64 4 := @join r0298Packed 298 r0298Den 2624 32 32 2 2 r0298S2624N32 r0298S2656N32
private theorem r0298S2304N128 : Budget r0298Packed 298 r0298Den 2304 128 8 := @join r0298Packed 298 r0298Den 2304 64 64 4 4 r0298S2304N64 r0298S2368N64
private theorem r0298S2432N128 : Budget r0298Packed 298 r0298Den 2432 128 8 := @join r0298Packed 298 r0298Den 2432 64 64 4 4 r0298S2432N64 r0298S2496N64
private theorem r0298S2560N128 : Budget r0298Packed 298 r0298Den 2560 128 8 := @join r0298Packed 298 r0298Den 2560 64 64 4 4 r0298S2560N64 r0298S2624N64
private theorem r0298S2304N256 : Budget r0298Packed 298 r0298Den 2304 256 16 := @join r0298Packed 298 r0298Den 2304 128 128 8 8 r0298S2304N128 r0298S2432N128
private theorem r0298S2560N148 : Budget r0298Packed 298 r0298Den 2560 148 9 := @join r0298Packed 298 r0298Den 2560 128 20 8 1 r0298S2560N128 r0298S2688N20
private theorem r0298S2304N404 : Budget r0298Packed 298 r0298Den 2304 404 25 := @join r0298Packed 298 r0298Den 2304 256 148 16 9 r0298S2304N256 r0298S2560N148
theorem r0298Part3 : Budget r0298Packed 298 r0298Den 2304 404 25 := r0298S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
