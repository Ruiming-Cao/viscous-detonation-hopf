import Round2uBatch0848Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0848G144 : Budget r0848Packed 848 r0848Den 2304 16 1 := by decide +kernel
private theorem r0848G145 : Budget r0848Packed 848 r0848Den 2320 16 1 := by decide +kernel
private theorem r0848G146 : Budget r0848Packed 848 r0848Den 2336 16 1 := by decide +kernel
private theorem r0848G147 : Budget r0848Packed 848 r0848Den 2352 16 1 := by decide +kernel
private theorem r0848G148 : Budget r0848Packed 848 r0848Den 2368 16 1 := by decide +kernel
private theorem r0848G149 : Budget r0848Packed 848 r0848Den 2384 16 1 := by decide +kernel
private theorem r0848G150 : Budget r0848Packed 848 r0848Den 2400 16 1 := by decide +kernel
private theorem r0848G151 : Budget r0848Packed 848 r0848Den 2416 16 1 := by decide +kernel
private theorem r0848G152 : Budget r0848Packed 848 r0848Den 2432 16 1 := by decide +kernel
private theorem r0848G153 : Budget r0848Packed 848 r0848Den 2448 16 1 := by decide +kernel
private theorem r0848G154 : Budget r0848Packed 848 r0848Den 2464 16 1 := by decide +kernel
private theorem r0848G155 : Budget r0848Packed 848 r0848Den 2480 16 1 := by decide +kernel
private theorem r0848G156 : Budget r0848Packed 848 r0848Den 2496 16 1 := by decide +kernel
private theorem r0848G157 : Budget r0848Packed 848 r0848Den 2512 16 1 := by decide +kernel
private theorem r0848G158 : Budget r0848Packed 848 r0848Den 2528 16 1 := by decide +kernel
private theorem r0848G159 : Budget r0848Packed 848 r0848Den 2544 16 1 := by decide +kernel
private theorem r0848G160 : Budget r0848Packed 848 r0848Den 2560 16 1 := by decide +kernel
private theorem r0848G161 : Budget r0848Packed 848 r0848Den 2576 16 1 := by decide +kernel
private theorem r0848G162 : Budget r0848Packed 848 r0848Den 2592 16 1 := by decide +kernel
private theorem r0848G163 : Budget r0848Packed 848 r0848Den 2608 16 1 := by decide +kernel
private theorem r0848G164 : Budget r0848Packed 848 r0848Den 2624 16 1 := by decide +kernel
private theorem r0848G165 : Budget r0848Packed 848 r0848Den 2640 16 1 := by decide +kernel
private theorem r0848G166 : Budget r0848Packed 848 r0848Den 2656 16 1 := by decide +kernel
private theorem r0848G167 : Budget r0848Packed 848 r0848Den 2672 16 1 := by decide +kernel
private theorem r0848G168 : Budget r0848Packed 848 r0848Den 2688 16 1 := by decide +kernel
private theorem r0848G169 : Budget r0848Packed 848 r0848Den 2704 4 0 := by decide +kernel
private theorem r0848S2304N32 : Budget r0848Packed 848 r0848Den 2304 32 2 := @join r0848Packed 848 r0848Den 2304 16 16 1 1 r0848G144 r0848G145
private theorem r0848S2336N32 : Budget r0848Packed 848 r0848Den 2336 32 2 := @join r0848Packed 848 r0848Den 2336 16 16 1 1 r0848G146 r0848G147
private theorem r0848S2368N32 : Budget r0848Packed 848 r0848Den 2368 32 2 := @join r0848Packed 848 r0848Den 2368 16 16 1 1 r0848G148 r0848G149
private theorem r0848S2400N32 : Budget r0848Packed 848 r0848Den 2400 32 2 := @join r0848Packed 848 r0848Den 2400 16 16 1 1 r0848G150 r0848G151
private theorem r0848S2432N32 : Budget r0848Packed 848 r0848Den 2432 32 2 := @join r0848Packed 848 r0848Den 2432 16 16 1 1 r0848G152 r0848G153
private theorem r0848S2464N32 : Budget r0848Packed 848 r0848Den 2464 32 2 := @join r0848Packed 848 r0848Den 2464 16 16 1 1 r0848G154 r0848G155
private theorem r0848S2496N32 : Budget r0848Packed 848 r0848Den 2496 32 2 := @join r0848Packed 848 r0848Den 2496 16 16 1 1 r0848G156 r0848G157
private theorem r0848S2528N32 : Budget r0848Packed 848 r0848Den 2528 32 2 := @join r0848Packed 848 r0848Den 2528 16 16 1 1 r0848G158 r0848G159
private theorem r0848S2560N32 : Budget r0848Packed 848 r0848Den 2560 32 2 := @join r0848Packed 848 r0848Den 2560 16 16 1 1 r0848G160 r0848G161
private theorem r0848S2592N32 : Budget r0848Packed 848 r0848Den 2592 32 2 := @join r0848Packed 848 r0848Den 2592 16 16 1 1 r0848G162 r0848G163
private theorem r0848S2624N32 : Budget r0848Packed 848 r0848Den 2624 32 2 := @join r0848Packed 848 r0848Den 2624 16 16 1 1 r0848G164 r0848G165
private theorem r0848S2656N32 : Budget r0848Packed 848 r0848Den 2656 32 2 := @join r0848Packed 848 r0848Den 2656 16 16 1 1 r0848G166 r0848G167
private theorem r0848S2688N20 : Budget r0848Packed 848 r0848Den 2688 20 1 := @join r0848Packed 848 r0848Den 2688 16 4 1 0 r0848G168 r0848G169
private theorem r0848S2304N64 : Budget r0848Packed 848 r0848Den 2304 64 4 := @join r0848Packed 848 r0848Den 2304 32 32 2 2 r0848S2304N32 r0848S2336N32
private theorem r0848S2368N64 : Budget r0848Packed 848 r0848Den 2368 64 4 := @join r0848Packed 848 r0848Den 2368 32 32 2 2 r0848S2368N32 r0848S2400N32
private theorem r0848S2432N64 : Budget r0848Packed 848 r0848Den 2432 64 4 := @join r0848Packed 848 r0848Den 2432 32 32 2 2 r0848S2432N32 r0848S2464N32
private theorem r0848S2496N64 : Budget r0848Packed 848 r0848Den 2496 64 4 := @join r0848Packed 848 r0848Den 2496 32 32 2 2 r0848S2496N32 r0848S2528N32
private theorem r0848S2560N64 : Budget r0848Packed 848 r0848Den 2560 64 4 := @join r0848Packed 848 r0848Den 2560 32 32 2 2 r0848S2560N32 r0848S2592N32
private theorem r0848S2624N64 : Budget r0848Packed 848 r0848Den 2624 64 4 := @join r0848Packed 848 r0848Den 2624 32 32 2 2 r0848S2624N32 r0848S2656N32
private theorem r0848S2304N128 : Budget r0848Packed 848 r0848Den 2304 128 8 := @join r0848Packed 848 r0848Den 2304 64 64 4 4 r0848S2304N64 r0848S2368N64
private theorem r0848S2432N128 : Budget r0848Packed 848 r0848Den 2432 128 8 := @join r0848Packed 848 r0848Den 2432 64 64 4 4 r0848S2432N64 r0848S2496N64
private theorem r0848S2560N128 : Budget r0848Packed 848 r0848Den 2560 128 8 := @join r0848Packed 848 r0848Den 2560 64 64 4 4 r0848S2560N64 r0848S2624N64
private theorem r0848S2304N256 : Budget r0848Packed 848 r0848Den 2304 256 16 := @join r0848Packed 848 r0848Den 2304 128 128 8 8 r0848S2304N128 r0848S2432N128
private theorem r0848S2560N148 : Budget r0848Packed 848 r0848Den 2560 148 9 := @join r0848Packed 848 r0848Den 2560 128 20 8 1 r0848S2560N128 r0848S2688N20
private theorem r0848S2304N404 : Budget r0848Packed 848 r0848Den 2304 404 25 := @join r0848Packed 848 r0848Den 2304 256 148 16 9 r0848S2304N256 r0848S2560N148
theorem r0848Part3 : Budget r0848Packed 848 r0848Den 2304 404 25 := r0848S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
