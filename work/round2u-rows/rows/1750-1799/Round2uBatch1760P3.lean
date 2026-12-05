import Round2uBatch1760Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1760G144 : Budget r1760Packed 1760 r1760Den 2304 16 1 := by decide +kernel
private theorem r1760G145 : Budget r1760Packed 1760 r1760Den 2320 16 1 := by decide +kernel
private theorem r1760G146 : Budget r1760Packed 1760 r1760Den 2336 16 1 := by decide +kernel
private theorem r1760G147 : Budget r1760Packed 1760 r1760Den 2352 16 1 := by decide +kernel
private theorem r1760G148 : Budget r1760Packed 1760 r1760Den 2368 16 1 := by decide +kernel
private theorem r1760G149 : Budget r1760Packed 1760 r1760Den 2384 16 1 := by decide +kernel
private theorem r1760G150 : Budget r1760Packed 1760 r1760Den 2400 16 1 := by decide +kernel
private theorem r1760G151 : Budget r1760Packed 1760 r1760Den 2416 16 1 := by decide +kernel
private theorem r1760G152 : Budget r1760Packed 1760 r1760Den 2432 16 1 := by decide +kernel
private theorem r1760G153 : Budget r1760Packed 1760 r1760Den 2448 16 1 := by decide +kernel
private theorem r1760G154 : Budget r1760Packed 1760 r1760Den 2464 16 1 := by decide +kernel
private theorem r1760G155 : Budget r1760Packed 1760 r1760Den 2480 16 1 := by decide +kernel
private theorem r1760G156 : Budget r1760Packed 1760 r1760Den 2496 16 1 := by decide +kernel
private theorem r1760G157 : Budget r1760Packed 1760 r1760Den 2512 16 1 := by decide +kernel
private theorem r1760G158 : Budget r1760Packed 1760 r1760Den 2528 16 1 := by decide +kernel
private theorem r1760G159 : Budget r1760Packed 1760 r1760Den 2544 16 1 := by decide +kernel
private theorem r1760G160 : Budget r1760Packed 1760 r1760Den 2560 16 1 := by decide +kernel
private theorem r1760G161 : Budget r1760Packed 1760 r1760Den 2576 16 1 := by decide +kernel
private theorem r1760G162 : Budget r1760Packed 1760 r1760Den 2592 16 1 := by decide +kernel
private theorem r1760G163 : Budget r1760Packed 1760 r1760Den 2608 16 1 := by decide +kernel
private theorem r1760G164 : Budget r1760Packed 1760 r1760Den 2624 16 1 := by decide +kernel
private theorem r1760G165 : Budget r1760Packed 1760 r1760Den 2640 16 1 := by decide +kernel
private theorem r1760G166 : Budget r1760Packed 1760 r1760Den 2656 16 1 := by decide +kernel
private theorem r1760G167 : Budget r1760Packed 1760 r1760Den 2672 16 1 := by decide +kernel
private theorem r1760G168 : Budget r1760Packed 1760 r1760Den 2688 16 1 := by decide +kernel
private theorem r1760G169 : Budget r1760Packed 1760 r1760Den 2704 4 0 := by decide +kernel
private theorem r1760S2304N32 : Budget r1760Packed 1760 r1760Den 2304 32 2 := @join r1760Packed 1760 r1760Den 2304 16 16 1 1 r1760G144 r1760G145
private theorem r1760S2336N32 : Budget r1760Packed 1760 r1760Den 2336 32 2 := @join r1760Packed 1760 r1760Den 2336 16 16 1 1 r1760G146 r1760G147
private theorem r1760S2368N32 : Budget r1760Packed 1760 r1760Den 2368 32 2 := @join r1760Packed 1760 r1760Den 2368 16 16 1 1 r1760G148 r1760G149
private theorem r1760S2400N32 : Budget r1760Packed 1760 r1760Den 2400 32 2 := @join r1760Packed 1760 r1760Den 2400 16 16 1 1 r1760G150 r1760G151
private theorem r1760S2432N32 : Budget r1760Packed 1760 r1760Den 2432 32 2 := @join r1760Packed 1760 r1760Den 2432 16 16 1 1 r1760G152 r1760G153
private theorem r1760S2464N32 : Budget r1760Packed 1760 r1760Den 2464 32 2 := @join r1760Packed 1760 r1760Den 2464 16 16 1 1 r1760G154 r1760G155
private theorem r1760S2496N32 : Budget r1760Packed 1760 r1760Den 2496 32 2 := @join r1760Packed 1760 r1760Den 2496 16 16 1 1 r1760G156 r1760G157
private theorem r1760S2528N32 : Budget r1760Packed 1760 r1760Den 2528 32 2 := @join r1760Packed 1760 r1760Den 2528 16 16 1 1 r1760G158 r1760G159
private theorem r1760S2560N32 : Budget r1760Packed 1760 r1760Den 2560 32 2 := @join r1760Packed 1760 r1760Den 2560 16 16 1 1 r1760G160 r1760G161
private theorem r1760S2592N32 : Budget r1760Packed 1760 r1760Den 2592 32 2 := @join r1760Packed 1760 r1760Den 2592 16 16 1 1 r1760G162 r1760G163
private theorem r1760S2624N32 : Budget r1760Packed 1760 r1760Den 2624 32 2 := @join r1760Packed 1760 r1760Den 2624 16 16 1 1 r1760G164 r1760G165
private theorem r1760S2656N32 : Budget r1760Packed 1760 r1760Den 2656 32 2 := @join r1760Packed 1760 r1760Den 2656 16 16 1 1 r1760G166 r1760G167
private theorem r1760S2688N20 : Budget r1760Packed 1760 r1760Den 2688 20 1 := @join r1760Packed 1760 r1760Den 2688 16 4 1 0 r1760G168 r1760G169
private theorem r1760S2304N64 : Budget r1760Packed 1760 r1760Den 2304 64 4 := @join r1760Packed 1760 r1760Den 2304 32 32 2 2 r1760S2304N32 r1760S2336N32
private theorem r1760S2368N64 : Budget r1760Packed 1760 r1760Den 2368 64 4 := @join r1760Packed 1760 r1760Den 2368 32 32 2 2 r1760S2368N32 r1760S2400N32
private theorem r1760S2432N64 : Budget r1760Packed 1760 r1760Den 2432 64 4 := @join r1760Packed 1760 r1760Den 2432 32 32 2 2 r1760S2432N32 r1760S2464N32
private theorem r1760S2496N64 : Budget r1760Packed 1760 r1760Den 2496 64 4 := @join r1760Packed 1760 r1760Den 2496 32 32 2 2 r1760S2496N32 r1760S2528N32
private theorem r1760S2560N64 : Budget r1760Packed 1760 r1760Den 2560 64 4 := @join r1760Packed 1760 r1760Den 2560 32 32 2 2 r1760S2560N32 r1760S2592N32
private theorem r1760S2624N64 : Budget r1760Packed 1760 r1760Den 2624 64 4 := @join r1760Packed 1760 r1760Den 2624 32 32 2 2 r1760S2624N32 r1760S2656N32
private theorem r1760S2304N128 : Budget r1760Packed 1760 r1760Den 2304 128 8 := @join r1760Packed 1760 r1760Den 2304 64 64 4 4 r1760S2304N64 r1760S2368N64
private theorem r1760S2432N128 : Budget r1760Packed 1760 r1760Den 2432 128 8 := @join r1760Packed 1760 r1760Den 2432 64 64 4 4 r1760S2432N64 r1760S2496N64
private theorem r1760S2560N128 : Budget r1760Packed 1760 r1760Den 2560 128 8 := @join r1760Packed 1760 r1760Den 2560 64 64 4 4 r1760S2560N64 r1760S2624N64
private theorem r1760S2304N256 : Budget r1760Packed 1760 r1760Den 2304 256 16 := @join r1760Packed 1760 r1760Den 2304 128 128 8 8 r1760S2304N128 r1760S2432N128
private theorem r1760S2560N148 : Budget r1760Packed 1760 r1760Den 2560 148 9 := @join r1760Packed 1760 r1760Den 2560 128 20 8 1 r1760S2560N128 r1760S2688N20
private theorem r1760S2304N404 : Budget r1760Packed 1760 r1760Den 2304 404 25 := @join r1760Packed 1760 r1760Den 2304 256 148 16 9 r1760S2304N256 r1760S2560N148
theorem r1760Part3 : Budget r1760Packed 1760 r1760Den 2304 404 25 := r1760S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
