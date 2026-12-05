import Round2uBatch1582Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1582G144 : Budget r1582Packed 1582 r1582Den 2304 16 2 := by decide +kernel
private theorem r1582G145 : Budget r1582Packed 1582 r1582Den 2320 16 1 := by decide +kernel
private theorem r1582G146 : Budget r1582Packed 1582 r1582Den 2336 16 1 := by decide +kernel
private theorem r1582G147 : Budget r1582Packed 1582 r1582Den 2352 16 1 := by decide +kernel
private theorem r1582G148 : Budget r1582Packed 1582 r1582Den 2368 16 1 := by decide +kernel
private theorem r1582G149 : Budget r1582Packed 1582 r1582Den 2384 16 1 := by decide +kernel
private theorem r1582G150 : Budget r1582Packed 1582 r1582Den 2400 16 1 := by decide +kernel
private theorem r1582G151 : Budget r1582Packed 1582 r1582Den 2416 16 1 := by decide +kernel
private theorem r1582G152 : Budget r1582Packed 1582 r1582Den 2432 16 1 := by decide +kernel
private theorem r1582G153 : Budget r1582Packed 1582 r1582Den 2448 16 1 := by decide +kernel
private theorem r1582G154 : Budget r1582Packed 1582 r1582Den 2464 16 1 := by decide +kernel
private theorem r1582G155 : Budget r1582Packed 1582 r1582Den 2480 16 1 := by decide +kernel
private theorem r1582G156 : Budget r1582Packed 1582 r1582Den 2496 16 1 := by decide +kernel
private theorem r1582G157 : Budget r1582Packed 1582 r1582Den 2512 16 1 := by decide +kernel
private theorem r1582G158 : Budget r1582Packed 1582 r1582Den 2528 16 1 := by decide +kernel
private theorem r1582G159 : Budget r1582Packed 1582 r1582Den 2544 16 1 := by decide +kernel
private theorem r1582G160 : Budget r1582Packed 1582 r1582Den 2560 16 1 := by decide +kernel
private theorem r1582G161 : Budget r1582Packed 1582 r1582Den 2576 16 1 := by decide +kernel
private theorem r1582G162 : Budget r1582Packed 1582 r1582Den 2592 16 1 := by decide +kernel
private theorem r1582G163 : Budget r1582Packed 1582 r1582Den 2608 16 1 := by decide +kernel
private theorem r1582G164 : Budget r1582Packed 1582 r1582Den 2624 16 1 := by decide +kernel
private theorem r1582G165 : Budget r1582Packed 1582 r1582Den 2640 16 1 := by decide +kernel
private theorem r1582G166 : Budget r1582Packed 1582 r1582Den 2656 16 1 := by decide +kernel
private theorem r1582G167 : Budget r1582Packed 1582 r1582Den 2672 16 1 := by decide +kernel
private theorem r1582G168 : Budget r1582Packed 1582 r1582Den 2688 16 1 := by decide +kernel
private theorem r1582G169 : Budget r1582Packed 1582 r1582Den 2704 4 0 := by decide +kernel
private theorem r1582S2304N32 : Budget r1582Packed 1582 r1582Den 2304 32 3 := @join r1582Packed 1582 r1582Den 2304 16 16 2 1 r1582G144 r1582G145
private theorem r1582S2336N32 : Budget r1582Packed 1582 r1582Den 2336 32 2 := @join r1582Packed 1582 r1582Den 2336 16 16 1 1 r1582G146 r1582G147
private theorem r1582S2368N32 : Budget r1582Packed 1582 r1582Den 2368 32 2 := @join r1582Packed 1582 r1582Den 2368 16 16 1 1 r1582G148 r1582G149
private theorem r1582S2400N32 : Budget r1582Packed 1582 r1582Den 2400 32 2 := @join r1582Packed 1582 r1582Den 2400 16 16 1 1 r1582G150 r1582G151
private theorem r1582S2432N32 : Budget r1582Packed 1582 r1582Den 2432 32 2 := @join r1582Packed 1582 r1582Den 2432 16 16 1 1 r1582G152 r1582G153
private theorem r1582S2464N32 : Budget r1582Packed 1582 r1582Den 2464 32 2 := @join r1582Packed 1582 r1582Den 2464 16 16 1 1 r1582G154 r1582G155
private theorem r1582S2496N32 : Budget r1582Packed 1582 r1582Den 2496 32 2 := @join r1582Packed 1582 r1582Den 2496 16 16 1 1 r1582G156 r1582G157
private theorem r1582S2528N32 : Budget r1582Packed 1582 r1582Den 2528 32 2 := @join r1582Packed 1582 r1582Den 2528 16 16 1 1 r1582G158 r1582G159
private theorem r1582S2560N32 : Budget r1582Packed 1582 r1582Den 2560 32 2 := @join r1582Packed 1582 r1582Den 2560 16 16 1 1 r1582G160 r1582G161
private theorem r1582S2592N32 : Budget r1582Packed 1582 r1582Den 2592 32 2 := @join r1582Packed 1582 r1582Den 2592 16 16 1 1 r1582G162 r1582G163
private theorem r1582S2624N32 : Budget r1582Packed 1582 r1582Den 2624 32 2 := @join r1582Packed 1582 r1582Den 2624 16 16 1 1 r1582G164 r1582G165
private theorem r1582S2656N32 : Budget r1582Packed 1582 r1582Den 2656 32 2 := @join r1582Packed 1582 r1582Den 2656 16 16 1 1 r1582G166 r1582G167
private theorem r1582S2688N20 : Budget r1582Packed 1582 r1582Den 2688 20 1 := @join r1582Packed 1582 r1582Den 2688 16 4 1 0 r1582G168 r1582G169
private theorem r1582S2304N64 : Budget r1582Packed 1582 r1582Den 2304 64 5 := @join r1582Packed 1582 r1582Den 2304 32 32 3 2 r1582S2304N32 r1582S2336N32
private theorem r1582S2368N64 : Budget r1582Packed 1582 r1582Den 2368 64 4 := @join r1582Packed 1582 r1582Den 2368 32 32 2 2 r1582S2368N32 r1582S2400N32
private theorem r1582S2432N64 : Budget r1582Packed 1582 r1582Den 2432 64 4 := @join r1582Packed 1582 r1582Den 2432 32 32 2 2 r1582S2432N32 r1582S2464N32
private theorem r1582S2496N64 : Budget r1582Packed 1582 r1582Den 2496 64 4 := @join r1582Packed 1582 r1582Den 2496 32 32 2 2 r1582S2496N32 r1582S2528N32
private theorem r1582S2560N64 : Budget r1582Packed 1582 r1582Den 2560 64 4 := @join r1582Packed 1582 r1582Den 2560 32 32 2 2 r1582S2560N32 r1582S2592N32
private theorem r1582S2624N64 : Budget r1582Packed 1582 r1582Den 2624 64 4 := @join r1582Packed 1582 r1582Den 2624 32 32 2 2 r1582S2624N32 r1582S2656N32
private theorem r1582S2304N128 : Budget r1582Packed 1582 r1582Den 2304 128 9 := @join r1582Packed 1582 r1582Den 2304 64 64 5 4 r1582S2304N64 r1582S2368N64
private theorem r1582S2432N128 : Budget r1582Packed 1582 r1582Den 2432 128 8 := @join r1582Packed 1582 r1582Den 2432 64 64 4 4 r1582S2432N64 r1582S2496N64
private theorem r1582S2560N128 : Budget r1582Packed 1582 r1582Den 2560 128 8 := @join r1582Packed 1582 r1582Den 2560 64 64 4 4 r1582S2560N64 r1582S2624N64
private theorem r1582S2304N256 : Budget r1582Packed 1582 r1582Den 2304 256 17 := @join r1582Packed 1582 r1582Den 2304 128 128 9 8 r1582S2304N128 r1582S2432N128
private theorem r1582S2560N148 : Budget r1582Packed 1582 r1582Den 2560 148 9 := @join r1582Packed 1582 r1582Den 2560 128 20 8 1 r1582S2560N128 r1582S2688N20
private theorem r1582S2304N404 : Budget r1582Packed 1582 r1582Den 2304 404 26 := @join r1582Packed 1582 r1582Den 2304 256 148 17 9 r1582S2304N256 r1582S2560N148
theorem r1582Part3 : Budget r1582Packed 1582 r1582Den 2304 404 26 := r1582S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
