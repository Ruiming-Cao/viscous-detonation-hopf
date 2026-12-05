import Round2uBatch1624Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1624G144 : Budget r1624Packed 1624 r1624Den 2304 16 1 := by decide +kernel
private theorem r1624G145 : Budget r1624Packed 1624 r1624Den 2320 16 1 := by decide +kernel
private theorem r1624G146 : Budget r1624Packed 1624 r1624Den 2336 16 1 := by decide +kernel
private theorem r1624G147 : Budget r1624Packed 1624 r1624Den 2352 16 1 := by decide +kernel
private theorem r1624G148 : Budget r1624Packed 1624 r1624Den 2368 16 1 := by decide +kernel
private theorem r1624G149 : Budget r1624Packed 1624 r1624Den 2384 16 1 := by decide +kernel
private theorem r1624G150 : Budget r1624Packed 1624 r1624Den 2400 16 1 := by decide +kernel
private theorem r1624G151 : Budget r1624Packed 1624 r1624Den 2416 16 1 := by decide +kernel
private theorem r1624G152 : Budget r1624Packed 1624 r1624Den 2432 16 1 := by decide +kernel
private theorem r1624G153 : Budget r1624Packed 1624 r1624Den 2448 16 1 := by decide +kernel
private theorem r1624G154 : Budget r1624Packed 1624 r1624Den 2464 16 1 := by decide +kernel
private theorem r1624G155 : Budget r1624Packed 1624 r1624Den 2480 16 1 := by decide +kernel
private theorem r1624G156 : Budget r1624Packed 1624 r1624Den 2496 16 1 := by decide +kernel
private theorem r1624G157 : Budget r1624Packed 1624 r1624Den 2512 16 1 := by decide +kernel
private theorem r1624G158 : Budget r1624Packed 1624 r1624Den 2528 16 1 := by decide +kernel
private theorem r1624G159 : Budget r1624Packed 1624 r1624Den 2544 16 1 := by decide +kernel
private theorem r1624G160 : Budget r1624Packed 1624 r1624Den 2560 16 1 := by decide +kernel
private theorem r1624G161 : Budget r1624Packed 1624 r1624Den 2576 16 1 := by decide +kernel
private theorem r1624G162 : Budget r1624Packed 1624 r1624Den 2592 16 1 := by decide +kernel
private theorem r1624G163 : Budget r1624Packed 1624 r1624Den 2608 16 1 := by decide +kernel
private theorem r1624G164 : Budget r1624Packed 1624 r1624Den 2624 16 1 := by decide +kernel
private theorem r1624G165 : Budget r1624Packed 1624 r1624Den 2640 16 1 := by decide +kernel
private theorem r1624G166 : Budget r1624Packed 1624 r1624Den 2656 16 1 := by decide +kernel
private theorem r1624G167 : Budget r1624Packed 1624 r1624Den 2672 16 1 := by decide +kernel
private theorem r1624G168 : Budget r1624Packed 1624 r1624Den 2688 16 1 := by decide +kernel
private theorem r1624G169 : Budget r1624Packed 1624 r1624Den 2704 4 0 := by decide +kernel
private theorem r1624S2304N32 : Budget r1624Packed 1624 r1624Den 2304 32 2 := @join r1624Packed 1624 r1624Den 2304 16 16 1 1 r1624G144 r1624G145
private theorem r1624S2336N32 : Budget r1624Packed 1624 r1624Den 2336 32 2 := @join r1624Packed 1624 r1624Den 2336 16 16 1 1 r1624G146 r1624G147
private theorem r1624S2368N32 : Budget r1624Packed 1624 r1624Den 2368 32 2 := @join r1624Packed 1624 r1624Den 2368 16 16 1 1 r1624G148 r1624G149
private theorem r1624S2400N32 : Budget r1624Packed 1624 r1624Den 2400 32 2 := @join r1624Packed 1624 r1624Den 2400 16 16 1 1 r1624G150 r1624G151
private theorem r1624S2432N32 : Budget r1624Packed 1624 r1624Den 2432 32 2 := @join r1624Packed 1624 r1624Den 2432 16 16 1 1 r1624G152 r1624G153
private theorem r1624S2464N32 : Budget r1624Packed 1624 r1624Den 2464 32 2 := @join r1624Packed 1624 r1624Den 2464 16 16 1 1 r1624G154 r1624G155
private theorem r1624S2496N32 : Budget r1624Packed 1624 r1624Den 2496 32 2 := @join r1624Packed 1624 r1624Den 2496 16 16 1 1 r1624G156 r1624G157
private theorem r1624S2528N32 : Budget r1624Packed 1624 r1624Den 2528 32 2 := @join r1624Packed 1624 r1624Den 2528 16 16 1 1 r1624G158 r1624G159
private theorem r1624S2560N32 : Budget r1624Packed 1624 r1624Den 2560 32 2 := @join r1624Packed 1624 r1624Den 2560 16 16 1 1 r1624G160 r1624G161
private theorem r1624S2592N32 : Budget r1624Packed 1624 r1624Den 2592 32 2 := @join r1624Packed 1624 r1624Den 2592 16 16 1 1 r1624G162 r1624G163
private theorem r1624S2624N32 : Budget r1624Packed 1624 r1624Den 2624 32 2 := @join r1624Packed 1624 r1624Den 2624 16 16 1 1 r1624G164 r1624G165
private theorem r1624S2656N32 : Budget r1624Packed 1624 r1624Den 2656 32 2 := @join r1624Packed 1624 r1624Den 2656 16 16 1 1 r1624G166 r1624G167
private theorem r1624S2688N20 : Budget r1624Packed 1624 r1624Den 2688 20 1 := @join r1624Packed 1624 r1624Den 2688 16 4 1 0 r1624G168 r1624G169
private theorem r1624S2304N64 : Budget r1624Packed 1624 r1624Den 2304 64 4 := @join r1624Packed 1624 r1624Den 2304 32 32 2 2 r1624S2304N32 r1624S2336N32
private theorem r1624S2368N64 : Budget r1624Packed 1624 r1624Den 2368 64 4 := @join r1624Packed 1624 r1624Den 2368 32 32 2 2 r1624S2368N32 r1624S2400N32
private theorem r1624S2432N64 : Budget r1624Packed 1624 r1624Den 2432 64 4 := @join r1624Packed 1624 r1624Den 2432 32 32 2 2 r1624S2432N32 r1624S2464N32
private theorem r1624S2496N64 : Budget r1624Packed 1624 r1624Den 2496 64 4 := @join r1624Packed 1624 r1624Den 2496 32 32 2 2 r1624S2496N32 r1624S2528N32
private theorem r1624S2560N64 : Budget r1624Packed 1624 r1624Den 2560 64 4 := @join r1624Packed 1624 r1624Den 2560 32 32 2 2 r1624S2560N32 r1624S2592N32
private theorem r1624S2624N64 : Budget r1624Packed 1624 r1624Den 2624 64 4 := @join r1624Packed 1624 r1624Den 2624 32 32 2 2 r1624S2624N32 r1624S2656N32
private theorem r1624S2304N128 : Budget r1624Packed 1624 r1624Den 2304 128 8 := @join r1624Packed 1624 r1624Den 2304 64 64 4 4 r1624S2304N64 r1624S2368N64
private theorem r1624S2432N128 : Budget r1624Packed 1624 r1624Den 2432 128 8 := @join r1624Packed 1624 r1624Den 2432 64 64 4 4 r1624S2432N64 r1624S2496N64
private theorem r1624S2560N128 : Budget r1624Packed 1624 r1624Den 2560 128 8 := @join r1624Packed 1624 r1624Den 2560 64 64 4 4 r1624S2560N64 r1624S2624N64
private theorem r1624S2304N256 : Budget r1624Packed 1624 r1624Den 2304 256 16 := @join r1624Packed 1624 r1624Den 2304 128 128 8 8 r1624S2304N128 r1624S2432N128
private theorem r1624S2560N148 : Budget r1624Packed 1624 r1624Den 2560 148 9 := @join r1624Packed 1624 r1624Den 2560 128 20 8 1 r1624S2560N128 r1624S2688N20
private theorem r1624S2304N404 : Budget r1624Packed 1624 r1624Den 2304 404 25 := @join r1624Packed 1624 r1624Den 2304 256 148 16 9 r1624S2304N256 r1624S2560N148
theorem r1624Part3 : Budget r1624Packed 1624 r1624Den 2304 404 25 := r1624S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
